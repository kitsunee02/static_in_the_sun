extends Node
## Runtime session state. Keep this small; systems should own their own data.

signal active_episode_changed(episode_id: String)

var active_episode_id: String = ""
var current_chapter_id: String = ""
var is_paused: bool = false


func select_episode(episode_id: String) -> bool:
    if not EpisodeRegistry.has_episode(episode_id):
        push_warning("Cannot select unknown episode: " + episode_id)
        return false

    active_episode_id = episode_id
    active_episode_changed.emit(episode_id)
    return true


func set_chapter(chapter_id: String) -> void:
    current_chapter_id = chapter_id


func reset_session() -> void:
    active_episode_id = ""
    current_chapter_id = ""
    is_paused = false
