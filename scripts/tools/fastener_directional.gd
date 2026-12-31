extends Fastener
class_name FastenerDirectional

enum Direction {
	IN,
	OUT
}

var direction: Direction = Direction.IN

func action() -> void:
	direction = Direction.OUT if direction == Direction.IN else Direction.IN

func screw_in() -> void:
	screw()

func screw_out() -> void:
	screw()

func screw() -> void:
	if current_cooldown > 0:
		return
	
	next_frame_screw += 1 if direction == Direction.IN else -1
	current_cooldown = cooldown
