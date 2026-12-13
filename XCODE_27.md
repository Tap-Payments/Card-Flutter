# Xcode 27 with Flutter before 3.44

With Xcode 27, Flutter before 3.44 (tested: 3.35.5, 3.38.10 and 3.41.9) stops simulator builds in
its own `debug_unpack_ios` step, even in an app without plugins:

```
Binary .../Flutter.framework/Flutter does not contain architectures "arm64 x86_64".
```

Build the simulator for arm64 only. Add this line to both `ios/Flutter/Debug.xcconfig` and
`ios/Flutter/Release.xcconfig`:

```
ARCHS[sdk=iphonesimulator*] = arm64
```

It changes simulator builds only. `EXCLUDED_ARCHS[sdk=iphonesimulator*] = x86_64` is not enough with
Swift Package Manager, where Flutter runs this step before Xcode applies it. Flutter 3.44 and later
don't need the line.
