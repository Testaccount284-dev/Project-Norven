extends XROrigin3D
class_name NorvenPlayerRig
## References the tracked head and hand nodes in the XR player scene.

@export var head: XRCamera3D
@export var left_hand: XRController3D
@export var right_hand: XRController3D


func tracking_is_available() -> bool:
	return (
		head != null
		and left_hand != null
		and right_hand != null
		and head.current
	)
