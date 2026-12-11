extends Trap


# Исчезновение группы ловушек
func apply_trap_change() -> void:
	remove_all_traps()
