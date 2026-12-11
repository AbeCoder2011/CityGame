extends Control

var PageData : Array[String] = [
	"main page",
	"main page_R",
	"progression",
	"progression_R",
	"categories",
	"categories_R",
]

var CategoryStarters = {
	"housing":"Basic House",
	"shops":"Small Supermarket",
	"power":"Thermal Power Plant",
	"nature":"Pocket Park",
	"industry":"Small Factory",
	"transport":"Train Station",
	"entertainment":"Theme Park",
	"end":"None",
}

var CategoryPages = {}
var BuildingPages = {}

var MAX_PAGE = 100
const BUILDING_PAGE_START = 4
var PAGE_FLIP_SPEED := 1.0 # No of seconds to flip page

var tileset = preload("res://Assets/Tilesheets/BuildingTiles/tiles.png")

# INCREMENTS BY STEPS OF 2 (one for each side of the page
var page = 0

var flipping : int = 0
var flip_var : float
var past_midpoint = false

func _ready() -> void:
	SetupBuildingPages()
	Finish()
	SetupBookmarks()

func SetupBookmarks():
	for n : Button in $Bookmarks.get_children():
		match n.name:
			"main":
				n.pressed.connect(FlipToPage.bind(0))
			"categories":
				n.pressed.connect(FlipToPage.bind(4))
			
			"housing":
				n.pressed.connect(FlipToPage.bind(CategoryPages["housing"]))
			"shops":
				n.pressed.connect(FlipToPage.bind(CategoryPages["shops"]))
			"power":
				n.pressed.connect(FlipToPage.bind(CategoryPages["power"]))
			"nature":
				n.pressed.connect(FlipToPage.bind(CategoryPages["nature"]))
			"industry":
				n.pressed.connect(FlipToPage.bind(CategoryPages["industry"]))
			"transport":
				n.pressed.connect(FlipToPage.bind(CategoryPages["transport"]))
			"entertainment":
				n.pressed.connect(FlipToPage.bind(CategoryPages["entertainment"]))
			
			
			
			
			
func SetupBuildingPages():
	for n in Global.BuildingData.keys():
		if n in ["None"]: # All buildings to exclude from
			continue 
		if n in CategoryStarters.values():
			CategoryPages[CategoryStarters.find_key(n)] = len(PageData)
			PageData.append("cat_" + CategoryStarters.find_key(n))
			PageData.append("cat_" + CategoryStarters.find_key(n) + "_R")
		BuildingPages[str(n)] = len(PageData)
		PageData.append("building_" + str(n))
		PageData.append("building_" + str(n) + "_R")
	MAX_PAGE = len(PageData)

func _process(delta: float) -> void:
	match flipping:
		-1:
			flip_var = clamp(flip_var + (delta / PAGE_FLIP_SPEED),0,1)
			# clamp if not yet past midpoint to avoid overshooting a frame
			if !past_midpoint:
				flip_var = clamp(flip_var,0,.5)
			$LeftPage.scale = Vector2(cos(PI*flip_var),1)
			# check midpoint passed
			if flip_var >= .5 and !past_midpoint:
				RenderPage($LeftPage/Content,page + 1)
				for content in $LeftPage/Content.get_children():
					content.scale = Vector2(-1,1)
				past_midpoint = true
			# finished
			if flip_var >= 1:
				Finish()
		1:
			flip_var = clamp(flip_var + (delta / PAGE_FLIP_SPEED),0,1)
			# clamp if not yet past midpoint to avoid overshooting a frame
			if !past_midpoint:
				flip_var = clamp(flip_var,0,.5)
			$RightPage.scale = Vector2(cos(PI*flip_var),1)
			# check midpoint passed
			if flip_var >= .5 and !past_midpoint:
				RenderPage($RightPage/Content,page)
				for content in $RightPage/Content.get_children():
					content.scale = Vector2(-1,1)
				past_midpoint = true
			# finished
			if flip_var >= 1:
				Finish()

