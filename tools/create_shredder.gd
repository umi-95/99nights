@tool
extends SceneTree

func _init():
	print("--- Creating Industrial Wood & Scrap Shredder ---")
	
	var root = StaticBody3D.new()
	root.name = "Shredder"
	root.add_to_group("shredder")
	
	# Materials
	var green_metal = StandardMaterial3D.new()
	green_metal.resource_name = "IndustrialGreen"
	green_metal.albedo_color = Color(0.22, 0.38, 0.28) # Heavy machine green
	green_metal.metallic = 0.65
	green_metal.roughness = 0.50
	
	var dark_steel = StandardMaterial3D.new()
	dark_steel.resource_name = "CastIronDark"
	dark_steel.albedo_color = Color(0.18, 0.20, 0.22)
	dark_steel.metallic = 0.85
	dark_steel.roughness = 0.40
	
	var hazard_yellow = StandardMaterial3D.new()
	hazard_yellow.resource_name = "HazardYellow"
	hazard_yellow.albedo_color = Color(0.96, 0.82, 0.12)
	hazard_yellow.roughness = 0.50
	
	var hazard_black = StandardMaterial3D.new()
	hazard_black.resource_name = "HazardBlack"
	hazard_black.albedo_color = Color(0.08, 0.08, 0.09)
	hazard_black.roughness = 0.60
	
	var chrome_mat = StandardMaterial3D.new()
	chrome_mat.resource_name = "ChromeSteel"
	chrome_mat.albedo_color = Color(0.88, 0.90, 0.92)
	chrome_mat.metallic = 0.95
	chrome_mat.roughness = 0.20
	
	var red_button_mat = StandardMaterial3D.new()
	red_button_mat.resource_name = "StopButtonRed"
	red_button_mat.albedo_color = Color(0.92, 0.15, 0.12)
	red_button_mat.emission_enabled = true
	red_button_mat.emission = Color(0.6, 0.05, 0.05)
	
	var green_button_mat = StandardMaterial3D.new()
	green_button_mat.resource_name = "StartButtonGreen"
	green_button_mat.albedo_color = Color(0.12, 0.90, 0.24)
	green_button_mat.emission_enabled = true
	green_button_mat.emission = Color(0.05, 0.5, 0.1)
	
	var visuals = Node3D.new()
	visuals.name = "Visuals"
	root.add_child(visuals)
	
	# 1. MAIN HOUSING / BODY (Heavy industrial cabinet)
	var body = MeshInstance3D.new()
	body.name = "MainBody"
	var b_box = BoxMesh.new()
	b_box.size = Vector3(1.10, 0.95, 1.15)
	body.mesh = b_box
	body.material_override = green_metal
	body.position = Vector3(0, 0.475, 0)
	visuals.add_child(body)
	
	# Steel base plate with bolts
	var base_plate = MeshInstance3D.new()
	base_plate.name = "BasePlate"
	var bp_box = BoxMesh.new()
	bp_box.size = Vector3(1.22, 0.06, 1.25)
	base_plate.mesh = bp_box
	base_plate.material_override = dark_steel
	base_plate.position = Vector3(0, 0.03, 0)
	visuals.add_child(base_plate)
	
	# 2. TOP HOPPER / FEEDING FUNNEL (Angled chute for inserting wood & scrap)
	var hopper_root = Node3D.new()
	hopper_root.name = "FeedingHopper"
	hopper_root.position = Vector3(0, 0.95, 0)
	visuals.add_child(hopper_root)
	
	# 4 Angled Hopper Funnel Walls
	# Front Wall
	var wall_f = MeshInstance3D.new()
	var wf_box = BoxMesh.new()
	wf_box.size = Vector3(0.96, 0.60, 0.04)
	wall_f.mesh = wf_box
	wall_f.material_override = green_metal
	wall_f.position = Vector3(0, 0.30, 0.38)
	wall_f.rotation.x = deg_to_rad(-24.0)
	hopper_root.add_child(wall_f)
	
	# Back Wall
	var wall_b = MeshInstance3D.new()
	wall_b.mesh = wf_box
	wall_b.material_override = green_metal
	wall_b.position = Vector3(0, 0.30, -0.38)
	wall_b.rotation.x = deg_to_rad(24.0)
	hopper_root.add_child(wall_b)
	
	# Left Wall
	var wall_l = MeshInstance3D.new()
	var wl_box = BoxMesh.new()
	wl_box.size = Vector3(0.04, 0.60, 0.96)
	wall_l.mesh = wl_box
	wall_l.material_override = green_metal
	wall_l.position = Vector3(-0.38, 0.30, 0)
	wall_l.rotation.z = deg_to_rad(24.0)
	hopper_root.add_child(wall_l)
	
	# Right Wall
	var wall_r = MeshInstance3D.new()
	wall_r.mesh = wl_box
	wall_r.material_override = green_metal
	wall_r.position = Vector3(0.38, 0.30, 0)
	wall_r.rotation.z = deg_to_rad(-24.0)
	hopper_root.add_child(wall_r)
	
	# Hazard Yellow/Black Striped Top Rim around Hopper
	var rim_f = MeshInstance3D.new()
	var rf_box = BoxMesh.new()
	rf_box.size = Vector3(1.08, 0.06, 0.06)
	rim_f.mesh = rf_box
	rim_f.material_override = hazard_yellow
	rim_f.position = Vector3(0, 0.58, 0.49)
	hopper_root.add_child(rim_f)
	
	var rim_b = MeshInstance3D.new()
	rim_b.mesh = rf_box
	rim_b.material_override = hazard_yellow
	rim_b.position = Vector3(0, 0.58, -0.49)
	hopper_root.add_child(rim_b)
	
	var rim_l = MeshInstance3D.new()
	var rl_box = BoxMesh.new()
	rl_box.size = Vector3(0.06, 0.06, 1.04)
	rim_l.mesh = rl_box
	rim_l.material_override = hazard_black
	rim_l.position = Vector3(-0.49, 0.58, 0)
	hopper_root.add_child(rim_l)
	
	var rim_r = MeshInstance3D.new()
	rim_r.mesh = rl_box
	rim_r.material_override = hazard_black
	rim_r.position = Vector3(0.49, 0.58, 0)
	hopper_root.add_child(rim_r)
	
	# 3. INTERNAL SHREDDING ROTORS & TEETH (Inside hopper throat)
	var rotor_root = Node3D.new()
	rotor_root.name = "ShredderRotors"
	rotor_root.position = Vector3(0, 0.88, 0)
	visuals.add_child(rotor_root)
	
	for rx in [-0.18, 0.18]:
		var rotor = MeshInstance3D.new()
		var r_cyl = CylinderMesh.new()
		r_cyl.top_radius = 0.10
		r_cyl.bottom_radius = 0.10
		r_cyl.height = 0.65
		r_cyl.radial_segments = 16
		rotor.mesh = r_cyl
		rotor.material_override = dark_steel
		rotor.rotation.x = PI / 2.0
		rotor.position = Vector3(rx, 0, 0)
		rotor_root.add_child(rotor)
		
		# Shredder teeth blades on cylinder
		for t_i in range(5):
			var tooth = MeshInstance3D.new()
			var t_box = BoxMesh.new()
			t_box.size = Vector3(0.04, 0.08, 0.08)
			tooth.mesh = t_box
			tooth.material_override = chrome_mat
			tooth.position = Vector3(0, -0.26 + t_i * 0.13, 0.08)
			rotor.add_child(tooth)
			
	# 4. SIDE ENGINE / DRIVE MOTOR (Industrial electric motor & belt housing)
	var motor_root = Node3D.new()
	motor_root.name = "DriveMotor"
	motor_root.position = Vector3(0.62, 0.52, 0)
	visuals.add_child(motor_root)
	
	var motor_body = MeshInstance3D.new()
	var mb_cyl = CylinderMesh.new()
	mb_cyl.top_radius = 0.18
	mb_cyl.bottom_radius = 0.18
	mb_cyl.height = 0.36
	motor_body.mesh = mb_cyl
	motor_body.material_override = dark_steel
	motor_body.rotation.z = PI / 2.0
	motor_root.add_child(motor_body)
	
	# Belt guard casing
	var belt_guard = MeshInstance3D.new()
	var bg_box = BoxMesh.new()
	bg_box.size = Vector3(0.12, 0.42, 0.28)
	belt_guard.mesh = bg_box
	belt_guard.material_override = green_metal
	belt_guard.position = Vector3(0.16, 0.06, 0)
	motor_root.add_child(belt_guard)
	
	# Exhaust pipe
	var exhaust = MeshInstance3D.new()
	var ex_cyl = CylinderMesh.new()
	ex_cyl.top_radius = 0.04
	ex_cyl.bottom_radius = 0.04
	ex_cyl.height = 0.55
	exhaust.mesh = ex_cyl
	exhaust.material_override = dark_steel
	exhaust.position = Vector3(0.06, 0.45, -0.12)
	motor_root.add_child(exhaust)
	
	var ex_cap = MeshInstance3D.new()
	var cap_box = BoxMesh.new()
	cap_box.size = Vector3(0.10, 0.03, 0.10)
	ex_cap.mesh = cap_box
	ex_cap.material_override = dark_steel
	ex_cap.position = Vector3(0, 0.28, 0)
	exhaust.add_child(ex_cap)
	
	# 5. FRONT DISCHARGE CHUTE (Mulch / scrap output)
	var chute = MeshInstance3D.new()
	chute.name = "DischargeChute"
	var ch_box = BoxMesh.new()
	ch_box.size = Vector3(0.65, 0.22, 0.42)
	chute.mesh = ch_box
	chute.material_override = dark_steel
	chute.position = Vector3(0, 0.22, 0.65)
	chute.rotation.x = deg_to_rad(-25.0)
	visuals.add_child(chute)
	
	# Output Collection Tray with shredded wood chips
	var tray = MeshInstance3D.new()
	tray.name = "CollectionTray"
	var tr_box = BoxMesh.new()
	tr_box.size = Vector3(0.72, 0.12, 0.48)
	tray.mesh = tr_box
	tray.material_override = green_metal
	tray.position = Vector3(0, 0.06, 0.85)
	visuals.add_child(tray)
	
	var mulch = MeshInstance3D.new()
	var mu_box = BoxMesh.new()
	mu_box.size = Vector3(0.66, 0.08, 0.42)
	mulch.mesh = mu_box
	var mulch_mat = StandardMaterial3D.new()
	mulch_mat.albedo_color = Color(0.75, 0.52, 0.30)
	mulch_mat.roughness = 0.95
	mulch.material_override = mulch_mat
	mulch.position = Vector3(0, 0.03, 0)
	tray.add_child(mulch)
	
	# 6. OPERATOR CONTROL PANEL
	var panel_root = Node3D.new()
	panel_root.name = "ControlPanel"
	panel_root.position = Vector3(-0.56, 0.58, 0.15)
	visuals.add_child(panel_root)
	
	var panel_box = MeshInstance3D.new()
	var pbox_mesh = BoxMesh.new()
	pbox_mesh.size = Vector3(0.06, 0.38, 0.32)
	panel_box.mesh = pbox_mesh
	panel_box.material_override = dark_steel
	panel_root.add_child(panel_box)
	
	# Emergency STOP Mushroom Button (Red)
	var stop_btn = MeshInstance3D.new()
	var s_cyl = CylinderMesh.new()
	s_cyl.top_radius = 0.035
	s_cyl.bottom_radius = 0.04
	s_cyl.height = 0.04
	stop_btn.mesh = s_cyl
	stop_btn.material_override = red_button_mat
	stop_btn.rotation.z = PI / 2.0
	stop_btn.position = Vector3(-0.04, 0.08, -0.06)
	panel_root.add_child(stop_btn)
	
	# START Button (Green)
	var start_btn = MeshInstance3D.new()
	var st_cyl = CylinderMesh.new()
	st_cyl.top_radius = 0.03
	st_cyl.bottom_radius = 0.03
	st_cyl.height = 0.03
	start_btn.mesh = st_cyl
	start_btn.material_override = green_button_mat
	start_btn.rotation.z = PI / 2.0
	start_btn.position = Vector3(-0.04, -0.06, -0.06)
	panel_root.add_child(start_btn)
	
	# Pressure / Load Dial Gauge
	var gauge = MeshInstance3D.new()
	var g_cyl = CylinderMesh.new()
	g_cyl.top_radius = 0.05
	g_cyl.bottom_radius = 0.05
	g_cyl.height = 0.02
	gauge.mesh = g_cyl
	var gauge_mat = StandardMaterial3D.new()
	gauge_mat.albedo_color = Color(0.95, 0.95, 0.92)
	gauge_mat.roughness = 0.3
	gauge.material_override = gauge_mat
	gauge.rotation.z = PI / 2.0
	gauge.position = Vector3(-0.035, 0.02, 0.07)
	panel_root.add_child(gauge)
	
	# Floating machine name banner / badge: [SHREDDER / ИЗМЕЛЬЧИТЕЛЬ]
	var label = Label3D.new()
	label.name = "MachineLabel"
	label.text = "SHREDDER"
	label.font_size = 24
	label.outline_size = 6
	label.outline_modulate = Color(0.05, 0.05, 0.05)
	label.modulate = Color(0.96, 0.85, 0.15)
	label.position = Vector3(0, 1.62, 0)
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	visuals.add_child(label)
	
	# 7. Collision Shape
	var col = CollisionShape3D.new()
	col.name = "CollisionShape3D"
	var col_shape = BoxShape3D.new()
	col_shape.size = Vector3(1.40, 1.65, 1.45)
	col.shape = col_shape
	col.position = Vector3(0, 0.80, 0.12)
	root.add_child(col)
	
	# Save scene
	set_owner_recursive(root, root)
	var pscene = PackedScene.new()
	var pack_res = pscene.pack(root)
	if pack_res == OK:
		ResourceSaver.save(pscene, "res://scenes/props/shredder.tscn")
		print("Industrial Shredder scene saved successfully!")
	else:
		print("Failed to pack shredder scene")
		
	quit()

func set_owner_recursive(node: Node, new_owner: Node):
	if node != new_owner:
		node.owner = new_owner
	for child in node.get_children():
		set_owner_recursive(child, new_owner)
