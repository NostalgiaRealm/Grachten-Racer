#include "mewebgl.h"

#include <GLES2/gl2ext.h>
#include <emscripten/html5.h>

#include <stddef.h>

#include "engine/meimage.h"
#include "engine/mevertexbuffer.h"
#include "engine/meutil.h"

// WebGL measures the depth from -1 and Direct3D from 0, and WebGL gives the rows of the
// picture from the bottom. So the picture is made upside down, and Present turns it.
static const char g_vertexCode[] = R"(#version 300 es
uniform mat4 u_matrix;
uniform vec4 u_depthRow;
uniform vec4 u_fog;
layout(location = 0) in vec3 a_position;
layout(location = 1) in vec4 a_colour;
layout(location = 2) in vec2 a_texCoord;
centroid out vec4 v_colour;
centroid out vec2 v_texCoord;
centroid out float v_clear;
void main()
{
    vec4 position = vec4(a_position, 1.0);
    gl_Position = u_matrix * position;
    gl_Position.y = -gl_Position.y;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
    v_colour = a_colour.bgra;
    v_texCoord = a_texCoord;

    float distance = dot(u_depthRow, position);
    float clear = 1.0;
    if (u_fog.x == 1.0) {
        clear = (u_fog.z - distance) / max(u_fog.z - u_fog.y, 0.0001);
    }
    else if (u_fog.x == 2.0) {
        clear = exp(-distance * u_fog.w);
    }
    else if (u_fog.x == 3.0) {
        clear = exp(-distance * u_fog.w * distance * u_fog.w);
    }
    v_clear = clamp(clear, 0.0, 1.0);
}
)";

static const char g_fragmentCode[] = R"(#version 300 es
precision highp float;
uniform sampler2D u_texture;
uniform vec4 u_fogColour;
uniform float u_alphaTest;
centroid in vec4 v_colour;
centroid in vec2 v_texCoord;
centroid in float v_clear;
out vec4 o_colour;
void main()
{
    vec4 colour = texture(u_texture, v_texCoord) * v_colour;
    if (colour.a < u_alphaTest) {
        discard;
    }
    o_colour = vec4(mix(u_fogColour.rgb, colour.rgb, v_clear), colour.a);
}
)";

// The picture on the page: the mean of the pixels that fall in one of the page.
static const char g_showVertexCode[] = R"(#version 300 es
out vec2 v_at;
void main()
{
    vec2 corner = vec2(gl_VertexID == 1 ? 3.0 : -1.0, gl_VertexID == 2 ? 3.0 : -1.0);
    v_at = vec2(corner.x * 0.5 + 0.5, 0.5 - corner.y * 0.5);
    gl_Position = vec4(corner, 0.0, 1.0);
}
)";
static const char g_showFragmentCode[] = R"(#version 300 es
precision highp float;
uniform sampler2D u_picture;
uniform vec2 u_step; // between two of the samples
uniform int u_count; // in each direction
in vec2 v_at;
out vec4 o_colour;
void main()
{
    vec3 sum = vec3(0.0);
    float middle = float(u_count - 1) * 0.5;
    for (int y = 0; y < u_count; y++) {
        for (int x = 0; x < u_count; x++) {
            sum += texture(u_picture, v_at + (vec2(x, y) - middle) * u_step).rgb;
        }
    }
    o_colour = vec4(sum / float(u_count * u_count), 1.0);
}
)";

static GLuint ToGL(MEDeviceTexture* p_texture)
{
    return (GLuint) (uintptr_t) p_texture;
}

MEWebGL::MEWebGL()
    : m_context(0), m_program(0), m_sampler(0), m_sharpSampler(0), m_white(NULL),
      m_target(0), m_colour(0), m_drawTarget(0), m_sampleColour(0), m_depth(0), m_madeWidth(0), m_madeHeight(0),
      m_madeSamples(0),
      m_mostSamples(0), m_largestTarget(0), m_showProgram(0), m_showStep(-1), m_showCount(-1), m_vertexArray(0), m_vertexBuffer(0), m_indexBuffer(0)
{
    if (!CreateObjects()) {
        Fail("starting");
        return;
    }
    MEDebugPrint("WebGL: Drawing with %s.\n", (const char*) glGetString(GL_VERSION));
    Start();
}

