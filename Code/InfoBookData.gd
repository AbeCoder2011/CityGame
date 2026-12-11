extends Node

var BuildingData = {
	"Basic House":{
		"desc":"A small house that is the starting point for your adventure. It houses 2 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 2 power is supplied to this building through a\n   [url=Transformator_Building]transformator building[/url], it's base population will double \n   to 4.\n- Happiness is decided by a few factors: \n    - +8 happiness for each entertainment point within 4\n     tiles\n    - +0.25 happiness for each nature point within 7 tiles\n    - /2 happiness for each industry building within 8 tiles\n    - A happiness debuff for housing near each other",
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
		"desc":"A double house that is expanded to house 2 families. It houses 4 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 4 power is supplied to this building through a\n   [url=Transformator_Building]transformator building[/url], it's base population will double \n   to 8.\n- Happiness is decided by a few factors: \n    - +8 happiness for each entertainment point within 4 tiles\n    - +0.25 happiness for each nature point within 7 tiles\n    - /2 happiness for each industry building within 8 tiles\n    - A happiness debuff for housing near each other",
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
		"desc":"A 5 story apartment complex that has room for many families. It houses 8 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 8 power is supplied to this buildingthrough a\n   [url=Transformator_Building]transformator building[/url], it's base population will double\n   to 16.\n- Happiness is decided by a few factors: \n    - +8 happiness for each entertainment point within 4\n     tiles\n    - +0.25 happiness for each nature point within 7 tiles\n    - /2 happiness for each industry building within 8 tiles\n    - A happiness debuff for housing near each other",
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
		"desc":"A large highrise building having room for even more families. It houses 24 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 24 power is supplied to this buildingthrough a\n   [url=Transformator_Building]transformator building[/url], it's base population will double\n   to 48.\n - Happiness is decided by a few factors: \n     - +8 happiness for each entertainment point within 4\n       tiles\n     - +0.25 happiness for each nature point within 7 tiles\n      - /2 happiness for each industry building within 8 tiles\n     - A happiness debuff for housing near each other",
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
		"desc":"A huge apartment block featuring 3 different interconnected towers. It houses 64 people, but this can be improved by placing parks nearby, or providing the house with power.\n- Every park increases the population with 1% (1 + 0.01x)\n- If at least 64 power is supplied to this building\n   [url=Transformator_Building]transformator building[/url], it's base population will double\n   to 128.\n- Happiness is decided by a few factors: \n    - +8 happiness for each entertainment point within 4\n      tiles\n    - +0.25 happiness for each nature point within 7 tiles\n    - /2 happiness for each industry building within 8 tiles\n    - A happiness debuff for housing near each other",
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
		"example1":{"size":8,"map":3,"scale":1.5,"buildings":{
			Vector2i(1,6):"Restaurant",
			Vector2i(0,3):"Large Apartment Complex",
			Vector2i(3,3):"Mill",
			Vector2i(5,2):"Small Factory",
			Vector2i(5,6):"Butcher",
			Vector2i(6,7):"Animal Farm",
			},"overlays":{
				Vector2(1,6):4,
			},"arrows":{
				Vector2i(3,3):{"end":Vector2i(1,6),"color":Color("7dad5fff")},
				Vector2i(5,2):{"end":Vector2i(1,6),"color":Color("7dad5fff")},
				Vector2i(5,6):{"end":Vector2i(1,6),"color":Color("7dad5fff")},
				Vector2i(6,7):{"end":Vector2i(5,6),"color":Color("8b8b8bff")},
				Vector2i(0,3):{"end":Vector2i(1,6),"color":Color("5fa0adff")},
			}
		}
	}, "Mill":{
		"desc":"A mill that processes nearby wheat into edible grain. It produces 15 grain for each wheat patch within one tile. ",
		"example1":{"size":4,"map":3,"scale":2.0,"buildings":{
			Vector2i(0,2):"Mill",
			},"overlays":{
				Vector2(0,2):1,
			},"arrows":{
				Vector2i(0,1):{"end":Vector2i(0,2),"color":Color("c6d432ff")},
				Vector2i(1,1):{"end":Vector2i(0,2),"color":Color("c6d432ff")},
				Vector2i(1,2):{"end":Vector2i(0,2),"color":Color("c6d432ff")},
			}
		}
	}, "Animal Farm":{
		"desc":"An non-biological animal farm. It produces livestock to be used in butchers. ",
		"example1":{"size":4,"map":4,"scale":3.0,"buildings":{
			Vector2i(1,1):"Animal Farm",
			Vector2i(2,2):"Animal Farm",
			},"overlays":{
			},"arrows":{
				Vector2i(1,1):{"end":Vector2i(2,2),"color":Color("c6d432ff")},
			}
		}
	}, "Electronics Store":{
		"desc":"A small electronics store selling low-end tech to citizens. It gives 0.5 coins per citizen within 3 tiles",
		"example1":{"size":6,"map":4,"scale":2.0,"buildings":{
			Vector2i(1,1):"Electronics Store",
			Vector2i(3,2):"Small Apartment Complex",
			},"overlays":{
				Vector2(1,1):3,
			},"arrows":{
				Vector2i(3,2):{"end":Vector2i(1,1),"color":Color("32cbd4ff")},
			}
		}
	}, "Cafe":{
		"desc":"A cozy cafe selling coffee and other beverages to citizens. It gives 0.3 coins per citizen within 2 tiles",
		"example1":{"size":6,"map":2,"scale":2.0,"buildings":{
			Vector2i(2,1):"Cafe",
			Vector2i(4,2):"Small Apartment Complex",
			Vector2i(4,3):"Double House",
			},"overlays":{
				Vector2(2,1):2,
			},"arrows":{
				Vector2i(4,2):{"end":Vector2i(2,1),"color":Color("32cbd4ff")},
				Vector2i(4,3):{"end":Vector2i(2,1),"color":Color("32cbd4ff")},
			}
		}
	}, "Bakery":{
		"desc":"A small bakery selling freshly baked goods to nearby citizens. It gives 0.1 coins per citizen within 3 tiles, multiplied by the amount of wheat supplied within 3 tiles (wheat * population * 0.1).",
		"example1":{"size":6,"map":3,"scale":2.0,"buildings":{
			Vector2i(1,1):"Bakery",
			Vector2i(4,2):"Small Apartment Complex",
			Vector2i(4,3):"Double House",
			Vector2i(3,3):"Mill",
			},"overlays":{
				Vector2(1,1):3,
			},"arrows":{
				Vector2i(4,2):{"end":Vector2i(1,1),"color":Color("32cbd4ff")},
				Vector2i(4,3):{"end":Vector2i(1,1),"color":Color("32cbd4ff")},
				Vector2i(3,3):{"end":Vector2i(1,1),"color":Color("c3d432ff")},
			}
		}
	}, "Lumber Mill":{
		"desc":"A logging camp chopping trees from nearby (within 1 tile) forests, selling the wood to citizens within 4 tiles. Gives 0.7 coins per citizen, multiplied by the amount of forest nearby.\n - Sparse forests count for half\n - Dense forests count for one",
		"example1":{"size":6,"map":4,"scale":2.0,"buildings":{
			Vector2i(2,3):"Lumber Mill",
			Vector2i(5,1):"Small Apartment Complex",
			},"overlays":{
				Vector2(2,3):1,
			},"arrows":{
				Vector2i(5,1):{"end":Vector2i(2,3),"color":Color("32cbd4ff")},
				Vector2i(2,3):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(3,3):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(3,4):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(3,2):{"end":Vector2i(2,3),"color":Color("32c53eff")},
				Vector2i(1,2):{"end":Vector2i(2,3),"color":Color("32c53eff")},
				Vector2i(1,3):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(1,4):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(2,4):{"end":Vector2i(2,3),"color":Color("208228ff")},
				Vector2i(2,2):{"end":Vector2i(2,3),"color":Color("32c53eff")},
			}
		}
	}, "Fishing Hut":{
		"desc":"A small fishing hut used for catching small fish near the shoreline. It needs workers, requiring 8 citizens per fish caught. This number is then multiplied by the amount of water tiles around the fishing hut (population / 8 * water)",
		"example1":{"size":6,"map":2,"scale":2.0,"buildings":{
			Vector2i(1,1):"Fishing Hut",
			Vector2i(3,0):"Small Apartment Complex",
			},"overlays":{
				Vector2(1,1):1,
			},"arrows":{
				Vector2i(3,0):{"end":Vector2i(1,1),"color":Color("32cbd4ff")},
				Vector2i(0,1):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(0,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(1,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(2,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
			}
		}
	}, "Seafood Market":{
		"desc":"A seafood market used for selling fish to citizens within 4 tiles. It takes in fish from [url=Fishing_Hut]fishing huts[/url] within 4 tiles, and it takes exotic fish from [url=Fishing_Dock]Fishing Docks[/url] within 4 tiles. It uses pop*floor(log(fish+1)) + pop*floor(log(exoticfish*10+1)*exoticfish*0.2).",
		"example1":{"size":9,"map":6,"scale":1.0,"buildings":{
			Vector2i(1,1):"Fishing Boat",
			Vector2i(3,2):"Fishing Dock",
			Vector2i(4,4):"Seafood Market",
			},"overlays":{
				Vector2(4,4):1,
			},"arrows":{
				Vector2i(3,0):{"end":Vector2i(1,1),"color":Color("32cbd4ff")},
				Vector2i(0,1):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(0,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(1,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
				Vector2i(2,2):{"end":Vector2i(1,1),"color":Color("245b9bff")},
			}
		}
	}
}
