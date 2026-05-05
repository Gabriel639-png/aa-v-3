extends CharacterBody3D

const SPEED = 3
@export var decal_scene: PackedScene


func _unhandled_input(event):
	if event is InputEventMouseMotion:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		rotate_y(-event.relative.x * 0.01)
		$camera.rotation.x += -event.relative.y * 0.01
		$camera.rotation.x = clamp($camera.rotation.x, deg_to_rad(-30), deg_to_rad(60))
	
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			var result = atirar_rayo_da_camera_fps(get_viewport().get_mouse_position())
			
			if result != null:
				var collider = result.collider
				
				if collider and collider.is_in_group("inimigo"):
					collider.queue_free()
				else:
					var decal = decal_scene.instantiate()
					get_tree().current_scene.add_child(decal)
					
					decal.global_transform.origin = result.position
					decal.look_at(result.position + result.normal, Vector3.UP)

func atirar_rayo_da_camera_fps(mouse_pos: Vector2):
	var camera = get_viewport().get_camera_3d()
	var origin = camera.project_ray_origin(mouse_pos)
	var end = origin + camera.project_ray_normal(mouse_pos) * 1000
	var space_state = get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	var result = space_state.intersect_ray(query)
	
	if result.is_empty():
		return null
	else:
		return result
