# Platform strategy

## Current targets

| Target | Export path | Current automation |
|---|---|---|
| Windows x86_64 | `builds/windows/` | Desktop workflow |
| Linux x86_64 | `builds/linux/` | Desktop workflow |
| macOS | `builds/macos/` | Desktop workflow; signing/notarization later |
| Web | `builds/web/` | Desktop/Web workflow |
| Android arm64 | `builds/android/` | Separate debug workflow |

## Portability rules

- Use InputMap action names (`move_left`, `interact`, etc.), not direct
  platform-specific key polling in gameplay scripts.
- Use Godot `user://` for save data and settings.
- Keep touch UI as an optional overlay.
- Use anchors/containers for interface layout; do not assume every screen is
  exactly 640 × 360.
- Avoid plugins or native extensions unless there is a clear need and a
  supported build for each target.
- Keep the Compatibility renderer until a visual/performance requirement
  justifies changing it.
- Test performance and input on real hardware for every supported platform.

## Future targets

iOS can be added with an Xcode/macOS runner and the required Apple signing
configuration. Console builds are a separate process requiring approved
developer access and platform-holder SDKs. A portable project structure helps,
but does not bypass certification, SDK, store or licensing requirements.
