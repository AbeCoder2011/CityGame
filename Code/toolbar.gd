extends Control


func _on_achievements_pressed() -> void:
	$"../Achievements/Animation".play("Open")


func _on_book_pressed() -> void:
	$"../InfoBook".visible = !$"../InfoBook".visible
