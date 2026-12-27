extends CanvasLayer

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed(("ui_cancel")):
        get_viewport().set_input_as_handled()
        hide()
        get_tree().paused = false
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func open() -> void:
    show()
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
    get_tree().paused = true