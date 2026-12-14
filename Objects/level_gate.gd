extends Node3D

@export var level: Level
@onready var gate_sprite: AnimatedSprite3D = $Wall
var open: bool = false

func _process(_delta: float) -> void:
	if !open:
		if level.is_enemies_defeated():
			gate_sprite.frame = 4
			open = true

func _on_area_3d_body_entered(body: Node3D) -> void:
	if open and body is Player_1:
		Levelmanager.save_player(body)
		body.get_parent().remove_child(body)
		call_deferred("change_level")

func change_level():
	Levelmanager.load_next_level()