func _input(event: InputEvent) -> void:
	if event.is_action("left") and flipping == 0:
		if CheckPageFlip(1):
			FlipPage(1)
	if event.is_action("right") and flipping == 0:
		if CheckPageFlip(-1):
			FlipPage(-1)

func Finish():
	flipping = 0
	# reset scales
	for content in $LeftPage/Content.get_children():
		content.scale = Vector2.ONE
	for content in $RightPage/Content.get_children():
		content.scale = Vector2.ONE
	$LeftPage.scale = Vector2.ONE
	$RightPage.scale = Vector2.ONE
	# set correct page info
	RenderPage($LeftPage/Content,page)
	RenderPage($RightPage/Content,page + 1)



func FlipPage(dir:int):
	flipping = dir
	flip_var = 0
	past_midpoint = false
	# update page
	page += dir * 2
	RenderPage($BackPage/ContentL,page)
	RenderPage($BackPage/ContentR,page + 1)
	
	match dir:
		-1:
			$LeftPage.z_index = 2
			$RightPage.z_index = 1
		1:
			$LeftPage.z_index = 1
			$RightPage.z_index = 2


func CheckPageFlip(dir:int) -> bool:
	var new_page = (page + 2 * dir)
	return 0 <= new_page and new_page <= MAX_PAGE


func GenerateBuildingText(b:String) -> String:
	var out = "[font=res://Assets/Fonts/ShantellSans.ttf][color=black][font_size=32]"
	out += b
	out += "\nBase cost: [tile x=0 y=0 f=2]res://Assets/icons.png[/tile] %s" % Global.GetBigNumber(Global.BuildingData[b]["cost"])
	return out


func RenderPage(content_node:Control,target_page:int):
	# hide all page contents
	for node in content_node.get_children():
		if not node.name in ["PageNo","NextPage","PrevPage"]:
			node.hide()
	content_node.get_node("PageNo").text = str(target_page) # Set page number
	var d : Array = PageData[target_page].split("_")
	match d.get(0): 
		"building":
			if d[-1] == "R":
				content_node.get_node("BuildingDesc").show()
				content_node.get_node("BuildingDesc").Update(d.get(1))
			else:
				content_node.get_node("Building").show()
				content_node.get_node("Building/BuildingIcon").texture = AtlasTexture.new()
				content_node.get_node("Building/BuildingIcon").texture.atlas = tileset
				content_node.get_node("Building/BuildingIcon").texture.region = Rect2(Global.BuildingData[d.get(1)]["atlas_coords"] * 16,Global.BuildingData[d.get(1)].get("size",Vector2i(1,1))*16)
				content_node.get_node("Building/Desc").source_text = GenerateBuildingText(d.get(1))
		"categories":
			if d[-1] == "R":
				content_node.get_node("CatDesc").show()
			else:
				content_node.get_node("Categories").show()
		"cat":
			if d[-1] == "R":
				pass
			else:
				content_node.get_node("CatBuildings").show()
				var end = CategoryStarters.keys()[CategoryStarters.keys().find(d.get(1)) + 1]
				content_node.get_node("CatBuildings").InitCategory(CategoryStarters[d.get(1)],CategoryStarters[end],d.get(1))
		"main page":
			if d[-1] == "R":
				pass
			else:
				content_node.get_node("MainPage").show()
		"progression":
			if d[-1] == "R":
				content_node.get_node("ProgressionR").show()
			else:
				content_node.get_node("Progression").show()
			
func FlipToPage(new_page:int):
	if not 0 <= new_page or not new_page <= MAX_PAGE:
		return
	if new_page == page:
		return
	flip_var = 0
	past_midpoint = false
	if new_page > page:
		flipping = 1
		$LeftPage.z_index = 1
		$RightPage.z_index = 2
	else:
		flipping = -1
		$LeftPage.z_index = 2
		$RightPage.z_index = 1
	page = new_page
	RenderPage($BackPage/ContentL,page)
	RenderPage($BackPage/ContentR,page + 1)
