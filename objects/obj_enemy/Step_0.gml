// Você pode escrever seu código neste editor


if(place_meeting(x,y,obj_revert_enemy)){
	dir = -dir;
}

if(place_meeting(x,y,obj_hitbox_atk) and damege_timer > 0){
	life--;
	damege_timer--;
}

if(damege_timer < 0){
	damege_timer++;
}

if(life <= 0){
	instance_destroy();
}

clamp(damege_timer,-5,5);

image_xscale = dir;

x += dir;


