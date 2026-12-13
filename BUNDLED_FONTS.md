# Bundled fonts and licences

The native SDKs bundle the Lato, Roboto and Tajawal fonts for a few native labels, such as the
"Powered by Tap" back label. The card form itself is a web page and does not use them. Their
licences (SIL Open Font License 1.1 and Apache License 2.0) are in
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

On Android you can leave the fonts out of your app; those labels then use the system font. In
`android/app/build.gradle`:

```groovy
android {
    androidResources {
        // Setting a pattern replaces AGP's default list, so the defaults are repeated after "!*.ttf".
        ignoreAssetsPattern "!*.ttf:!.svn:!.git:!.ds_store:!*.scc:.*:<dir>_*:!CVS:!thumbs.db:!picasa.ini:!*~"
    }
}
```

This removes every `.ttf` file under the app's `assets/`, and may also remove your own `.ttf` fonts
declared in `pubspec.yaml`, so check your APK and your app's text afterwards. A pattern with a wildcard in the
middle, such as `Lato-*.ttf`, is not supported and removes nothing.
