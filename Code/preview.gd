@tool
extends Control

var arrow_texture = preload("res://Assets/arrow.png")
var line_texture = preload("res://Assets/dot.png")

@export_range(1,20) var Size : int = 6:
	set(value):
		Size = value
		UpdateMap()
@export_range(1,6) var Map : int = 1:
	set(value):
		Map = value
		UpdateMap()
@export var Buildings : Dictionary = {}:
	set(value):
		Buildings = value
		Update()
@export var Overlays : Dictionary = {}:
	set(value):
		Overlays = value
		UpdateOverlays()
@export var Arrows : Dictionary = {}:
	set(value):
		Arrows = value
		UpdateArrows()

var scale_offset : float = 1
var processed = false

func _ready() -> void:
	processed = true

func Update():
	$Buildings/Buildings.clear()
	for pos in Buildings:
		if Buildings[pos] == "Fishing Dock":
			$Buildings/Buildings.set_cell(pos,0,Global.BuildingData[Buildings[pos]]["atlas_coords"],TileSetAtlasSource.TRANSFORM_TRANSPOSE | TileSetAtlasSource.TRANSFORM_FLIP_H)
		else:
			$Buildings/Buildings.set_cell(pos,0,Global.BuildingData[Buildings[pos]]["atlas_coords"])

func UpdateMap():
	custom_minimum_size = Vector2(Size * 32,Size * 32) * scale_offset
	custom_maximum_size = Vector2(Size * 32,Size * 32) * scale_offset
	for n : Control in get_children():
		n.scale = Vector2.ONE * scale_offset
	if not processed:
		return
	for map in $Maps.get_children():
		map.hide()
	match Map:
		1:
			$Maps/Map1.show()
		2:
			$Maps/Map2.show()
		3:
			$Maps/Map3.show()
		4:
			$Maps/Map4.show()
		5:
			$Maps/Map5.show()
		6:
			$Maps/Map6.show()

func UpdateOverlays():
	for o in $Overlays.get_children():
		o.queue_free()
	for overlay in Overlays.keys():
		var rect : ColorRect = ColorRect.new()
		rect.color = Color(.5,.5,.5,.6)
		rect.position = Vector2(overlay * 32) - Vector2(Overlays[overlay] * 32,Overlays[overlay] * 32) - Vector2(2,2)
		rect.size = Vector2(Overlays[overlay] * 64,Overlays[overlay] * 64) + Vector2(32,32) + Vector2(4,4)
		rect.pivot_offset_ratio = Vector2(.5,.5)
		$Overlays.add_child(rect)
		
func UpdateArrows():
	if not processed:
		return
	for n in $Arrows.get_children():
		n.queue_free()
	for start in Arrows.keys():
		var data = Arrows[start]
		var line : Line2D = Line2D.new()
		#var arrow : TextureRect = TextureRect.new()
		#arrow.texture = arrow_texture
		#arrow.pivot_offset_ratio = Vector2(.5,.5)
		#arrow.size = Vector2(8,8)
		#arrow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		#arrow.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		#arrow.position = Vector2(data["end"] * 32) + Vector2(8,8)
		#arrow.rotation = Vector2(start).direction_to(data["end"]).angle() + PI
		line.add_point(Vector2(data["end"] * 32) + Vector2(16,16))
		line.add_point(Vector2(start * 32) + Vector2(16,16))
		line.end_cap_mode = Line2D.LINE_CAP_ROUND
		line.begin_cap_mode = Line2D.LINE_CAP_ROUND
		line.width = 8
		#line.add_child(arrow)
		line.default_color = data.get("color",Color.RED)
		line.set_texture(line_texture)
		line.set_texture_mode(Line2D.LINE_TEXTURE_TILE)
		$Arrows.add_child(line)
		
