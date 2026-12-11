
extends CanvasLayer

# Сигнал завершения текущей реплики
signal message_advanced

# Ссылки на элементы интерфейса
@onready var panel: Panel = $Panel
@onready var label: Label = $Panel/Label
@onready var audio: AudioStreamPlayer2D = $Panel/Label/AudioStreamPlayer2D

# Позиция отображаемого символа
var character_pos: int = 0

# Состояние отображения диалога
var is_showing: bool = false

# Состояние печати текста
var is_typing: bool = false

# Полный текст текущей реплики
var current_text: String = ""


func _ready() -> void:
	panel.hide()


# Отображение нескольких реплик
func show_messages(messages: Array) -> void:
	is_showing = true
	panel.show()

	for message in messages:
		current_text = message
		character_pos = 0
		is_typing = true
		label.text = ""

		# Постепенное отображение текста
		while character_pos < current_text.length():
			if not is_showing:
				return

			character_pos += 1
			audio.pitch_scale = randf_range(0.8, 1.2)

			await get_tree().create_timer(0.02).timeout

			if not is_showing:
				return

			audio.play()
			label.text = current_text.substr(0, character_pos)

		is_typing = false

		# Ожидание переключения реплики
		await message_advanced

	# Завершение монолога
	hide_message()


# Отображение одной реплики
func show_message(text: String) -> void:
	await show_messages([text])


# Скрытие диалогового окна
func hide_message() -> void:
	is_showing = false
	is_typing = false
	panel.hide()


# Обработка переключения реплик
func _unhandled_input(event: InputEvent) -> void:
	if not is_showing:
		return

	if not event.is_action_pressed("ui_accept"):
		return

	get_viewport().set_input_as_handled()

	# Завершение печати текущей реплики
	if is_typing:
		character_pos = current_text.length()
		label.text = current_text
		is_typing = false
		return

	# Переход к следующей реплике
	message_advanced.emit()
