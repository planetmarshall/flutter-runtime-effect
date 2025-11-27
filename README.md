# runtime_effect

A minimal flutter application to reproduce a bug when using runtime effects.

# Usage

```
flutter run -d linux --enable-impeller
```

# Notes

The bug is not reproducible on NVIDIA platforms as the OpenGLES implementation
appears to allow the linking of shaders with different language versions.
