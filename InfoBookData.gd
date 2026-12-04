extends Node

var BuildingData = {
	"Basic House":{
		"desc":"A small house that is the starting point for your adventure. It houses 2 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 2 power is supplied to this building, it's\n   base population will double to 4.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4\n    tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	},"Double House":{
		"desc":"A double house that is expanded to house 2 families. It houses 4 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 4 power is supplied to this building, it's\n    base population will double to 8.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4 tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	},"Small Apartment Complex":{
		"desc":"A 5 story apartment complex that has room for many families. It houses 8 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 8 power is supplied to this building, it's\n    base population will double to 16.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4\n     tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	},"Large Apartment Complex":{
		"desc":"A large highrise building having room for even more families. It houses 24 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 24 power is supplied to this building, it's\n    base population will double to 48.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4\n     tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	},"Mega Apartment Complex":{
		"desc":"A huge apartment block featuring 3 different interconnected towers. It houses 64 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 64 power is supplied to this building, it's\n    base population will double to 128.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4\n     tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	},"Giant Apartment Complex":{
		"desc":"The ultimate apartment building. It houses 256 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 256 power is supplied to this building, it's\n   base population will double to 512.\n- Happiness is decided by a few factors: \n   - +8 happiness for each entertainment point within 4\n     tiles\n   - +0.25 happiness for each nature point within 7 tiles\n   - /2 happiness for each industry building within 8 tiles\n   - A happiness debuff for housing near each other",
		"example1":{"size":11,"map":1,"scale":.7,"buildings":{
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
	}, "Small Supermarket":{
		"desc":"A small supermarket supplying goods to nearby people. It gives 0.5 coins for every person within one tile.",
		"example1":{"size":4,"map":1,"scale":2.0,"buildings":{
			Vector2i(1,1):"Small Supermarket",
			Vector2i(1,2):"Basic House",
			},"overlays":{
				Vector2(1,1):1,
			},"arrows":{
				Vector2i(1,2):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
			}
		}
	}, "Large Supermarket":{
		"desc":"A large supermarket supplying goods to people in a wider range. It gives 0.75 coins for every person within three tiles.",
		"example1":{"size":7,"map":1,"scale":2.0,"buildings":{
			Vector2i(1,1):"Large Supermarket",
			Vector2i(3,2):"Basic House",
			Vector2i(4,2):"Double House",
			Vector2i(3,4):"Small Apartment Complex",
			},"overlays":{
				Vector2(2,2):3,
			},"arrows":{
				Vector2i(3,2):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
				Vector2i(4,2):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
				Vector2i(3,4):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
			}
		}
	}, "Restaurant":{
		"desc":"A small restaurant that makes dishes for citizens within 5 tiles. It follows this formula: min(meat, flour, products) * 0.05 * log(min(meat, flour, products)+1) / log(1.1)\n It requires three things to bake goods:\n - It requires flour from nearby mills within 4 tiles\n - It needs meat from butchers within 4 tiles.\n - It requires products from factories within 4 tiles.",
		"example1":{"size":7,"map":1,"scale":2.0,"buildings":{
			Vector2i(1,1):"Large Supermarket",
			Vector2i(3,2):"Basic House",
			Vector2i(4,2):"Double House",
			Vector2i(3,4):"Small Apartment Complex",
			},"overlays":{
				Vector2(2,2):3,
			},"arrows":{
				Vector2i(3,2):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
				Vector2i(4,2):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
				Vector2i(3,4):{"end":Vector2i(1,1),"color":Color("7dad5fff")},
			}
		}
	}
}
