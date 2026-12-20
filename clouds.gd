extends Node2D

func _ready():
	randomize()

func _process(delta):
	cloud_control($Cloud)
	cloud_control($Cloud2)
	cloud_control($Cloud3)
	cloud_control($Cloud4)
	cloud_control($Cloud5)
	cloud_control($Cloud6)
	cloud_control($Cloud7)
	cloud_control($Cloud8)
func cloud_control(cloud):
	if cloud.position.y < -500:
		cloud.rotation = 0
		cloud.position = Vector2(randf_range(0, 950), 400)
		cloud.linear_velocity = Vector2.ZERO
		cloud.angular_velocity = 0
		cloud.linear_velocity.y = -randf_range(30, 100)
	if cloud.linear_velocity.y <-100:
		cloud.linear_velocity.y = -100
	if cloud.linear_velocity.x <-10:
		cloud.linear_velocity.x = -10
	if cloud.linear_velocity.x >10:
		cloud.linear_velocity.x = 10
