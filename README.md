# Static in the Sun

**A Kiyoyami Studios project**

A modular, top-down 2D game foundation built with Godot 4.8 and GDScript.
The project is intended to grow into a series of standalone or connected
installments, for example:

- Static in the Sun
- Static in the Sun: The Sunrise
- Static in the Sun: The Dawn

Those are content slots and working titles only. No story, characters, or
episode content is assumed by this starter.

## Project goals

- Keep game systems independent and replaceable.
- Keep episodes in separate content folders with their own manifests.
- Keep controls platform-neutral through shared input actions.
- Keep saves under `user://`, never at hard-coded device paths.
- Separate reusable framework code from franchise-specific content.
- Make adding a new episode or a separate Kiyoyami Studios game predictable.
- Build on GitHub Actions without requiring a local laptop.

## Engine baseline

- Godot 4.8 stable
- GDScript (not .NET/C#)
- Compatibility renderer
- Base viewport: 640 × 360
- Landscape-first presentation
- Pixel-art texture filtering

Use Godot 4.8 for editor work and CI unless the repository is deliberately
upgraded as a coordinated change.

## Quick start

1. Download or clone this repository.
2. Open `project.godot` in Godot 4.8.
3. Let Godot import the project.
4. Run `scenes/main/main.tscn`.
5. Move with WASD or arrow keys. Touch controls are created on touch devices.

The room and player appearance are placeholders. The project is a code and
architecture scaffold, not a finished game or an art pack.

## Folder guide

- `core/`: reusable game framework services.
- `gameplay/`: game-facing components and mechanics.
- `platform/`: platform detection and device-specific adapters.
- `content/`: series identity, episode manifests and shared/episode content.
- `scenes/`: application entry points and reusable scenes.
- `assets/`: original and third-party art/audio/font files.
- `modules/`: optional feature modules.
- `docs/`: architecture and contribution guidance.
- `.github/workflows/`: validation and build automation.

## Add an installment

1. Create a folder under `content/episodes/<episode_id>/`.
2. Add an `episode.json` manifest.
3. Add the episode ID and manifest path to `content/episodes/catalog.json`.
4. Keep episode-specific scenes, maps, dialogue, audio and art inside that
   episode folder.
5. Put genuinely reusable assets in `content/shared/`.
6. Keep shared mechanics in `core/` or `gameplay/`, not inside an episode.

See `docs/EPISODES.md`.

## Add a separate game

For a separate intellectual property, duplicate this project as a new Godot
project and update `content/series.json`, `branding/studio.json`,
`project.godot`, the application identifier, and export presets. Keep the
generic systems in `core/` and move series-specific material into `content/`.
See `docs/ARCHITECTURE.md`.

## Platforms

The project is structured for:

- Android
- Windows
- Linux
- macOS
- Web

The desktop workflow exports Windows, Linux, macOS and Web builds. Android has
a separate workflow because it needs an Android SDK, JDK and export templates.
iOS can be added with a macOS/Xcode runner. Console publishing requires the
platform holder's approved SDK and access; this repository does not imply
console certification or automatic console exports.

Godot's platform/export requirements can change. Check the official
[Godot 4.8 export documentation](https://docs.godotengine.org/en/4.8/tutorials/export/)
before adding a new target.

## GitHub

- `Validate project` runs on pushes and pull requests.
- `Build desktop and web` runs manually or for version tags.
- `Build Android debug APK` is a manual workflow.

Builds are uploaded as workflow artifacts. Release signing credentials must
be stored in GitHub Actions secrets and must never be committed.

## Asset licensing

This is a public repository. Do not assume that an asset is reusable just
because it is labelled free. Record the creator, source, license, attribution
requirements and modifications in `assets/ASSET_CREDITS.md`. Third-party
assets retain their own licenses. The source-code MIT license does not
automatically relicense artwork, audio, fonts or trademarks.

## License

The MIT license in `LICENSE` applies to the original source code in this
repository unless a file or directory states otherwise. Assets may have
separate licenses; see `assets/ASSET_CREDITS.md`.
