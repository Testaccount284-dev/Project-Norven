extends Node3D
## Starts the OpenXR interface when the project is run on a compatible headset.

var xr_interface: XRInterface


func _ready() -> void:
	xr_interface = XRServer.find_interface("OpenXR")

	if xr_interface == null:
		push_warning("OpenXR interface not found. Run this project with an OpenXR-enabled Godot build.")
		return

	if not xr_interface.is_initialized():
		if not xr_interface.initialize():
			push_error("OpenXR failed to initialize. Check the headset runtime and Android export settings.")
			return

	get_viewport().use_xr = true
	print("Project Norven: OpenXR initialized.")
