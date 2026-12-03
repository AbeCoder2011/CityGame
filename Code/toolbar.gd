extends Control


func _on_achievements_pressed() -> void:
	$"../Achievements/Animation".play("Open")


func _on_book_pressed() -> void:
	$"../InfoBook/Open_Close_Anim".play("open")
