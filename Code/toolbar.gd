extends Control

var book_open = false

func _ready() -> void:
	$"../InfoBook".visible = book_open
	$"../Background".visible = book_open

func _on_achievements_pressed() -> void:
	$"../Achievements/Animation".play("Open")




func _on_book_pressed() -> void:
	book_open = !book_open
	$"../InfoBook".visible = book_open
	$"../Background".visible = book_open
	if book_open:
		$"../InfoBook/Open_Close_Anim".play("open")
