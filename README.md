# pyav-interrupt-demo

Qt GUI application to demonstrate AVIOInterruptCB


# TODO
pyav in Nixpkgs is stuck on 19.0.2 because the upstream did a major rewrite of the python bindings
using nim. [Relevant nixpkgs commit](https://github.com/NixOS/nixpkgs/commit/2d292461f4d81478915fc0e16211c39a21162a15)
> I am not touching the Nim rewrite, sorry.

Generate test pattern stream 
`ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -pix_fmt yuv420p testsrc.mp4`