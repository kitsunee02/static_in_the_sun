extends Node
## Versioned JSON saves under user://. Never use hard-coded device paths.

const SAVE_SCHEMA_VERSION: int = 1
const SAVE_ROOT: String = "user://saves"


func save_slot(episode_id: String, slot_id: String, payload: Dictionary) -> bool:
    var safe_episode := episode_id.validate_filename()
    var safe_slot := slot_id.validate_filename()
    if safe_episode.is_empty() or safe_slot.is_empty():
        push_error("Episode and slot IDs must be valid filenames.")
        return false

    var directory := SAVE_ROOT.path_join(safe_episode)
    var absolute_directory := ProjectSettings.globalize_path(directory)
    var dir_error := DirAccess.make_dir_recursive_absolute(absolute_directory)
    if dir_error != OK:
        push_error("Could not create save directory. Error: %s" % dir_error)
        return false

    var save_data := {
        "schema_version": SAVE_SCHEMA_VERSION,
        "episode_id": episode_id,
        "saved_at_unix": Time.get_unix_time_from_system(),
        "payload": payload.duplicate(true)
    }

    var path := directory.path_join(safe_slot + ".json")
    var file := FileAccess.open(path, FileAccess.WRITE)
    if file == null:
        push_error("Could not open save slot. Error: %s" % FileAccess.get_open_error())
        return false

    file.store_string(JSON.stringify(save_data, "\t"))
    return file.get_error() == OK


func load_slot(episode_id: String, slot_id: String) -> Dictionary:
    var safe_episode := episode_id.validate_filename()
    var safe_slot := slot_id.validate_filename()
    if safe_episode.is_empty() or safe_slot.is_empty():
        return {}

    var path := SAVE_ROOT.path_join(safe_episode).path_join(safe_slot + ".json")
    if not FileAccess.file_exists(path):
        return {}

    var file := FileAccess.open(path, FileAccess.READ)
    if file == null:
        push_error("Could not open save slot. Error: %s" % FileAccess.get_open_error())
        return {}

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    if not parsed is Dictionary:
        push_warning("Save file is not a valid JSON object.")
        return {}
    if int(parsed.get("schema_version", 0)) != SAVE_SCHEMA_VERSION:
        push_warning("Save file uses an unsupported schema version.")
        return {}
    if str(parsed.get("episode_id", "")) != episode_id:
        push_warning("Save file episode ID does not match requested episode.")
        return {}

    var payload: Variant = parsed.get("payload", {})
    return payload.duplicate(true) if payload is Dictionary else {}
