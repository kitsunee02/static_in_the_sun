extends CharacterBody2D
## Uses shared input actions. Keyboard, controller and touch feed the same actions.

@export var move_speed: float = 90.0


func _physics_process(_delta: float) -> void:
    var direction := Input.get_vector(
        "move_left",
        "move_right",
        "move_up",
        "move_down"
    )
    velocity = direction * move_speed
    move_and_slide()
