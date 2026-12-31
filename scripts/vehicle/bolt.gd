@tool
extends Area3D
class_name VehiclePartBolt

const BOLT_MODEL_LENGTH: float = 0.03
const BOLT_MODEL: Mesh = preload("res://addons/nVGSDK/assets/bolt/bolt.tres")

const BOLT_XRAY_SHADER: Shader = preload("res://addons/nVGSDK/assets/bolt/bolt_xray.gdshader")
const BOLT_DEFAULT_SHADER: Shader = preload("res://addons/nVGSDK/assets/bolt/bolt.gdshader")

const SCREW_IN_AMOUNT: float = 0.1

var default_material: ShaderMaterial
var xray_material: ShaderMaterial

var mesh: MeshInstance3D
var collider: CollisionShape3D

@export var bolt_size: float = 10.0
@export_range(0.0, 1.0) var rustyness: float = 0.5
@export_range(0.0, 1.0) var screwed_in: float = 0.0:
	set(value):
		screwed_in = clampf(value, 0.0, 1.0)

var highlighted: bool = false

func _ready() -> void:
	default_material = ShaderMaterial.new()
	default_material.shader = BOLT_DEFAULT_SHADER
	default_material.set_shader_parameter("rust_albedo", preload("res://addons/nVGSDK/assets/bolt/rusted_albedo.png"))
	default_material.set_shader_parameter("clean_normal", preload("res://addons/nVGSDK/assets/bolt/clean_normal.png"))
	default_material.set_shader_parameter("rust_normal", preload("res://addons/nVGSDK/assets/bolt/rusted_normal.png"))

	xray_material = ShaderMaterial.new()
	xray_material.shader = BOLT_XRAY_SHADER

	_create_mesh()
	_create_collider()


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(mesh):
		_create_mesh()
	
	mesh.scale = Vector3.ONE * (bolt_size / 10.0)

	var bolt_length := BOLT_MODEL_LENGTH * (bolt_size / 10.0)
	mesh.position.y = bolt_length * (1.0 - screwed_in)
	mesh.rotation.y = screwed_in * 24.26

	var aabb := mesh.get_aabb()
	var box := collider.shape as BoxShape3D
	box.size = aabb.size * mesh.scale
	box.size.y *= 2

	var material := xray_material if highlighted else default_material

	mesh.set_surface_override_material(0, material)

	if material:
		material.set_shader_parameter("blend_amount", rustyness)
	
	highlighted = false


func _create_mesh() -> void:
	mesh = MeshInstance3D.new()
	mesh.mesh = BOLT_MODEL
	add_child(mesh)


func _create_collider() -> void:
	collider = CollisionShape3D.new()
	collider.shape = BoxShape3D.new()
	add_child(collider)


func on_ray_hit(properties: Dictionary) -> void:
	var player: PlayerMovement = properties.player
	
	if not properties.has("hit_bolt") and player.equiped_tool is Fastener:
		properties.hit_bolt = true
		
		highlighted = true
		
		screwed_in += player.equiped_tool.next_frame_screw * SCREW_IN_AMOUNT
		player.equiped_tool.next_frame_screw = 0
