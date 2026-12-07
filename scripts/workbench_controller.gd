extends StaticBody3D
class_name WorkbenchController

# ==============================================================================
# WORKBENCH CONTROLLER («Верстак и общие запасы»)
# Manages team resources:
# • 🪵 Wood materials (Древесина)
# • 🔩 Scrap materials (Металлолом)
# • 🔮 Cultist stones (Камни культистов)
#
# Levels 1 to 4 & Upgrade Costs:
# • Lvl 1 -> 2: 5 wood, 1 scrap
# • Lvl 2 -> 3: 15 wood, 10 scrap
# • Lvl 3 -> 4: 30 wood, 20 scrap, 2 cultist stones
# ==============================================================================

signal wood_materials_changed(new_amount: int)
signal scrap_materials_changed(new_amount: int)
signal cultist_stones_changed(new_amount: int)
signal workbench_upgraded(new_level: int)

@export var workbench_level: int = 1
@export var wood_materials: int = 0
@export var scrap_materials: int = 0
@export var cultist_stones: int = 0

var _status_label: Label3D = null
var _plank_stack: Node3D = null
var _scrap_pile: Node3D = null

func _ready() -> void:
	add_to_group("workbench")
	_setup_display()
	_update_display()

func _setup_display() -> void:
	_status_label = find_child("WorkbenchLabel", true, false) as Label3D
	if not _status_label:
		_status_label = Label3D.new()
		_status_label.name = "WorkbenchLabel"
		_status_label.position = Vector3(0, 2.3, 0)
		_status_label.font_size = 24
		_status_label.outline_size = 6
		_status_label.outline_modulate = Color(0.05, 0.05, 0.05)
		_status_label.modulate = Color(0.95, 0.85, 0.4)
		_status_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		add_child(_status_label)
	
	_plank_stack = find_child("WoodPlankStack", true, false) as Node3D
	if not _plank_stack:
		_plank_stack = Node3D.new()
		_plank_stack.name = "WoodPlankStack"
		_plank_stack.position = Vector3(-0.55, 1.02, 0.15)
		add_child(_plank_stack)

	_scrap_pile = find_child("ScrapPile", true, false) as Node3D
	if not _scrap_pile:
		_scrap_pile = Node3D.new()
		_scrap_pile.name = "ScrapPile"
		_scrap_pile.position = Vector3(0.55, 1.02, 0.15)
		add_child(_scrap_pile)

func add_wood_material(amount: int = 1) -> void:
	wood_materials += amount
	_update_display()
	_spawn_visual_wood_plank()
	emit_signal("wood_materials_changed", wood_materials)
	print("Workbench: Added %d wood! Total: %d" % [amount, wood_materials])

func add_scrap_material(amount: int = 1) -> void:
	scrap_materials += amount
	_update_display()
	_spawn_visual_scrap_piece()
	emit_signal("scrap_materials_changed", scrap_materials)
	print("Workbench: Added %d scrap! Total: %d" % [amount, scrap_materials])

func add_cultist_stone(amount: int = 1) -> void:
	cultist_stones += amount
	_update_display()
	emit_signal("cultist_stones_changed", cultist_stones)
	print("Workbench: Added %d cultist stone! Total: %d" % [amount, cultist_stones])

func get_wood_materials() -> int:
	return wood_materials

func get_scrap_materials() -> int:
	return scrap_materials

func get_cultist_stones() -> int:
	return cultist_stones

func can_upgrade() -> bool:
	if workbench_level >= 4:
		return false
	match workbench_level:
		1: return wood_materials >= 5 and scrap_materials >= 1
		2: return wood_materials >= 15 and scrap_materials >= 10
		3: return wood_materials >= 30 and scrap_materials >= 20 and cultist_stones >= 2
	return false

