extends CanvasLayer

@export var rotation_sensitivity: float = 0.01

@onready var item_pivot: Node3D = $ItemPreview/SubViewport/PreviewRoot/ItemPivot

var current_item: InspectableObject = null
var preview_mesh: MeshInstance3D = null

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(("ui_cancel")):
		get_viewport().set_input_as_handled()
		close()

	if event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			item_pivot.rotate_y(event.relative.x * rotation_sensitivity)
			item_pivot.rotate_x(event.relative.y * rotation_sensitivity)

func open(item: InspectableObject) -> void:
	item_pivot.rotation = Vector3.ZERO
	current_item = item
	preview_mesh = MeshInstance3D.new()
	preview_mesh.mesh = current_item.mesh.mesh
	preview_mesh.material_override = current_item.mesh.material_override
	item_pivot.add_child(preview_mesh)

	show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true

func close() -> void:
	if is_instance_valid(preview_mesh):
		preview_mesh.queue_free()
		preview_mesh = null
		
	hide()
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
