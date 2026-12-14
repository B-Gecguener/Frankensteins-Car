extends Node3D

@onready var enemies: Node3D = $Enemies

var packed_van: PackedScene = preload("res://Enemies/Van/van.tscn")
var packed_turret: PackedScene = preload("res://Enemies/Turrets/turret.tscn")

func _ready() -> void:
	spawn_enemies()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_enemies() -> void:
	var enemy_amount: int = 5 + (Levelmanager.level_count * 2)
	
	for i in range(0, enemy_amount):
		var enemy: Node3D
		if randi_range(0, 1) == 1:
			enemy = packed_van.instantiate()
		else:
			enemy = packed_turret.instantiate()
		
		enemies.add_child(enemy)
		enemy.position = Vector3(randf_range(0, 87), 0, randf_range(0, 54))
