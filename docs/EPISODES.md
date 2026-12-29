# Episode structure

`Static in the Sun` is the series-level identity. Individual installments can
be developed and packaged separately while reusing the same framework.

## Add a new episode

1. Choose a permanent machine ID, e.g. `the_twilight` (lowercase snake_case).
2. Create `content/episodes/the_twilight/`.
3. Add `episode.json` with `schema_version`, `id`, `title`, `status`,
   `entry_scene` and `content_root`.
4. Add the manifest path to `content/episodes/catalog.json`.
5. Put all episode-only material inside that folder.
6. Run the project validation workflow.

## Keep releases independent

Do not assume every episode shares the same maps, characters, save state or
story flags. Save data is namespaced by episode ID. If a sequel needs to import
a previous episode's save, implement an explicit, versioned import step rather
than letting unrelated saves overlap.

## Planned titles

The catalogue currently contains placeholders for:
- Static in the Sun: The Sunrise
- Static in the Sun: The Dawn

Their manifests are marked `planned`; no scenes or story content are implied.
