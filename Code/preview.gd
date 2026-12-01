@tool
extends Control

@export_range(1,20) var Size : int = 6:
	set(value):
		Size = value
		UpdateMap()
@export_range(1,5) var Map : int = 1:
	set(value):
		Map = value
		UpdateMap()
@export var Buildings : Dictionary[Vector2i,String] = {}:
	set(value):
		Buildings = value
		Update()

func Update():
	for b in Buildings.keys():
		$Buildings/Buildings.set_cell(Buildings[b],0,Global.BuildingData[b]["atlas_coords"])

func UpdateMap():
	size = Vector2(Size * 32,Size * 32)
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
	
