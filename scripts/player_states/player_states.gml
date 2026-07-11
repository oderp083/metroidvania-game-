function player_states_free(){
    var right = keyboard_check(ord("D"));
    var left = keyboard_check(ord("A"));
	
    var jump = keyboard_check(vk_space);
    var jump_pressed = keyboard_check_pressed(vk_space);
	
	var atk = keyboard_check_pressed(ord("E"));
	var dash_atk = keyboard_check_pressed(ord("Q"));
	
    var ground = place_meeting(x, y + 1, obj_wall) or place_meeting(x,y+1,obj_elevator);
	
    if (ground)
    {
        coyote_time = coyote_time_max;
    }else{
        coyote_time--;
    }
	
    if (jump_pressed && coyote_time > 0)
    {
        vspd = -jump_speed;
        coyote_time = 0;
    }
	
    if (!jump && vspd < 0){
        vspd = max(vspd, -jump_speed / 2);
    }

    var move = (right - left != 0);

    if (move)
    {
        dir = point_direction(0, 0, right - left, 0);
        spd = approach(spd, spd_max, acc);
    }
    else
    {
        spd = approach(spd, 0, dcc);
    }
	if(!place_meeting(x,y+1,obj_elevator)){
		vspd += GRV;
	}else{
		vspd = 0;
		
		if(global.dir == -1) y--;
		if(global.dir == 1) y++;
		
		if (hspd != 0){
			sprite_index = spr_player_walk;
		}else{
			sprite_index = spr_player_idle;
	    }
	}
	
	

    if (hspd != 0)
    {
        image_xscale = sign(hspd);
    }

    if (!place_meeting(x, y + vspd, obj_wall))
    {
        if (vspd < 0)
        {
            sprite_index = spr_player_jump;
        }
        else if (vspd > 0.8)
        {
            sprite_index = spr_player_fall;
        }
    }
    else
    {
        if (hspd != 0)
        {
            sprite_index = spr_player_walk;
        }
        else
        {
            sprite_index = spr_player_idle;
        }
    }
	
	
	if(atk and item == true){
		state = player_states_atk;
		atk_timer = atk_timer_max;
	}
	
	if(dash_atk){
		state = player_states_dash_atk;
		dash_atk_timer = dash_atk_timer_max;
	}
	
	if(place_meeting(x,y,obj_item)){
		item = true;
	}
	if(place_meeting(x,y,obj_enemy) and life_timer > 0){
		life--;
	}

    vspd = clamp(vspd, -jump_speed, 10);

    hspd = lengthdir_x(spd, dir);
}


function player_states_atk(){
	atk_timer--;
	
	vspd += GRV;
	hspd = 0;
	
	instance_create_layer(x+10*image_xscale,y,layer,obj_hitbox_atk);
	sprite_index = spr_player_atk;
	
	
	if(atk_timer <= 0){
		state = player_states_free;
	}
	
	if(global.dir == -1) y--;
	if(global.dir == 1) y++;
}


function player_states_dash_atk(){
	dash_atk_timer--;
	
	vspd = 0;
	hspd = 8 * image_xscale;
	
	instance_create_layer(x+10*image_xscale,y,layer,obj_hitbox_atk);
	sprite_index = spr_player_atk;
	
	if(dash_atk_timer <= 0){
		state = player_states_free;
	}
	
	if(global.dir == -1) y--;
	if(global.dir == 1) y++;
}
