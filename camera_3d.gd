extends Camera3D

var speed = 80 #Edit this

var focus_point = Vector3(0, 0, 0)
var bias = Vector3.ZERO
var cam_distance = 256 #fixed
var current_angle = 5*PI/4
var destination_angle = current_angle
var rotation_direction = 0 #0 = no, 1 = positive, -1 = negative
var rotation_speed = PI #Edit this
var rotation_amount = PI/4 #Edit this

var vertical_rotation = -PI/4
var vertical_rotation_min = -PI/2
var vertical_rotation_max = -0.01
var vertical_rotation_speed = PI/2 #Edit this

var size_min = 2
var size_max = 400
var size_speed = 30 #Edit this


func _process(delta):
	if Input.is_action_pressed("up"):
		focus_point.y += delta * speed
		
	if Input.is_action_pressed("down"):
		focus_point.y -= delta * speed
		
		
	if Input.is_action_pressed("forward"):
		focus_point += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle+PI/2)
	if Input.is_action_pressed("backward"):
		focus_point += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle-PI/2)
	if Input.is_action_pressed("left"):
		focus_point += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle+PI)
	if Input.is_action_pressed("right"):
		focus_point += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle)
		
	if Input.is_action_just_pressed("rotate_left"):
		destination_angle -= rotation_amount
		rotation_direction = -1
	if Input.is_action_just_pressed("rotate_right"):
		destination_angle += rotation_amount
		rotation_direction = 1
	if Input.is_action_pressed("rotate_up"):
		vertical_rotation -= vertical_rotation_speed * delta
		if vertical_rotation < vertical_rotation_min:
			vertical_rotation = vertical_rotation_min
	if Input.is_action_pressed("rotate_down"):
		vertical_rotation += vertical_rotation_speed * delta
		if vertical_rotation > vertical_rotation_max:
			vertical_rotation = vertical_rotation_max
	
		
	if Input.is_action_pressed("zoom_in"):
		size -= size_speed * delta
		if size < size_min:
			size = size_min
	if Input.is_action_pressed("zoom_out"):
		size += size_speed * delta
		if size > size_max:
			size = size_max
		
	if Input.is_action_just_pressed("zero"):
		focus_point = Vector3.ZERO
		bias = Vector3.ZERO
		
	if Input.is_action_pressed("ui_up"):
		bias += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle+PI/2)
	if Input.is_action_pressed("ui_down"):
		bias += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle-PI/2)
	if Input.is_action_pressed("ui_left"):
		bias += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle+PI)
	if Input.is_action_pressed("ui_right"):
		bias += Vector3(delta * speed, 0, 0).rotated(Vector3(0,1,0), destination_angle)
		
	if destination_angle != current_angle :
		if rotation_direction == 0:
			rotation_direction = 1
		if (rotation_direction > 0) && (current_angle + rotation_speed * delta * rotation_direction - destination_angle > 0):
			current_angle = destination_angle
			rotation_direction = 0
		elif (rotation_direction < 0) && (current_angle + rotation_speed * delta * rotation_direction - destination_angle < 0):
			current_angle = destination_angle
			rotation_direction = 0
		else:
			current_angle += rotation_speed * delta * rotation_direction
		
	rotation.y = current_angle
	rotation.x = vertical_rotation
	position = bias + focus_point + cam_distance * Vector3(sin(current_angle)*cos(vertical_rotation), -sin(vertical_rotation), -cos(current_angle+PI)*cos(vertical_rotation))
	
