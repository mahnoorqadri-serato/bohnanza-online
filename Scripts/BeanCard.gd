class_name BeanCard
extends RefCounted

var name: String
var frequency: int
var beanometer: Dictionary[int, int] #coins:num_beans_req

func _init(bean_name: String = "", frequency: int = 0, beanometer: Vector4i = Vector4i.ZERO) -> void:
	name = bean_name
	self.frequency = frequency
	self.beanometer = beanometer
