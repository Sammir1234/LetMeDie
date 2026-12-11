extends Trap

# Направление перемещения
@export var move_direction: Vector2 = Vector2(0, -1)

# Скорость перемещения
@export var move_speed: float = 100.0

# Расстояние перемещения
@export var move_distance: float = 100.0

var is_moving: bool = false


# Перемещение группы ловушек
func apply_trap_change() -> void:
	if is_moving:
		return

	if move_speed <= 0 or move_direction == Vector2.ZERO:
		return

	is_moving = true

	var target_position = position + move_direction.normalized() * move_distance
	var move_duration = move_distance / move_speed

	var tween = create_tween()

	tween.tween_property(
		self,
		"position",
		target_position,
		move_duration
	)

	await tween.finished

	is_moving = false
