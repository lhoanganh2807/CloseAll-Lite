# CloseAll Lite

A rootless Theos tweak for the iOS App Switcher.

## Intended changes
- Keeps the Close button, blur treatment, tap feedback and empty-switcher shake feedback.
- Removes the purple lock badge and app lock/unlock interactions.
- Removes the Now Playing/media-app exclusion so media-playing apps are not deliberately skipped.

## Build
GitHub Actions builds the Debian package on every push to `main`, or manually from the Actions tab.

The build artifact is named `CloseAll-Lite-deb`.

## Compatibility target
- Rootless jailbreak (Dopamine)
- iOS 14.0+ deployment target; primary test target iOS 16.5.1

## Important
This is an initial community rebuild based on the supplied CloseAll package behavior and public project structure. It has not yet been runtime-tested on an iPad. SpringBoard private APIs can differ between iOS versions; install only after reviewing the build and keep a way to disable the tweak if SpringBoard becomes unstable.


Build workflow is configured in `.github/workflows/build.yml` and runs on pushes to `main`.
