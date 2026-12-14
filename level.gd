extends Node3D
class_name Level

@onready var enemies: Node3D = $Enemies
var enemies_count: int

var packed_van: PackedScene = preload("res://Enemies/Van/van.tscn")
var packed_turret: PackedScene = preload("res://Enemies/Turrets/turret.tscn")

func _ready() -> void:
	spawn_enemies()

func spawn_enemies() -> void:
	enemies_count = min(5 + (Levelmanager.level_count * 2), 30)
	
	for i in range(0, enemies_count):
		var enemy: Turret
		if randi_range(0, 1) == 1:
			enemy = packed_van.instantiate()
		else:
			enemy = packed_turret.instantiate()
		
		enemies.add_child(enemy)
		enemy.died.connect(reduce_enemies_count)
		enemy.position = Vector3(randf_range(0, 87), 0, randf_range(0, 54))

func reduce_enemies_count() -> void:
	enemies_count -= 1
	print(enemies_count)

func is_enemies_defeated() -> bool:
	return 2 >= enemies_count
