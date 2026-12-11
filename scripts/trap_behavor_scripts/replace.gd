extends Trap

# Сцена для замены ловушек
@export var replacement_scene: PackedScene

# Позиция размещения новой сцены
@export var replacement_position: Vector2 = Vector2.ZERO


# Замена группы ловушек
func apply_trap_change() -> void:
	if replacement_scene == null:
		return

	var replacement = replacement_scene.instantiate()

	get_parent().add_child(replacement)

	replacement.global_position = global_position + replacement_position

	remove_all_traps()
