extends Area2D

@export var test_id: int = 1

@onready var narrator_ui = get_node("/root/Test/NarratorUI")


# Запуск теста
func _ready() -> void:
	body_entered.connect(_on_body_entered)


# Обработка входа персонажа
func _on_body_entered(body: Node2D) -> void:
	if body.name != "MainChar":
		return

	match test_id:
		1:
			await test_single_message()
		2:
			await test_long_message()
		3:
			await test_multiple_messages()


# Проверка одной реплики
func test_single_message() -> void:
	await narrator_ui.show_message("Привет! Это тестовое сообщение.")
	await narrator_ui.message_advanced
	narrator_ui.hide_message()


# Проверка длинной реплики
func test_long_message() -> void:
	await narrator_ui.show_message(
		"Это длинное сообщение, предназначенное для проверки постепенного отображения текста и возможности пропустить печать."
	)
	await narrator_ui.message_advanced
	narrator_ui.hide_message()


# Проверка нескольких реплик
func test_multiple_messages() -> void:
	var messages: Array[String] = [
		"Первая реплика.",
		"Вторая реплика.",
		"Третья реплика."
	]

	for message in messages:
		await narrator_ui.show_message(message)
		await narrator_ui.message_advanced

	narrator_ui.hide_message()
