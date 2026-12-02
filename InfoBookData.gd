extends Node

const BuildingData = {
	"Basic House":{
		"desc":"",
		"example1":{"size":12,"map":1,"buildings":{
			Vector2i(1,1):"Basic House",
			Vector2i(2,2):"Double House",
			Vector2i(2,4):"Large Park",
			Vector2i(8,3):"Transformator Building",
			Vector2i(1,8):"Small Factory",
			},"overlays":{
				Vector2(0,0):9,
				Vector2(1,1):1,
			},"arrows":{
				Vector2i(8,3):{"end":Vector2i(1,1),"color":Color("#ad8c5fff")},
				Vector2i(2,4):{"end":Vector2i(1,1),"color":Color("#a1ffc5")},
				Vector2i(1,8):{"end":Vector2i(1,1),"color":Color("abababff")},
			}
		}
	}
}
