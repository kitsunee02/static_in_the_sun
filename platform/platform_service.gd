extends Node
## Keep platform checks here rather than scattering OS checks through gameplay.

var platform_id: String = "unknown"
var is_mobile: bool = false
var has_touch_input: bool = false


func _ready() -> void:
    platform_id = OS.get_name().to_lower()
    is_mobile = platform_id == "android" or platform_id == "ios"
    has_touch_input = is_mobile or DisplayServer.is_touchscreen_available()


func should_show_touch_controls() -> bool:
    return has_touch_input


func is_web_build() -> bool:
    return OS.has_feature("web")


func get_platform_id() -> String:
    return platform_id
