class_name InspectableObject
extends StaticBody3D

@export var description: String = "A small box."

func examine() -> void:
    print(description)