func upgrade_workbench() -> bool:
	if not can_upgrade():
		return false
	match workbench_level:
		1:
			wood_materials -= 5
			scrap_materials -= 1
		2:
			wood_materials -= 15
			scrap_materials -= 10
		3:
			wood_materials -= 30
			scrap_materials -= 20
			cultist_stones -= 2
	
	workbench_level += 1
	_update_display()
	emit_signal("wood_materials_changed", wood_materials)
	emit_signal("scrap_materials_changed", scrap_materials)
	emit_signal("cultist_stones_changed", cultist_stones)
	emit_signal("workbench_upgraded", workbench_level)
	print("Workbench upgraded to Level %d!" % workbench_level)
	return true

func can_craft(recipe_key: String) -> bool:
	var gb = load("res://scripts/game_balance.gd")
	if not gb or not "CRAFTING_RECIPES" in gb:
		return false
	var recipes = gb.CRAFTING_RECIPES
	if not recipes.has(recipe_key):
		return false
	var r = recipes[recipe_key]
	if workbench_level < r.get("level", 1):
		return false
	if wood_materials < r.get("wood", 0):
		return false
	if scrap_materials < r.get("scrap", 0):
		return false
	if cultist_stones < r.get("cultist_stones", 0):
		return false
	return true

func craft_recipe(recipe_key: String) -> bool:
	if not can_craft(recipe_key):
		return false
	var gb = load("res://scripts/game_balance.gd")
	var r = gb.CRAFTING_RECIPES[recipe_key]
	wood_materials -= r.get("wood", 0)
	scrap_materials -= r.get("scrap", 0)
	cultist_stones -= r.get("cultist_stones", 0)
	_update_display()
	emit_signal("wood_materials_changed", wood_materials)
	emit_signal("scrap_materials_changed", scrap_materials)
	emit_signal("cultist_stones_changed", cultist_stones)
	print("Workbench: Crafted %s!" % r.get("name", recipe_key))
	return true

func _update_display() -> void:
	if not _status_label:
		_setup_display()
	if _status_label:
		var stones_str = ""
		if cultist_stones > 0 or workbench_level >= 3:
			stones_str = " | 🔮 Камни: %d" % cultist_stones
		_status_label.text = "🛠️ ВЕРСТАК (УРОВЕНЬ %d)\n🪵 Древесина: %d шт. | 🔩 Лом: %d шт.%s" % [
			workbench_level, wood_materials, scrap_materials, stones_str
		]

func _spawn_visual_wood_plank() -> void:
	if not _plank_stack:
		return
	var count = _plank_stack.get_child_count()
	if count < 8:
		var mesh_inst = MeshInstance3D.new()
		var box = BoxMesh.new()
		box.size = Vector3(0.48, 0.05, 0.22)
		mesh_inst.mesh = box
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(0.72, 0.52, 0.32)
		mat.roughness = 0.7
		mesh_inst.material_override = mat
		mesh_inst.position = Vector3(0, count * 0.055, 0)
		mesh_inst.rotation.y = randf_range(-0.06, 0.06)
		_plank_stack.add_child(mesh_inst)
		
		mesh_inst.scale = Vector3(1.3, 1.3, 1.3)
		var tw = create_tween()
		tw.tween_property(mesh_inst, "scale", Vector3.ONE, 0.2).set_trans(Tween.TRANS_BOUNCE)

func _spawn_visual_scrap_piece() -> void:
	if not _scrap_pile:
		return
	var count = _scrap_pile.get_child_count()
	if count < 6:
		var mesh_inst = MeshInstance3D.new()
		var box = BoxMesh.new()
		box.size = Vector3(0.18, 0.12, 0.18)
		mesh_inst.mesh = box
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(0.6, 0.65, 0.7)
		mat.metallic = 0.8
		mesh_inst.material_override = mat
		mesh_inst.position = Vector3(randf_range(-0.1, 0.1), count * 0.06, randf_range(-0.1, 0.1))
		_scrap_pile.add_child(mesh_inst)
