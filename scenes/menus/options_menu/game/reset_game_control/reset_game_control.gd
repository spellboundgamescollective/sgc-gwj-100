extends HBoxContainer

const RESET_STRING := "Reset Game:"
const CONFIRM_STRING := "Confirm Reset:"

@onready var cancel_button:Button = %CancelButton
@onready var confirm_button:Button = %ConfirmButton
@onready var reset_button:Button = %ResetButton
@onready var reset_label:Label = %ResetLabel

signal reset_confirmed

func _on_cancel_button_pressed() -> void:
	cancel_button.hide()
	confirm_button.hide()
	reset_button.show()
	reset_button.grab_focus()
	reset_label.text = RESET_STRING

func _on_reset_button_pressed() -> void:
	cancel_button.show()
	confirm_button.show()
	cancel_button.grab_focus()
	reset_button.hide()
	reset_label.text = CONFIRM_STRING

func _on_confirm_button_pressed() -> void:
	reset_confirmed.emit()
	get_tree().paused = false
	get_tree().reload_current_scene()
