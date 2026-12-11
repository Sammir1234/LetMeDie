extends TileMapLayer
class_name Trap


# Идентификатор счётчика смертей
@export var trap_id: int = 0

# Применение изменения ловушек
func apply_trap_change() -> void:
	pass


# Удаление всех ловушек
func remove_all_traps() -> void:
	clear()
