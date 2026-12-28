extends RigidBody3D
class_name VehiclePart

@export var attaches_to: Array[StringName] = []

func get_attachment_points() -> Array[VehicleAttachmentPoint]:
	var points: Array[VehicleAttachmentPoint] = []

	for child in get_children():
		if child is VehicleAttachmentPoint:
			points.append(child)

	return points

func get_bolts() -> Array[VehiclePartBolt]:
	var bolts: Array[VehiclePartBolt] = []

	for child in get_children():
		if child is VehiclePartBolt:
			bolts.append(child)

	return bolts
