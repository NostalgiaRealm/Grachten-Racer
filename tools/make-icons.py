# The original icon of GrachtenRacer.exe in the formats of the desktop systems: larger by whole pixels, nothing drawn.
from PIL import Image
import sys
src=Image.open('original-game-decompiled/resources/GrachtenRacer.exe/icon-2-9.png');src=src.convert('RGBA');print(src.size)
big=lambda n: src.resize((n//32*32,)*2,Image.NEAREST) if n%32==0 else src.resize((n,n),Image.NEAREST)
big(512).save('desktop/icons/icon.png',optimize=True)
big(256).save('desktop/icons/icon.ico',sizes=[(32,32),(48,48),(64,64),(128,128),(256,256)],append_images=[big(n) for n in(32,48,64,128)])
big(1024).save('desktop/icons/icon.icns',append_images=[big(n) for n in(32,64,128,256,512)])
