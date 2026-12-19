extends XROrigin3D
class_name NorvenPlayerRig
## Holds the tracked headset and controller nodes. Locomotion is intentionally
## not enabled until tracking has been validated on a real headset.

@export_node_path("XRCamera3D") var head_path: NodePath = NodePath("HeadCamera")
@export_node_path("XRController3D") var left_hand_path: NodePath = NodePath("LeftHand")
@export_node_path("XRController3D") var right_hand_path: NodePath = NodePath("RightHand")

var head: XRCamera3D
var left_hand: XRController3D
var right_hand: XRController3D


func _ready() -> void:
	head = get_node_or_null(head_path) as XRCamera3D
	left_hand = get_node_or_null(left_hand_path) as XRController3D
	right_hand = get_node_or_null(right_hand_path) as XRController3D

	if head == null or left_hand == null or right_hand == null:
		push_error("NorvenPlayerRig: one or more tracking nodes are missing.")
	else:
		print("NorvenPlayerRig: head and hand nodes are connected.")


func tracking_nodes_are_configured() -> bool:
	return head != null and left_hand != null and right_hand != null


func head_tracking_is_active() -> bool:
	return tracking_nodes_are_configured() and head.current
