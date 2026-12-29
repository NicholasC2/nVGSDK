extends Fastener
class_name FastenerDirectional

enum Direction {
	IN,
	OUT
}

var direction: Direction = Direction.IN

func action(value: Vector2) -> void:
	if value.length() <= 0.5:
		return

	direction = Direction.OUT if direction == Direction.IN else Direction.IN


func screw_in(value: Vector2) -> void:
	screw(value)


func screw_out(value: Vector2) -> void:
	screw(value)


func screw(value: Vector2) -> void:
	if current_cooldown > 0:
		return

	if value.length() <= 0.5:
		return

	current_cooldown = cooldown
	next_frame_screw = 1 if direction == Direction.IN else -1
