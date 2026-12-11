extends Node

# Сигнал изменения количества смертей в области
signal trap_death_count_changed(trap_id: int, count: int)

# Общее количество смертей
var total_death_count: int = 0

# Репутация у рассказчика
var reputation: int = 20

# Количество смертей в каждой области
var trap_death_count: Dictionary = {
	1: 0,
	2: 0,
	3: 0,
	4: 0,
	5: 0,
	6: 0,
	7: 0,
	8: 0,
	9: 0,
	10: 0,
	11: 0
}

# Количество побед
var win_count: int = 0

# Состояние активированных катсцен
var activated_triggers: Dictionary = {}


# Регистрация смерти персонажа
func register_death(trap_id: int) -> void:
	total_death_count += 1
	reputation -= 1
	
	trap_death_count[trap_id] = (
		trap_death_count.get(trap_id, 0) + 1
	)

	# Уведомление об изменении счётчика
	trap_death_count_changed.emit(
		trap_id,
		trap_death_count[trap_id]
	)


# Получение количества смертей в области
func get_trap_death_count(trap_id: int) -> int:
	return trap_death_count.get(trap_id, 0)


# Проверка активации триггера
func is_trigger_activated(trigger_id: StringName) -> bool:
	return activated_triggers.get(trigger_id, false)


# Регистрация активации триггера
func activate_trigger(trigger_id: StringName) -> void:
	activated_triggers[trigger_id] = true
