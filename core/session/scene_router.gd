extends Node
## Centralizes scene transitions so gameplay systems do not call the tree directly.

func change_to(scene_path: String) -> Error:
    if not scene_path.begins_with("res://"):
        push_error("Scene path must be a res:// path: " + scene_path)
        return ERR_INVALID_PARAMETER

    if not ResourceLoader.exists(scene_path):
        push_error("Scene does not exist: " + scene_path)
        return ERR_FILE_NOT_FOUND

    return get_tree().change_scene_to_file(scene_path)
