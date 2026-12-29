# Architecture and extension rules

## Layers

### `core/`
Reusable framework services: session state, episode catalogue, saves, scene
routing, audio entry points and global signals. Keep these systems unaware of
specific episode plot content.

### `gameplay/`
Reusable gameplay features such as player movement, interaction, inventory,
dialogue and puzzles. Prefer small components with explicit inputs and outputs.

### `platform/`
The only place where platform detection should live. Gameplay should use the
same InputMap actions regardless of whether input comes from a keyboard,
controller or touchscreen.

### `content/`
Series identity and content. Episode-specific assets and data belong under
that episode's directory. Reusable series materials belong under
`content/shared/`.

## Extension pattern

When adding a system:
1. Decide whether it is core infrastructure, a reusable gameplay feature, or
   episode-specific content.
2. Keep public methods small and documented.
3. Use signals for loosely coupled events, not as a replacement for every
   direct method call.
4. Avoid hard-coded absolute paths. Use `res://` for bundled resources and
   `user://` for user data.
5. Avoid direct OS/platform checks outside `platform/`.
6. Do not make one giant `GameManager` own every gameplay feature.

## Reusing the foundation for another Kiyoyami Studios game

For another intellectual property, make a separate Godot project from this
foundation. Keep the framework layer generic, then replace the series
manifest, branding, content catalogue and application identifiers. If more
than one project begins sharing core code, extract it into a versioned Godot
addon or Git submodule instead of copying changes back and forth manually.

## Optional modules

Use `modules/<module_name>/` for features that should be removable or added
without editing unrelated systems. A module should document:
- its purpose;
- scenes and scripts it owns;
- signals and methods it exposes;
- dependencies;
- whether it is enabled by default.
