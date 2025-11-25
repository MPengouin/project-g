extends Control

@onready var button_container: PanelContainer = $ButtonContainer
@onready var title: RichTextLabel = $Title
@onready var settings_menu: Panel = $SettingsMenu


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_container.visible = true
	title.visible = true
	settings_menu.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	# get_tree().change_scene_to_file("") uncomment and add path to stage1 or lobby whatever is decided
	print("play button pressed")


func _on_settings_pressed() -> void:
	button_container.visible = false
	title.visible = false
	settings_menu.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_settings_back_pressed() -> void:
	button_container.visible = true
	title.visible = true
	settings_menu.visible = false
