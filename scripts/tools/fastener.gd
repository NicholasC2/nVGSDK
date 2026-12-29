extends Tool
class_name Fastener

@export var profile: nInputProfile = preload("res://controls/profile.tres")
@export var cooldown: float = 0.2

const SCREW_IN_ACTION := &"tool_screw_in"
const SCREW_OUT_ACTION := &"tool_screw_out"

var next_frame_screw: int = 0
var current_cooldown: float = 0.0

func _ready() -> void:
	var screw_in := profile.get_action(SCREW_IN_ACTION)
	var screw_out := profile.get_action(SCREW_OUT_ACTION)
	
	if screw_in:
		screw_in.value_changed.connect(_on_screw_in)
	
	if screw_out:
		screw_out.value_changed.connect(_on_screw_out)

func _exit_tree() -> void:
	var screw_in := profile.get_action(SCREW_IN_ACTION)
	var screw_out := profile.get_action(SCREW_OUT_ACTION)

	if screw_in and screw_in.value_changed.is_connected(_on_screw_in):
		screw_in.value_changed.disconnect(_on_screw_in)

	if screw_out and screw_out.value_changed.is_connected(_on_screw_out):
		screw_out.value_changed.disconnect(_on_screw_out)

func _on_screw_in(value: Vector2) -> void:
	if current_cooldown > 0:
		return
	
	if value.length() <= 0.5:
		return
	
	current_cooldown = cooldown
	next_frame_screw = 1

func _on_screw_out(value: Vector2) -> void:
	if current_cooldown > 0:
		return
	
	if value.length() <= 0.5:
		return
	
	next_frame_screw = -1
	current_cooldown = cooldown

func update(player: PlayerMovement, delta: float) -> void:
	current_cooldown = maxf(current_cooldown - delta, 0.0)

	player.raycast.collision_mask = 3
	player.raycast.force_raycast_update()

	if player.raycast.is_colliding():
		var collider = player.raycast.get_collider()

		if collider is VehiclePartBolt:
			var bolt := collider as VehiclePartBolt

			bolt.highlighted = true
			bolt.screwed_in += next_frame_screw * 0.05
			
			next_frame_screw = 0

	player.raycast.collision_mask = 1 | 2
	player.raycast.force_raycast_update()