MEWebGL::~MEWebGL()
{
    Shutdown();
    EndFrame();
    // The rest goes with it.
    emscripten_webgl_destroy_context(m_context);
}

CString MEWebGL::GetName()
{
    return "WebGL";
}

static GLuint CompileShader(GLenum p_type, const char* p_code)
{
    GLuint shader = glCreateShader(p_type);
    glShaderSource(shader, 1, &p_code, NULL);
    glCompileShader(shader);
    GLint compiled = 0;
    glGetShaderiv(shader, GL_COMPILE_STATUS, &compiled);
    if (!compiled) {
        char text[512] = "";
        glGetShaderInfoLog(shader, sizeof(text), NULL, text);
        MEDebugPrint("ERROR: WebGL: %s\n", text);
        return 0;
    }
    return shader;
}

static GLuint LinkProgram(const char* p_vertexCode, const char* p_fragmentCode)
{
    GLuint vertexShader = CompileShader(GL_VERTEX_SHADER, p_vertexCode);
    GLuint fragmentShader = CompileShader(GL_FRAGMENT_SHADER, p_fragmentCode);
    if (!vertexShader || !fragmentShader) {
        return 0;
    }
    GLuint program = glCreateProgram();
    glAttachShader(program, vertexShader);
    glAttachShader(program, fragmentShader);
    glLinkProgram(program);
    GLint linked = 0;
    glGetProgramiv(program, GL_LINK_STATUS, &linked);
    if (!linked) {
        MEDebugPrint("ERROR: WebGL: the shaders don't fit together\n");
        return 0;
    }
    return program;
}

