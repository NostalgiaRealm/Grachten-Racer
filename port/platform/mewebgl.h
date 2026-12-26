#ifndef PORT_MEWEBGL_H
#define PORT_MEWEBGL_H

#include <GLES3/gl3.h>

#include "meframe.h"

// The renderer: the engine's 3D API on WebGL 2.
class MEWebGL : public MEFrameAPI {
public:
    MEWebGL();
    virtual ~MEWebGL();
    CString GetName();
    void Present();
    int GetMostSamples() const { return m_mostSamples; } // of a multisample buffer
    int GetLargestTarget() const { return m_largestTarget; }
    int GetSamples() const { return m_madeSamples; }     // what the picture has now
    MEColor GetEdgeColour();
    bool ReadPixels(unsigned char* p_pixels); // the last picture, from its top left, for tests
    MEDeviceTexture* UploadTexture(std::vector<MEImage*>& p_images, int p_levels, unsigned int* p_size);

    bool m_halfPixel = false; // draw as DirectX 7 did, half a pixel to the right and down, to compare pictures

private:
    bool CreateObjects();
    bool CreateTargets();
    void DestroyTexture(MEDeviceTexture* p_texture);
    void SetState(const State& p_state);

    void ShowPicture();

    int m_context;
    GLuint m_program;
    GLint m_matrix; // where the shaders have their uniforms
    GLint m_depthRow;
    GLint m_fog;
    GLint m_fogColour;
    GLint m_alphaTest;
    GLuint m_sampler;
    GLuint m_sharpSampler; // for the enhanced game
    MEDeviceTexture* m_white; // for faces without a texture
    // The picture. Present copies it to the page, which can't keep one for a screenshot, or
    // for a frame that adds to the last one.
    GLuint m_target;
    GLuint m_colour;
    // What the draws go to. With several samples a pixel it is another one, which goes to
    // m_target when the frame is done; else the same.
    GLuint m_drawTarget;
    GLuint m_sampleColour;
    GLuint m_depth;
    int m_madeWidth; // the size of m_target, and what it was made for
    int m_madeHeight;
    int m_madeSamples;
    int m_mostSamples;
    int m_largestTarget;
    GLuint m_showProgram; // makes a picture that is larger than the page smaller
    GLint m_showStep;
    GLint m_showCount;
    GLuint m_vertexArray;
    GLuint m_vertexBuffer;
    GLuint m_indexBuffer;
    std::vector<uint32_t> m_indices; // of the frame, from its first vertex: WebGL has no other way
};

#endif // PORT_MEWEBGL_H
