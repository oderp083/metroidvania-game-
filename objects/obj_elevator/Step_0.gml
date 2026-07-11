// Você pode escrever seu código neste editor
if(place_meeting(x,y-1,obj_player)){
	if(place_meeting(x,y+1,obj_wall) or (place_meeting(x,y-1,obj_wall))){
		global.dir = -global.dir;
		if((global.dir == 0)){
			global.dir = -1;
		}
	}
	
	with(obj_player){
		if(place_meeting(x,y-1,obj_wall)){
			global.dir = 1;
		}
	}
}else{
	if(place_meeting(x,y+1,obj_wall)){
		global.dir = 0;
	}else{
		global.dir = 1;
	}
}
if(place_meeting(x,y+1,obj_player)){
	global.dir = -1;
}

if(global.dir == -1) y--;
if(global.dir == 1) y++;