bool MEWebGL::CreateObjects()
{
    EmscriptenWebGLContextAttributes attributes;
    emscripten_webgl_init_context_attributes(&attributes);
    attributes.majorVersion = 2;
    attributes.alpha = false;
    // The picture is made in m_target, so the page's own needs nothing.
    attributes.depth = false;
    attributes.stencil = false;
    attributes.antialias = false;
    attributes.powerPreference = EM_WEBGL_POWER_PREFERENCE_HIGH_PERFORMANCE;
    m_context = emscripten_webgl_create_context("#canvas", &attributes);
    if (m_context <= 0) {
        MEDebugPrint("ERROR: WebGL: there is no WebGL 2 here\n");
        return false;
    }
    emscripten_webgl_make_context_current(m_context);
    GLint colour[1] = {0};
    GLint depth[1] = {0};
    glGetInternalformativ(GL_RENDERBUFFER, GL_RGBA8, GL_SAMPLES, 1, colour);
    glGetInternalformativ(GL_RENDERBUFFER, GL_DEPTH_COMPONENT32F, GL_SAMPLES, 1, depth);
    m_mostSamples = HostMin(colour[0], depth[0]);
    GLint size = 0;
    GLint view[2] = {0, 0};
    glGetIntegerv(GL_MAX_TEXTURE_SIZE, &size);
    glGetIntegerv(GL_MAX_VIEWPORT_DIMS, view);
    GLint buffer = 0;
    glGetIntegerv(GL_MAX_RENDERBUFFER_SIZE, &buffer);
    m_largestTarget = HostMin(HostMin(size, buffer), HostMin(view[0], view[1]));

    m_program = LinkProgram(g_vertexCode, g_fragmentCode);
    m_showProgram = LinkProgram(g_showVertexCode, g_showFragmentCode);
    if (!m_program || !m_showProgram) {
        return false;
    }
    m_showStep = glGetUniformLocation(m_showProgram, "u_step");
    m_showCount = glGetUniformLocation(m_showProgram, "u_count");
    m_matrix = glGetUniformLocation(m_program, "u_matrix");
    m_depthRow = glGetUniformLocation(m_program, "u_depthRow");
    m_fog = glGetUniformLocation(m_program, "u_fog");
    m_fogColour = glGetUniformLocation(m_program, "u_fogColour");
    m_alphaTest = glGetUniformLocation(m_program, "u_alphaTest");

    // As MED3D::SetDefaultStates: linear in and between the levels, repeated.
    GLuint* samplers[] = {&m_sampler, &m_sharpSampler};
    for (GLuint* sampler : samplers) {
        glGenSamplers(1, sampler);
        glSamplerParameteri(*sampler, GL_TEXTURE_MIN_FILTER, GL_LINEAR_MIPMAP_LINEAR);
        glSamplerParameteri(*sampler, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
        glSamplerParameteri(*sampler, GL_TEXTURE_WRAP_S, GL_REPEAT);
        glSamplerParameteri(*sampler, GL_TEXTURE_WRAP_T, GL_REPEAT);
    }
    // Without the extension the textures stay as they are.
    if (emscripten_webgl_enable_extension(m_context, "EXT_texture_filter_anisotropic")) {
        GLfloat most = 1.0f;
        glGetFloatv(GL_MAX_TEXTURE_MAX_ANISOTROPY_EXT, &most);
        glSamplerParameterf(m_sharpSampler, GL_TEXTURE_MAX_ANISOTROPY_EXT, HostMin(most, 16.0f));
    }

    MEColor* white = new MEColor[1]; // the image deletes it
    white[0] = MEColor(0xff, 0xff, 0xff);
    MEImage image(1, 1, white, false);
    std::vector<MEImage*> images(1, &image);
    unsigned int whiteSize;
    m_white = UploadTexture(images, 1, &whiteSize);

    glGenVertexArrays(1, &m_vertexArray);
    glGenBuffers(1, &m_vertexBuffer);
    glGenBuffers(1, &m_indexBuffer);
    glBindVertexArray(m_vertexArray);
    glBindBuffer(GL_ARRAY_BUFFER, m_vertexBuffer);
    glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, m_indexBuffer);
    glEnableVertexAttribArray(0);
    glEnableVertexAttribArray(1);
    glEnableVertexAttribArray(2);
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, sizeof(MEVertex), (void*) offsetof(MEVertex, m_position));
    glVertexAttribPointer(1, 4, GL_UNSIGNED_BYTE, GL_TRUE, sizeof(MEVertex), (void*) offsetof(MEVertex, m_color));
    glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, sizeof(MEVertex), (void*) offsetof(MEVertex, m_texCoord));
    return CreateTargets();
}

