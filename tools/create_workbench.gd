@tool
extends SceneTree

func _init():
	print("--- Creating Ultra-Detailed Roblox Survival Workbench ---")
	
	var root = StaticBody3D.new()
	root.name = "Workbench"
	
	# Load project textures if available
	var wood_tex = load("res://99_nights_in_the_forest_pack_1.jpg")
	var bark_tex = load("res://textures/campfire_log_bark.png")
	
	# Materials
	var table_wood_mat = StandardMaterial3D.new()
	table_wood_mat.resource_name = "TableWood"
	if wood_tex:
		table_wood_mat.albedo_texture = wood_tex
		table_wood_mat.albedo_color = Color(0.92, 0.78, 0.60)
		table_wood_mat.uv1_scale = Vector3(1.5, 1.5, 1.0)
	else:
		table_wood_mat.albedo_color = Color(0.78, 0.58, 0.38)
	table_wood_mat.roughness = 0.70
	
	var wood_dark_mat = StandardMaterial3D.new()
	wood_dark_mat.resource_name = "WoodDarkFrame"
	wood_dark_mat.albedo_color = Color(0.38, 0.24, 0.14)
	wood_dark_mat.roughness = 0.85
	
	var red_chest_mat = StandardMaterial3D.new()
	red_chest_mat.resource_name = "WorkshopRed"
	red_chest_mat.albedo_color = Color(0.82, 0.22, 0.16)
	red_chest_mat.roughness = 0.55
	
	var metal_steel = StandardMaterial3D.new()
	metal_steel.resource_name = "SteelMetal"
	metal_steel.albedo_color = Color(0.80, 0.82, 0.86)
	metal_steel.metallic = 0.90
	metal_steel.roughness = 0.30
	
	var metal_dark = StandardMaterial3D.new()
	metal_dark.resource_name = "DarkCastIron"
	metal_dark.albedo_color = Color(0.22, 0.23, 0.25)
	metal_dark.metallic = 0.80
	metal_dark.roughness = 0.45
	
	var brass_mat = StandardMaterial3D.new()
	brass_mat.resource_name = "BrassMetal"
	brass_mat.albedo_color = Color(0.92, 0.76, 0.30)
	brass_mat.metallic = 0.85
	brass_mat.roughness = 0.35
	
	var blueprint_mat = StandardMaterial3D.new()
	blueprint_mat.resource_name = "BlueprintPaper"
	blueprint_mat.albedo_color = Color(0.22, 0.45, 0.80)
	blueprint_mat.roughness = 0.90
	
	var visuals = Node3D.new()
	visuals.name = "Visuals"
	root.add_child(visuals)
	
	# 1. TABLE TOP (Solid thick wooden work surface)
	var top = MeshInstance3D.new()
	top.name = "TableTop"
	var top_box = BoxMesh.new()
	top_box.size = Vector3(2.2, 0.12, 1.1)
	top.mesh = top_box
	top.material_override = table_wood_mat
	top.position = Vector3(0, 0.94, 0)
	visuals.add_child(top)
	
	# Protective steel rim on table front edge
	var front_rim = MeshInstance3D.new()
	front_rim.name = "FrontSteelRim"
	var rim_box = BoxMesh.new()
	rim_box.size = Vector3(2.22, 0.04, 0.04)
	front_rim.mesh = rim_box
	front_rim.material_override = metal_steel
	front_rim.position = Vector3(0, -0.04, 0.55)
	top.add_child(front_rim)
	
	# 2. HEAVY CAST-IRON VISE on right side
	var vise_root = Node3D.new()
	vise_root.name = "BenchVise"
	vise_root.position = Vector3(0.90, 0.06, 0.38)
	top.add_child(vise_root)
	
	# Vise base mount
	var v_base = MeshInstance3D.new()
	var vb_box = BoxMesh.new()
	vb_box.size = Vector3(0.24, 0.06, 0.28)
	v_base.mesh = vb_box
	v_base.material_override = metal_dark
	vise_root.add_child(v_base)
	
	# Vise fixed body
	var v_body = MeshInstance3D.new()
	var vbody_box = BoxMesh.new()
	vbody_box.size = Vector3(0.18, 0.16, 0.22)
	v_body.mesh = vbody_box
	v_body.material_override = metal_dark
	v_body.position = Vector3(0, 0.10, -0.04)
	vise_root.add_child(v_body)
	
	# Vise jaws
	var jaw_l = MeshInstance3D.new()
	var j_box = BoxMesh.new()
	j_box.size = Vector3(0.22, 0.08, 0.05)
	jaw_l.mesh = j_box
	jaw_l.material_override = metal_steel
	jaw_l.position = Vector3(0, 0.15, 0.06)
	vise_root.add_child(jaw_l)
	
	# Vise screw handle
	var v_handle = MeshInstance3D.new()
	var vh_cyl = CylinderMesh.new()
	vh_cyl.top_radius = 0.012
	vh_cyl.bottom_radius = 0.012
	vh_cyl.height = 0.28
	v_handle.mesh = vh_cyl
	v_handle.material_override = metal_steel
	v_handle.rotation.z = PI / 2.0
	v_handle.position = Vector3(0, 0.08, 0.12)
	vise_root.add_child(v_handle)
	
	# 3. BACKBOARD TOOL RACK (Pegboard on the back of workbench)
	var pegboard_root = Node3D.new()
	pegboard_root.name = "ToolPegboard"
	pegboard_root.position = Vector3(0, 0.55, -0.52)
	top.add_child(pegboard_root)
	
	var pb_mesh = MeshInstance3D.new()
	var pb_box = BoxMesh.new()
	pb_box.size = Vector3(2.1, 0.95, 0.04)
	pb_mesh.mesh = pb_box
	var pegboard_mat = StandardMaterial3D.new()
	pegboard_mat.albedo_color = Color(0.85, 0.80, 0.72)
	pegboard_mat.roughness = 0.85
	pb_mesh.material_override = pegboard_mat
	pegboard_root.add_child(pb_mesh)
	
	# Wooden frame around pegboard
	var frame_top = MeshInstance3D.new()
	var ft_box = BoxMesh.new()
	ft_box.size = Vector3(2.14, 0.06, 0.06)
	frame_top.mesh = ft_box
	frame_top.material_override = wood_dark_mat
	frame_top.position = Vector3(0, 0.48, 0)
	pegboard_root.add_child(frame_top)
	
	# Upper shelf on top of pegboard
	var top_shelf = MeshInstance3D.new()
	var ts_box = BoxMesh.new()
	ts_box.size = Vector3(1.8, 0.04, 0.22)
	top_shelf.mesh = ts_box
	top_shelf.material_override = wood_dark_mat
	top_shelf.position = Vector3(0, 0.50, 0.08)
	pegboard_root.add_child(top_shelf)
	
	# Jars on upper shelf
	for j_x in [-0.55, -0.35, -0.15]:
		var jar = MeshInstance3D.new()
		var j_cyl = CylinderMesh.new()
		j_cyl.top_radius = 0.04
		j_cyl.bottom_radius = 0.045
		j_cyl.height = 0.10
		jar.mesh = j_cyl
		var jar_mat = StandardMaterial3D.new()
		jar_mat.albedo_color = Color(0.85, 0.92, 0.95, 0.8)
		jar_mat.roughness = 0.2
		jar.material_override = jar_mat
		jar.position = Vector3(j_x, 0.57, 0.08)
		pegboard_root.add_child(jar)
		
	# Hanging Tools on Pegboard:
	# A. Hand Saw
	var saw_root = Node3D.new()
	saw_root.name = "HangingSaw"
	saw_root.position = Vector3(-0.65, 0.05, 0.04)
	saw_root.rotation.z = deg_to_rad(-15.0)
	
	var saw_blade = MeshInstance3D.new()
	var sb_box = BoxMesh.new()
	sb_box.size = Vector3(0.08, 0.48, 0.01)
	saw_blade.mesh = sb_box
	saw_blade.material_override = metal_steel
	saw_root.add_child(saw_blade)
	
	var saw_handle = MeshInstance3D.new()
	var sh_box = BoxMesh.new()
	sh_box.size = Vector3(0.12, 0.14, 0.03)
	saw_handle.mesh = sh_box
	saw_handle.material_override = wood_dark_mat
	saw_handle.position = Vector3(0, 0.26, 0)
	saw_root.add_child(saw_handle)
	pegboard_root.add_child(saw_root)
	
	# B. Claw Hammer
	var hammer_root = Node3D.new()
	hammer_root.name = "HangingHammer"
	hammer_root.position = Vector3(-0.15, 0.05, 0.04)
	
	var h_shaft = MeshInstance3D.new()
	var hs_box = BoxMesh.new()
	hs_box.size = Vector3(0.03, 0.38, 0.02)
	h_shaft.mesh = hs_box
	h_shaft.material_override = wood_dark_mat
	hammer_root.add_child(h_shaft)
	
	var h_head = MeshInstance3D.new()
	var hh_box = BoxMesh.new()
	hh_box.size = Vector3(0.14, 0.05, 0.04)
	h_head.mesh = hh_box
	h_head.material_override = metal_dark
	h_head.position = Vector3(0, 0.18, 0)
	hammer_root.add_child(h_head)
	pegboard_root.add_child(hammer_root)
	
	# C. Blueprint Blueprint Chart on Board
	var bp_board = MeshInstance3D.new()
	bp_board.name = "SchematicPaper"
	var bp_quad = QuadMesh.new()
	bp_quad.size = Vector2(0.45, 0.35)
	bp_board.mesh = bp_quad
	bp_board.material_override = blueprint_mat
	bp_board.position = Vector3(0.45, 0.10, 0.025)
	pegboard_root.add_child(bp_board)
	
	# D. Hanging Screwdrivers
	for sd_i in range(3):
		var sd = MeshInstance3D.new()
		var sd_box = BoxMesh.new()
		sd_box.size = Vector3(0.025, 0.22, 0.025)
		sd.mesh = sd_box
		var sd_mat = StandardMaterial3D.new()
		sd_mat.albedo_color = Color(0.9, 0.2, 0.1) if (sd_i % 2 == 0) else Color(0.95, 0.8, 0.1)
		sd.material_override = sd_mat
		sd.position = Vector3(0.15 + sd_i * 0.06, 0.05, 0.04)
		pegboard_root.add_child(sd)
		
	# 4. TABLETOP DETAILS:
	# Metal Workplate
	var metal_plate = MeshInstance3D.new()
	metal_plate.name = "MetalWorkplate"
	var mp_box = BoxMesh.new()
	mp_box.size = Vector3(0.85, 0.02, 0.85)
	metal_plate.mesh = mp_box
	metal_plate.material_override = metal_steel
	metal_plate.position = Vector3(-0.55, 0.065, 0.05)
	top.add_child(metal_plate)
	
	# Heavy wrench on metal plate
	var wrench = MeshInstance3D.new()
	var w_box = BoxMesh.new()
	w_box.size = Vector3(0.06, 0.025, 0.36)
	wrench.mesh = w_box
	wrench.material_override = metal_steel
	wrench.position = Vector3(-0.45, 0.08, 0.15)
	wrench.rotation_degrees = Vector3(0, 32.0, 0)
	top.add_child(wrench)
	
	# Small box of nails / screws
	var nail_box = MeshInstance3D.new()
	nail_box.name = "NailBox"
	var nb_mesh = BoxMesh.new()
	nb_mesh.size = Vector3(0.18, 0.08, 0.18)
	nail_box.mesh = nb_mesh
	nail_box.material_override = wood_dark_mat
	nail_box.position = Vector3(-0.78, 0.09, -0.22)
	top.add_child(nail_box)
	
	# Rolled blueprint scroll on tabletop
	var scroll = MeshInstance3D.new()
	scroll.name = "RolledBlueprint"
	var sc_cyl = CylinderMesh.new()
	sc_cyl.top_radius = 0.03
	sc_cyl.bottom_radius = 0.03
	sc_cyl.height = 0.32
	scroll.mesh = sc_cyl
	scroll.material_override = blueprint_mat
	scroll.rotation.z = PI / 2.0
	scroll.position = Vector3(0.15, 0.08, 0.28)
	scroll.rotation_degrees = Vector3(0, -20.0, 90.0)
	top.add_child(scroll)
	
	# Work Lantern / Task Light on workbench
	var lamp_root = Node3D.new()
	lamp_root.name = "WorkLamp"
	lamp_root.position = Vector3(-0.85, 0.06, 0.35)
	
	var lamp_base = MeshInstance3D.new()
	var lb_cyl = CylinderMesh.new()
	lb_cyl.top_radius = 0.06
	lb_cyl.bottom_radius = 0.07
	lb_cyl.height = 0.04
	lamp_base.mesh = lb_cyl
	lamp_base.material_override = metal_dark
	lamp_root.add_child(lamp_base)
	
	var lamp_pole = MeshInstance3D.new()
	var lp_cyl = CylinderMesh.new()
	lp_cyl.top_radius = 0.015
	lp_cyl.bottom_radius = 0.015
	lp_cyl.height = 0.35
	lamp_pole.mesh = lp_cyl
	lamp_pole.material_override = metal_dark
	lamp_pole.position = Vector3(0, 0.18, 0)
	lamp_root.add_child(lamp_pole)
	
	var lamp_shade = MeshInstance3D.new()
	var ls_cyl = CylinderMesh.new()
	ls_cyl.top_radius = 0.03
	ls_cyl.bottom_radius = 0.09
	ls_cyl.height = 0.08
	lamp_shade.mesh = ls_cyl
	var shade_mat = StandardMaterial3D.new()
	shade_mat.albedo_color = Color(0.2, 0.6, 0.3) # Vintage workshop green shade
	shade_mat.roughness = 0.4
	lamp_shade.mesh = ls_cyl
	lamp_shade.material_override = shade_mat
	lamp_shade.position = Vector3(0.08, 0.35, 0)
	lamp_shade.rotation.z = deg_to_rad(-45.0)
	lamp_root.add_child(lamp_shade)
	
	# Warm Omnilight illuminating the table
	var lamp_light = OmniLight3D.new()
	lamp_light.name = "TableLight"
	lamp_light.light_color = Color(1.0, 0.88, 0.65)
	lamp_light.light_energy = 1.6
	lamp_light.omni_range = 3.5
	lamp_light.position = Vector3(0.12, 0.32, 0)
	lamp_root.add_child(lamp_light)
	top.add_child(lamp_root)
	
	# 5. BASE: Red Tool Cabinet with Drawers
	var red_cabinet = MeshInstance3D.new()
	red_cabinet.name = "RedCabinet"
	var cab_box = BoxMesh.new()
	cab_box.size = Vector3(1.85, 0.55, 0.90)
	red_cabinet.mesh = cab_box
	red_cabinet.material_override = red_chest_mat
	red_cabinet.position = Vector3(0, 0.58, 0.02)
	visuals.add_child(red_cabinet)
	
	# Drawer lines & chrome handles
	for y_offset in [0.15, -0.02, -0.18]:
		var handle = MeshInstance3D.new()
		var h_box = BoxMesh.new()
		h_box.size = Vector3(0.48, 0.035, 0.03)
		handle.mesh = h_box
		handle.material_override = metal_steel
		handle.position = Vector3(0, y_offset, 0.465)
		red_cabinet.add_child(handle)
		
	# Front Level Badge: [⚡ LVL 1 WORKBENCH]
	var badge = MeshInstance3D.new()
	badge.name = "LevelBadge"
	var b_box = BoxMesh.new()
	b_box.size = Vector3(0.42, 0.14, 0.03)
	badge.mesh = b_box
	var badge_mat = StandardMaterial3D.new()
	badge_mat.albedo_color = Color(0.96, 0.82, 0.15)
	badge_mat.emission_enabled = true
	badge_mat.emission = Color(0.96, 0.75, 0.10)
	badge_mat.emission_energy_multiplier = 0.9
	badge.material_override = badge_mat
	badge.position = Vector3(0.58, 0.12, 0.47)
	red_cabinet.add_child(badge)
	
	# 6. BOTTOM STORAGE SHELF with Scrap Wood & Iron Bars
	var btm_shelf = MeshInstance3D.new()
	btm_shelf.name = "BottomShelf"
	var bs_box = BoxMesh.new()
	bs_box.size = Vector3(1.9, 0.05, 0.85)
	btm_shelf.mesh = bs_box
	btm_shelf.material_override = wood_dark_mat
	btm_shelf.position = Vector3(0, 0.12, 0)
	visuals.add_child(btm_shelf)
	
	# Spare firewood logs stored on bottom shelf
	for lg_i in range(2):
		var log_m = MeshInstance3D.new()
		var l_cyl = CylinderMesh.new()
		l_cyl.top_radius = 0.08
		l_cyl.bottom_radius = 0.08
		l_cyl.height = 0.65
		log_m.mesh = l_cyl
		var firewood_mat = StandardMaterial3D.new()
		firewood_mat.albedo_texture = bark_tex
		firewood_mat.albedo_color = Color(0.95, 0.85, 0.75)
		log_m.material_override = firewood_mat
		log_m.rotation.z = PI / 2.0
		log_m.position = Vector3(-0.45 + lg_i * 0.20, 0.09, -0.15 + lg_i * 0.12)
		btm_shelf.add_child(log_m)
		
	# Stacked Iron Ingots on bottom shelf
	for ing_i in range(3):
		var ingot = MeshInstance3D.new()
		var ing_box = BoxMesh.new()
		ing_box.size = Vector3(0.24, 0.05, 0.10)
		ingot.mesh = ing_box
		ingot.material_override = metal_dark
		ingot.position = Vector3(0.45, 0.05 + ing_i * 0.05, 0.10)
		btm_shelf.add_child(ingot)
		
	# Heavy Legs (4 sturdy dark wood legs with metal bracket shoes)
	for lx in [-0.98, 0.98]:
		for lz in [-0.48, 0.48]:
			var leg = MeshInstance3D.new()
			var l_box = BoxMesh.new()
			l_box.size = Vector3(0.12, 0.94, 0.12)
			leg.mesh = l_box
			leg.material_override = wood_dark_mat
			leg.position = Vector3(lx, 0.47, lz)
			visuals.add_child(leg)
			
			# Steel bracket shoe at foot of leg
			var shoe = MeshInstance3D.new()
			var shoe_box = BoxMesh.new()
			shoe_box.size = Vector3(0.14, 0.06, 0.14)
			shoe.mesh = shoe_box
			shoe.material_override = metal_steel
			shoe.position = Vector3(0, -0.44, 0)
			leg.add_child(shoe)
			
	# 7. Collision Shape
	var col = CollisionShape3D.new()
	col.name = "CollisionShape3D"
	var c_box = BoxMesh.new()
	var shape = BoxShape3D.new()
	shape.size = Vector3(2.25, 1.95, 1.15)
	col.shape = shape
	col.position = Vector3(0, 0.98, -0.05)
	root.add_child(col)
	
	# Save scene
	set_owner_recursive(root, root)
	var pscene = PackedScene.new()
	var pack_res = pscene.pack(root)
	if pack_res == OK:
		ResourceSaver.save(pscene, "res://scenes/props/workbench.tscn")
		print("Ultra-Detailed Workbench scene saved successfully!")
	else:
		print("Failed to pack workbench scene")
		
	quit()

func set_owner_recursive(node: Node, new_owner: Node):
	if node != new_owner:
		node.owner = new_owner
	for child in node.get_children():
		set_owner_recursive(child, new_owner)
