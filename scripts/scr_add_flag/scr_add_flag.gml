function scr_add_flag(flag){
	if(SaveHandler.file.has_flag(flag)) return;
	
	SaveHandler.file.add_flag(flag)
}