bool MEWebGL::CreateTargets()
{
    GLsizei samples = HostMin(g_hostPicture.m_samples, m_mostSamples);
    if (m_target && m_madeWidth == m_targetWidth && m_madeHeight == m_targetHeight && m_madeSamples == samples) {
        return true;
    }
    if (m_drawTarget != m_target) {
        glDeleteFramebuffers(1, &m_drawTarget);
        glDeleteRenderbuffers(1, &m_sampleColour);
        m_sampleColour = 0;
    }
    glDeleteFramebuffers(1, &m_target);
    glDeleteTextures(1, &m_colour);
    glDeleteRenderbuffers(1, &m_depth);

    m_madeSamples = samples;
    m_madeWidth = m_targetWidth;
    m_madeHeight = m_targetHeight;
    glGenTextures(1, &m_colour);
    glBindTexture(GL_TEXTURE_2D, m_colour);
    glTexStorage2D(GL_TEXTURE_2D, 1, GL_RGBA8, m_madeWidth, m_madeHeight);
    glGenFramebuffers(1, &m_target);
    glBindFramebuffer(GL_FRAMEBUFFER, m_target);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, m_colour, 0);
    m_drawTarget = m_target;
    if (samples) {
        glGenFramebuffers(1, &m_drawTarget);
        glBindFramebuffer(GL_FRAMEBUFFER, m_drawTarget);
        glGenRenderbuffers(1, &m_sampleColour);
        glBindRenderbuffer(GL_RENDERBUFFER, m_sampleColour);
        glRenderbufferStorageMultisample(GL_RENDERBUFFER, samples, GL_RGBA8, m_madeWidth, m_madeHeight);
        glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_RENDERBUFFER, m_sampleColour);
    }
    glGenRenderbuffers(1, &m_depth);
    glBindRenderbuffer(GL_RENDERBUFFER, m_depth);
    glRenderbufferStorageMultisample(GL_RENDERBUFFER, samples, GL_DEPTH_COMPONENT32F, m_madeWidth, m_madeHeight);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_DEPTH_ATTACHMENT, GL_RENDERBUFFER, m_depth);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE) {
        MEDebugPrint("ERROR: WebGL: no picture of %d by %d with %d samples\n", m_madeWidth, m_madeHeight, samples);
        return false;
    }
    return true;
}

void MEWebGL::DestroyTexture(MEDeviceTexture* p_texture)
{
    GLuint texture = ToGL(p_texture);
    glDeleteTextures(1, &texture);
}

MEDeviceTexture* MEWebGL::UploadTexture(std::vector<MEImage*>& p_images, int p_levels, unsigned int* p_size)
{
    int count = 0;
    for (int i = 0; i < p_levels; i++) {
        count += p_images[i]->m_width * p_images[i]->m_height;
    }
    *p_size = count * sizeof(MEColor);
    std::vector<MEColor> pixels(count);
    CopyPixels(p_images, p_levels, pixels.begin());
    for (int i = 0; i < count; i++) { // WebGL has no format with blue first
        std::swap(pixels[i].m_red, pixels[i].m_blue);
    }

    GLuint texture = 0;
    glGenTextures(1, &texture);
    glBindTexture(GL_TEXTURE_2D, texture);
    glTexStorage2D(GL_TEXTURE_2D, p_levels, GL_RGBA8, p_images[0]->m_width, p_images[0]->m_height);
    const MEColor* level = pixels.begin();
    for (int i = 0; i < p_levels; i++) {
        glTexSubImage2D(GL_TEXTURE_2D, i, 0, 0, p_images[i]->m_width, p_images[i]->m_height, GL_RGBA, GL_UNSIGNED_BYTE, level);
        level += p_images[i]->m_width * p_images[i]->m_height;
    }
    return (MEDeviceTexture*) (uintptr_t) texture;
}

void MEWebGL::SetState(const State& p_state)
{
    if (p_state.m_blendMode == 0) {
        glDisable(GL_BLEND);
    }
    else {
        glEnable(GL_BLEND);
        // The picture itself stays opaque.
        switch (p_state.m_blendMode) {
        case 1: // add
            glBlendFuncSeparate(GL_ONE, GL_ONE, GL_ZERO, GL_ONE);
            break;
        case 2: // darken
            glBlendFuncSeparate(GL_ZERO, GL_ONE_MINUS_SRC_COLOR, GL_ZERO, GL_ONE);
            break;
        default:
            glBlendFuncSeparate(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, GL_ZERO, GL_ONE);
            break;
        }
    }
    glColorMask(p_state.m_colour, p_state.m_colour, p_state.m_colour, GL_FALSE);
    glDepthFunc(p_state.m_depthTest ? GL_LEQUAL : GL_ALWAYS);
    glDepthMask(p_state.m_depthWrite);
    if (p_state.m_cullMode == 0) {
        glDisable(GL_CULL_FACE);
    }
    else {
        glEnable(GL_CULL_FACE);
        glCullFace(GL_BACK);
        // The other way around, because the picture is made upside down.
        glFrontFace(p_state.m_cullMode == 2 ? GL_CW : GL_CCW);
    }
}

