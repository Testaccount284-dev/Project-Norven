extends Node3D
class_name NorvenArmSwingLocomotion
## Core arm-swing locomotion for Project Norven.
## Controller positions are sampled in XROrigin3D-local space so moving the
## player origin does not feed back into the next controller sample.

@export var left_hand_path: NodePath = NodePath("../LeftHand")
@export var right_hand_path: NodePath = NodePath("../RightHand")
@export var origin_path: NodePath = NodePath("..")

@export_group("Movement")
@export_range(0.0, 8.0, 0.1) var movement_scale: float = 3.2
@export_range(0.1, 8.0, 0.1) var maximum_speed: float = 3.0
@export_range(0.0, 1.0, 0.01) var smoothing: float = 0.22
@export_range(0.1, 1.5, 0.01) var hand_height_threshold: float = 0.48
@export_range(0.0, 0.1, 0.005) var hand_deadzone: float = 0.018

var left_hand: XRController3D
var right_hand: XRController3D
var player_origin: XROrigin3D

var previous_left := Vector3.ZERO
var previous_right := Vector3.ZERO
var have_left_sample := false
var have_right_sample := false
var smoothed_velocity := Vector3.ZERO


func _ready() -> void:
	left_hand = get_node_or_null(left_hand_path) as XRController3D
	right_hand = get_node_or_null(right_hand_path) as XRController3D
	player_origin = get_node_or_null(origin_path) as XROrigin3D

	if left_hand == null or right_hand == null or player_origin == null:
		push_error("NorvenArmSwingLocomotion: assign the origin and both XRController3D paths.")
		set_physics_process(false)


func _physics_process(delta: float) -> void:
	if delta <= 0.0:
		return

	var push_back := 0.0
	var any_hand_active := false

	# Each hand is handled independently. One missing controller won't disable
	# movement from the other controller.
	if left_hand.get_is_active():
		any_hand_active = true
		push_back += _sample_hand(left_hand.position, true)
	else:
		have_left_sample = false

	if right_hand.get_is_active():
		any_hand_active = true
		push_back += _sample_hand(right_hand.position, false)
	else:
		have_right_sample = false

	if not any_hand_active:
		smoothed_velocity = smoothed_velocity.lerp(Vector3.ZERO, 0.25)
		return

	# A backward stroke (positive local Z) pushes the player forward.
	# Moving the hands forward again is a reset and never pulls the player back.
	var local_velocity := Vector3(0.0, 0.0, -push_back * movement_scale / delta)
	local_velocity = local_velocity.limit_length(maximum_speed)

	var world_velocity := player_origin.global_transform.basis * local_velocity
	world_velocity.y = 0.0
	smoothed_velocity = smoothed_velocity.lerp(
		world_velocity,
		clampf(smoothing * 60.0 * delta, 0.0, 1.0)
	)
	player_origin.global_position += smoothed_velocity * delta


func _sample_hand(hand_position: Vector3, is_left: bool) -> float:
	var has_sample := have_left_sample if is_left else have_right_sample
	var previous := previous_left if is_left else previous_right

	if not has_sample:
		_store_hand_sample(hand_position, is_left)
		return 0.0

	var delta := hand_position - previous
	_store_hand_sample(hand_position, is_left)

	# Only hands near the floor can generate a push.
	if hand_position.y > hand_height_threshold:
		return 0.0

	# Ignore tiny tracking jitter and count only backward hand travel.
	if delta.z <= hand_deadzone:
		return 0.0

	return delta.z


func _store_hand_sample(hand_position: Vector3, is_left: bool) -> void:
	if is_left:
		previous_left = hand_position
		have_left_sample = true
	else:
		previous_right = hand_position
		have_right_sample = true
