extends CanvasLayer
class_name GameHUD

@onready var prompt_label: Label = get_node_or_null("MarginContainer/PromptLabel")

func show_interaction_prompt(message: String) -> void:
	if prompt_label:
		prompt_label.text = message
		prompt_label.visible = not message.is_empty()