void MEWebGL::Present()
{
    if (!m_ok) {
        return;
    }
    if (!CreateTargets()) { // the player can have changed the settings
        Fail("changing the picture");
        return;
    }
    if (m_commands.empty()) { // the same picture as before
        ShowPicture();
        EndFrame();
        return;
    }
    glBindFramebuffer(GL_FRAMEBUFFER, m_drawTarget);
    glEnable(GL_DEPTH_TEST);
    const Command* command = m_commands.begin();
    // Clear drops what came before it, so it can only be the first command.
    if (command != m_commands.end() && command->m_clear) {
        glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
        glDepthMask(GL_TRUE);
        glClearColor(command->m_clearColour[0], command->m_clearColour[1], command->m_clearColour[2], 1.0f);
        glClearDepthf(1.0f);
        glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
        command++;
    }

    if (command != m_commands.end()) {
        m_indices.clear();
        m_indices.reserve(m_frameIndices.size());
        for (const Command* draw = command; draw != m_commands.end(); draw++) {
            for (int i = 0; i < draw->m_indexCount; i++) {
                m_indices.push_back(draw->m_firstVertex + m_frameIndices[draw->m_firstIndex + i]);
            }
        }
        glBindVertexArray(m_vertexArray);
        glBindBuffer(GL_ARRAY_BUFFER, m_vertexBuffer);
        glBufferData(GL_ARRAY_BUFFER, m_vertices.size() * sizeof(MEVertex), m_vertices.begin(), GL_STREAM_DRAW);
        glBufferData(GL_ELEMENT_ARRAY_BUFFER, m_indices.size() * sizeof(uint32_t), m_indices.begin(), GL_STREAM_DRAW);
        glUseProgram(m_program);
        glActiveTexture(GL_TEXTURE0);
        glBindSampler(0, PortGetTextures() == PORT_TEXTURES_SHARP ? m_sharpSampler : m_sampler);
    }
    // Every call of WebGL is slow, so only what is different from the last draw is set, and
    // draws that differ in nothing go together.
    const Command* last = NULL;
    while (command != m_commands.end()) {
        if (!last || command->m_state.GetKey() != last->m_state.GetKey()) {
            SetState(command->m_state);
        }
        if (!last || command->m_texture != last->m_texture) {
            glBindTexture(GL_TEXTURE_2D, ToGL(command->m_texture ? command->m_texture : m_white));
        }
        if (!last || memcmp(command->m_viewport, last->m_viewport, sizeof(last->m_viewport)) != 0) {
            // From the top in both, as the picture is upside down.
            const float* viewport = command->m_viewport;
            glViewport((GLint) viewport[0], (GLint) viewport[1], (GLsizei) viewport[2], (GLsizei) viewport[3]);
        }
        const VertexUniforms& vertex = command->m_vertexUniforms;
        if (!last || memcmp(&vertex, &last->m_vertexUniforms, sizeof(vertex)) != 0) {
            float matrix[16];
            memcpy(matrix, vertex.m_matrix, sizeof(matrix));
            for (int i = 0; m_halfPixel && i < 16; i += 4) {
                matrix[i] += matrix[i + 3] / command->m_viewport[2];
                matrix[i + 1] -= matrix[i + 3] / command->m_viewport[3];
            }
            glUniformMatrix4fv(m_matrix, 1, GL_FALSE, matrix);
            glUniform4fv(m_depthRow, 1, vertex.m_depthRow);
            glUniform4fv(m_fog, 1, vertex.m_fog);
        }
        const FragmentUniforms& fragment = command->m_fragmentUniforms;
        if (!last || memcmp(&fragment, &last->m_fragmentUniforms, sizeof(fragment)) != 0) {
            glUniform4fv(m_fogColour, 1, fragment.m_fogColour);
            glUniform1f(m_alphaTest, fragment.m_alphaTest);
        }
        last = command;
        int count = 0;
        do {
            count += command->m_indexCount;
            command++;
        } while (command != m_commands.end() && command->m_state.GetKey() == last->m_state.GetKey()
                 && command->m_texture == last->m_texture
                 && memcmp(command->m_viewport, last->m_viewport, sizeof(last->m_viewport)) == 0
                 && memcmp(&command->m_vertexUniforms, &vertex, sizeof(vertex)) == 0
                 && memcmp(&command->m_fragmentUniforms, &fragment, sizeof(fragment)) == 0);
        glDrawElements(last->m_state.m_lines ? GL_LINES : GL_TRIANGLES, count, GL_UNSIGNED_INT,
                       (void*) (last->m_firstIndex * sizeof(uint32_t)));
    }

    if (m_drawTarget != m_target) {
        glBindFramebuffer(GL_READ_FRAMEBUFFER, m_drawTarget);
        glBindFramebuffer(GL_DRAW_FRAMEBUFFER, m_target);
        glBlitFramebuffer(0, 0, m_madeWidth, m_madeHeight, 0, 0, m_madeWidth, m_madeHeight, GL_COLOR_BUFFER_BIT, GL_NEAREST);
    }
    ShowPicture();
    EndFrame();
}

