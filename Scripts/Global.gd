extends Node

var level_clear : int  = 0 # ye variable check karega currebt level clear huwa ki nhi 
var cleard : int = 0 # ye variabl current/ level clear hone par update hoga 
var look_senstivity : float = 0.3
var level_changer : int = 0



var save_file_path = "user://shooter.save"

func save_data():
	var file = FileAccess.open(save_file_path,FileAccess.WRITE)
	if look_senstivity <= 0:
		look_senstivity = 0
	if look_senstivity >= 1:
		look_senstivity = 1
	file.store_var(look_senstivity)
	file.store_var(cleard)
	#file.store_var(0)
	print("file saving")
	print("save_file_path" , ProjectSettings.globalize_path(save_file_path))
	file.close()
		
func load_data():
	if FileAccess.file_exists(save_file_path):
		var file = FileAccess.open(save_file_path,FileAccess.READ)
		look_senstivity = file.get_var()
		cleard = file.get_var()
		print("file was loading")
		file.close()
	else:
		print("file was not found ")
			
func check_and_save_data():
	if level_clear > cleard:
		cleard = level_clear
		save_data()
		print("file checking and saving")
		

	

