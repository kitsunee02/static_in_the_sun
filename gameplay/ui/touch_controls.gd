extends Control
## Small virtual controls for touch devices. Desktop input remains unchanged.

const BUTTON_SIZE: Vector2 = Vector2(58.0, 58.0)
const BUTTON_STYLE: String = "font_size"

var _created_buttons: Array[Button] = []


func _ready() -> void:
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    if not PlatformService.should_show_touch_controls():
        visible = false
        return

    _create_action_button("◀", "move_left", 0.03, 1.0, 12.0, -76.0)
    _create_action_button("▶", "move_right", 0.03, 1.0, 136.0, -76.0)
    _create_action_button("▲", "move_up", 0.03, 1.0, 74.0, -138.0)
    _create_action_button("▼", "move_down", 0.03, 1.0, 74.0, -14.0)
    _create_action_button("E", "interact", 1.0, 1.0, -76.0, -76.0)


func _create_action_button(
    label_text: String,
    action_name: String,
    anchor_x: float,
    anchor_y: float,
    left_offset: float,
    top_offset: float
) -> void:
    var button := Button.new()
    button.text = label_text
    button.custom_minimum_size = BUTTON_SIZE
    button.anchor_left = anchor_x
    button.anchor_right = anchor_x
    button.anchor_top = anchor_y
    button.anchor_bottom = anchor_y
    button.offset_left = left_offset
    button.offset_top = top_offset
    button.offset_right = left_offset + BUTTON_SIZE.x
    button.offset_bottom = top_offset + BUTTON_SIZE.y
    button.focus_mode = Control.FOCUS_NONE
    button.modulate = Color(1.0, 1.0, 1.0, 0.82)
    add_child(button)

    button.button_down.connect(_press_action.bind(action_name))
    button.button_up.connect(_release_action.bind(action_name))
    button.mouse_exited.connect(_release_action.bind(action_name))
    _created_buttons.append(button)


func _press_action(action_name: String) -> void:
    Input.action_press(action_name)


func _release_action(action_name: String) -> void:
    Input.action_release(action_name)


func _exit_tree() -> void:
    for action_name: String in ["move_left", "move_right", "move_up", "move_down", "interact"]:
        Input.action_release(action_name)