void MEWebGL::ShowPicture()
{
    int width = HostMax(g_hostPicture.m_outWidth, 1);
    int height = HostMax(g_hostPicture.m_outHeight, 1);
    glBindFramebuffer(GL_READ_FRAMEBUFFER, m_target);
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, 0);
    if (m_madeWidth <= width && m_madeHeight <= height) {
        glBlitFramebuffer(0, 0, m_madeWidth, m_madeHeight, 0, height, width, 0, GL_COLOR_BUFFER_BIT, GL_LINEAR);
        return;
    }
    int count = HostClamp((int) ceil(HostMax((float) m_madeWidth / width, (float) m_madeHeight / height)), 2, 8);
    glDisable(GL_BLEND);
    glDisable(GL_CULL_FACE);
    glDisable(GL_DEPTH_TEST);
    glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
    glViewport(0, 0, width, height);
    glUseProgram(m_showProgram);
    glActiveTexture(GL_TEXTURE0);
    glBindTexture(GL_TEXTURE_2D, m_colour);
    glBindSampler(0, 0);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glUniform2f(m_showStep, 1.0f / (count * width), 1.0f / (count * height));
    glUniform1i(m_showCount, count);
    glBindVertexArray(m_vertexArray);
    glDrawArrays(GL_TRIANGLES, 0, 3);
}

bool MEWebGL::ReadPixels(unsigned char* p_pixels)
{
    glBindFramebuffer(GL_FRAMEBUFFER, m_target);
    glReadPixels(0, 0, m_madeWidth, m_madeHeight, GL_RGBA, GL_UNSIGNED_BYTE, p_pixels);
    return glGetError() == GL_NO_ERROR;
}

// The colour at the edges of the 4 by 3 picture, or black when they have more than one.
MEColor MEWebGL::GetEdgeColour()
{
    unsigned char first[4] = {0, 0, 0, 0};
    int left = (m_targetWidth - m_width) / 2;
    int bottom = (m_targetHeight - m_height) / 2;
    glBindFramebuffer(GL_FRAMEBUFFER, m_target);
    for (int i = 0; i < 6; i++) {
        unsigned char pixel[4] = {0, 0, 0, 0};
        glReadPixels(i % 2 ? left + m_width - 2 : left + 1, bottom + m_height * (1 + i / 2) / 4, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, i ? pixel : first);
        for (int j = 0; i && j < 3; j++) {
            if (abs(pixel[j] - first[j]) > 16) {
                return MEColor(0, 0, 0);
            }
        }
    }
    return MEColor(first[0], first[1], first[2]);
}
