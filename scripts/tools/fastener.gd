extends PickupTool
class_name Fastener

@export var cooldown: float = 0.2

var next_frame_screw: float = 0
var current_cooldown: float = 0.0

func screw_in() -> void:
	if current_cooldown > 0:
		return
	
	next_frame_screw += 1
	current_cooldown = cooldown

func screw_out() -> void:
	if current_cooldown > 0:
		return
	
	next_frame_screw -= 1
	current_cooldown = cooldown

func update(player: PlayerMovement, delta: float) -> void:
	current_cooldown = maxf(current_cooldown - delta, 0.0)
