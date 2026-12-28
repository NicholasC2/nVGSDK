@tool
extends Node3D
class_name VehiclePartBolt

const BOLT_MODEL_LENGTH: float = 0.03
const BOLT_MODEL: Mesh = preload("res://addons/nVGSDK/assets/bolt/bolt.tres")

var mesh: MeshInstance3D

@export var bolt_size: float = 10.0:
	set(value):
		bolt_size = value
		update_bolt()

@export_range(0.0, 1.0) var rustyness: float = 0.5:
	set(value):
		rustyness = clampf(value, 0.0, 1.0)
		update_bolt()

@export_range(0.0, 1.0) var screwed_in: float = 0.0:
	set(value):
		screwed_in = clampf(value, 0.0, 1.0)
		update_bolt()

func _ready() -> void:
	update_bolt()

func update_bolt() -> void:
	if not is_instance_valid(mesh):
		mesh = MeshInstance3D.new()
		mesh.mesh = BOLT_MODEL
		add_child(mesh)

	mesh.scale = Vector3.ONE * (bolt_size / 10.0)

	var bolt_length := BOLT_MODEL_LENGTH * (bolt_size / 10.0)
	mesh.position.y = bolt_length * (1.0 - screwed_in)
	mesh.rotation.y = screwed_in * 24.26

	var material := mesh.get_active_material(0) as ShaderMaterial
	if material:
		material.set_shader_parameter("blend_amount", rustyness)
