extends Node3D
class_name NorvenArmSwingLocomotion
## First-pass arm-swing locomotion prototype.
## Attach this node beneath the XROrigin3D after assigning both controllers.
## Test and tune on a real headset before enabling it in multiplayer.

@export var left_hand_path: NodePath = NodePath("../LeftHand")
@export var right_hand_path: NodePath = NodePath("../RightHand")
@export var origin_path: NodePath = NodePath("..")
@export_range(0.0, 8.0, 0.1) var movement_scale: float = 2.0
@export_range(0.0, 2.0, 0.01) var smoothing: float = 0.18
@export var hand_height_threshold: float = 0.55
@export var maximum_speed: float = 4.5

var left_hand: XRController3D
var right_hand: XRController3D
var player_origin: XROrigin3D
var previous_left := Vector3.ZERO
var previous_right := Vector3.ZERO
var smoothed_velocity := Vector3.ZERO
var have_previous_samples := false


func _ready() -> void:
	left_hand = get_node_or_null(left_hand_path) as XRController3D
	right_hand = get_node_or_null(right_hand_path) as XRController3D
	player_origin = get_node_or_null(origin_path) as XROrigin3D

	if left_hand == null or right_hand == null or player_origin == null:
		push_error("NorvenArmSwingLocomotion: assign the origin and both XRController3D paths.")
		set_physics_process(false)


func _physics_process(delta: float) -> void:
	if not left_hand.get_is_active() or not right_hand.get_is_active():
		have_previous_samples = false
		smoothed_velocity = Vector3.ZERO
		return

	# Use controller positions local to the XR origin. Moving the origin then
	# won't be counted as extra controller movement on the next physics frame.
	var left_position := left_hand.position
	var right_position := right_hand.position

	if not have_previous_samples:
		previous_left = left_position
		previous_right = right_position
		have_previous_samples = true
		return

	var left_delta := left_position - previous_left
	var right_delta := right_position - previous_right
	previous_left = left_position
	previous_right = right_position

	var push := Vector3.ZERO
	if left_position.y < hand_height_threshold:
		push += Vector3(left_delta.x, 0.0, left_delta.z)
	if right_position.y < hand_height_threshold:
		push += Vector3(right_delta.x, 0.0, right_delta.z)

	var desired_velocity := Vector3.ZERO
	if delta > 0.0:
		desired_velocity = -push / delta * movement_scale
		desired_velocity = desired_velocity.limit_length(maximum_speed)

	smoothed_velocity = smoothed_velocity.lerp(desired_velocity, clampf(smoothing * 60.0 * delta, 0.0, 1.0))
	player_origin.global_position += smoothed_velocity * delta
