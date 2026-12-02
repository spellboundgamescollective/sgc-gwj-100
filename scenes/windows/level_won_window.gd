@tool
extends PopupWindowPanel

signal continue_pressed
signal main_menu_pressed
signal restart_pressed

@onready var exit_button:Button = %ExitButton
@onready var exit_confirmation:ConfirmationPopupWindowPanel = %ExitConfirmation
@onready var main_menu_confirmation:ConfirmationPopupWindowPanel = %MainMenuConfirmation



func _ready() -> void:
	super._ready()
	if OS.has_feature("web"):
		exit_button.hide()

func _on_exit_button_pressed() -> void:
	exit_confirmation.show()

func _on_main_menu_button_pressed() -> void:
	main_menu_confirmation.show()

func _on_close_button_pressed() -> void:
	continue_pressed.emit()
	close()

func _on_main_menu_confirmation_confirmed() -> void:
	main_menu_pressed.emit()
	close()

func _on_restart_button_pressed() -> void:
	restart_pressed.emit()
	close()

func _on_exit_confirmation_confirmed() -> void:
	get_tree().quit()
