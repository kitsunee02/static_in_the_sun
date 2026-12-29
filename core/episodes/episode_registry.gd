extends Node
## Loads the series episode catalogue and individual episode manifests.

const CATALOG_PATH: String = "res://content/episodes/catalog.json"

var _entries_by_id: Dictionary = {}
var _catalog_errors: Array[String] = []

func _ready() -> void:
    _load_catalog()


func _load_catalog() -> void:
    _entries_by_id.clear()
    _catalog_errors.clear()

    if not FileAccess.file_exists(CATALOG_PATH):
        _catalog_errors.append("Episode catalogue not found: " + CATALOG_PATH)
        push_error(_catalog_errors.back())
        return

    var file := FileAccess.open(CATALOG_PATH, FileAccess.READ)
    if file == null:
        _catalog_errors.append("Could not open episode catalogue.")
        push_error(_catalog_errors.back())
        return

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    if not parsed is Dictionary:
        _catalog_errors.append("Episode catalogue must contain a JSON object.")
        push_error(_catalog_errors.back())
        return

    var raw_entries: Variant = parsed.get("episodes", [])
    if not raw_entries is Array:
        _catalog_errors.append("'episodes' must be an array.")
        push_error(_catalog_errors.back())
        return

    for raw_entry: Variant in raw_entries:
        if not raw_entry is Dictionary:
            continue
        var episode_id := str(raw_entry.get("id", "")).strip_edges()
        if episode_id.is_empty():
            continue
        if _entries_by_id.has(episode_id):
            _catalog_errors.append("Duplicate episode ID: " + episode_id)
            continue
        _entries_by_id[episode_id] = raw_entry.duplicate(true)


func list_episodes() -> Array[Dictionary]:
    var result: Array[Dictionary] = []
    for episode_id: String in _entries_by_id.keys():
        result.append(_entries_by_id[episode_id].duplicate(true))
    return result


func has_episode(episode_id: String) -> bool:
    return _entries_by_id.has(episode_id)


func get_episode_entry(episode_id: String) -> Dictionary:
    if not _entries_by_id.has(episode_id):
        return {}
    return _entries_by_id[episode_id].duplicate(true)


func load_episode_manifest(episode_id: String) -> Dictionary:
    var entry := get_episode_entry(episode_id)
    if entry.is_empty():
        push_warning("Unknown episode ID: " + episode_id)
        return {}

    var manifest_path := str(entry.get("manifest", ""))
    if not manifest_path.begins_with("res://"):
        push_error("Episode manifest path must start with res://")
        return {}
    if not FileAccess.file_exists(manifest_path):
        push_error("Episode manifest not found: " + manifest_path)
        return {}

    var file := FileAccess.open(manifest_path, FileAccess.READ)
    if file == null:
        push_error("Could not open episode manifest: " + manifest_path)
        return {}

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    if not parsed is Dictionary:
        push_error("Episode manifest must contain a JSON object: " + manifest_path)
        return {}

    if str(parsed.get("id", "")) != episode_id:
        push_error("Episode ID in manifest does not match catalogue entry.")
        return {}

    return parsed.duplicate(true)


func get_catalog_errors() -> Array[String]:
    return _catalog_errors.duplicate()
