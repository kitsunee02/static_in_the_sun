extends Node
## Shared audio entry point. Audio buses can be added later without changing callers.

var _music_player: AudioStreamPlayer
var _sfx_player: AudioStreamPlayer


func _ready() -> void:
    _music_player = AudioStreamPlayer.new()
    _music_player.name = "MusicPlayer"
    add_child(_music_player)

    _sfx_player = AudioStreamPlayer.new()
    _sfx_player.name = "SFXPlayer"
    add_child(_sfx_player)


func play_music(stream: AudioStream, restart: bool = false) -> void:
    if stream == null:
        return
    if not restart and _music_player.stream == stream and _music_player.playing:
        return
    _music_player.stream = stream
    _music_player.play()


func stop_music() -> void:
    _music_player.stop()


func play_sfx(stream: AudioStream) -> void:
    if stream == null:
        return
    _sfx_player.stream = stream
    _sfx_player.play()
