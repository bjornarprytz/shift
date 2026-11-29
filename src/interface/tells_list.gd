class_name TellsList
extends Control

@onready var tells_list: VBoxContainer = %TellsList

@onready var tell_item_factory: PackedScene = preload("res://interface/tell_item.tscn")

func clear():
	for c in tells_list.get_children():
		c.queue_free()

func add_tell(tell: Tell):
	var item = tell_item_factory.instantiate() as TellItem
	
	item.text = tell.to_string()
	
	tells_list.add_child(item)
	
	
