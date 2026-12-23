class_name UIButton
extends TextureButton

enum ButtonAction { Reload, Navigate, Custom }

@export_group("Settings")
@export var icon_offset: Vector2 = Vector2.ZERO
@export var icon_size: Vector2 = Vector2(40, 40)
@export var icon_texture: Texture2D
@export var icon_color: Color = Color.BLACK

@export_group("Functions")
@export var button_action: ButtonAction = ButtonAction.Reload
@export_file_path("*.tscn") var navigate_path: String

@onready var icon: TextureRect = $Icon


func _ready() -> void:
	if (icon_texture):
		icon.texture = icon_texture
	icon.size = icon_size
	icon.offset_transform_position = icon_offset
	icon.self_modulate = icon_color


func _on_pressed() -> void:
	match (button_action):
		ButtonAction.Reload:
			get_tree().reload_current_scene()
			
		ButtonAction.Navigate:
			if (ResourceLoader.exists(navigate_path)): 
				get_tree().change_scene_to_file(navigate_path)
