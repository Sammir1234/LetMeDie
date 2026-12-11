extends Area2D

# Идентификатор катсцены
var trigger_id1: StringName = &"Cutscene_21"
var trigger_id2: StringName = &"Cutscene_22"

# Идентификатор ловушки для проверки
var required_trap_id: int = 2

# Ловушка
@export var target_trap: Trap
@export var tutorial_bounce: TileMapLayer

# Интерфейс рассказчика
@export var narrator: Node

# Определение количества смертей
var death_count: int = Global.get_trap_death_count(required_trap_id)

@onready var narrator_hand: Sprite2D = $"../../NarratorHand"

# Проигрыватель анимаций
@onready var animation_player: AnimationPlayer = $Cutscene2


# Восстановление состояния катсцены
func _ready() -> void:
	if Global.is_trigger_activated(trigger_id1):
		if is_instance_valid(target_trap):
			tutorial_bounce.position = Vector2(350, 0)
	if Global.is_trigger_activated(trigger_id2):
		if is_instance_valid(target_trap):
			target_trap.remove_all_traps()


# Проверка входа персонажа
func _on_body_entered(body: Node2D) -> void:
	if body.name != "MainChar":
		return

	# Проверка количества смертей
	match death_count:
		3:
			if Global.is_trigger_activated(trigger_id1):
				return

			await start_cutscene1(body)
		5:
			if Global.is_trigger_activated(trigger_id2):
				return

			await start_cutscene2(body)

# Запуск катсцены 1
func start_cutscene1(body: Node2D) -> void:
	# Регистрация активации
	Global.activate_trigger(trigger_id1)

	# Запоминание состояния управления
	var previous_can_move: bool = body.get("can_move")

	# Блокировка персонажа
	body.set("can_move", false)

	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO

	# Первая часть монолога
	await narrator.show_messages([
		"Что, не можешь пройти такую простую ловушку, хехе?",
		"...",
		"Если честно я этого не планировал...",
		"Я даже не знаю, мне кажется помогать напрямую будет как-то...",
		"Э-э-э...",
		"О! Придумал!",
		"Как насчёт такого!"
	])

	# Запуск анимации
	if is_instance_valid(target_trap):
		animation_player.play("tutorial")
		await animation_player.animation_finished

	# Продолжение монолога
	await narrator.show_messages([
		"Как я мог забыть, обучение ведь самая важная часть любой игры!",
		"Или это всё таки излишняя сексуализация?"
	])

	# Возвращение управления
	body.set("can_move", previous_can_move)


# Запуск катсцены 2
func start_cutscene2(body: Node2D) -> void:
	# Регистрация активации
	Global.activate_trigger(trigger_id2)

	# Запоминание состояния управления
	var previous_can_move: bool = body.get("can_move")

	# Блокировка персонажа
	body.set("can_move", false)

	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO

	# Первая часть монолога
	await narrator.show_messages([
		"Хм... У тебя всё ещё проблемы с этим препятствием?",
		"Дай-ка подумать...",
		"...",
		"...",
		"Ладно, как насчёт такого?"
	])

	# Запуск анимации
	if is_instance_valid(target_trap):
		animation_player.play("crush")
		await animation_player.animation_finished

		# Удаление ловушки
		target_trap.remove_all_traps()

	# Продолжение монолога
	await narrator.show_messages([
		"Ну вот, может с ловушками дальше у тебя получится лучше.",
		"Это ведь так работает?"
	])

	# Возвращение управления
	body.set("can_move", previous_can_move)
