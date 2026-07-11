// Você pode escrever seu código neste editor



var _room = instance_position(global.cam_alvo.x, global.cam_alvo.y, obj_room);

// detectar em qual room o player está
if (_room)
{
var room_w = _room.sprite_width * _room.image_xscale;
var room_h = _room.sprite_height * _room.image_yscale;

global.cam_x_min_t = _room.x;
global.cam_x_max_t = _room.x + room_w - global.cam_w;

global.cam_y_min_t = _room.y;
global.cam_y_max_t = _room.y + room_h - global.cam_h;

}

// suavizar os limites da câmera (transição entre rooms)
var t = 0.1;

global.cam_x_min = lerp(global.cam_x_min, global.cam_x_min_t, t);
global.cam_x_max = lerp(global.cam_x_max, global.cam_x_max_t, t);

global.cam_y_min = lerp(global.cam_y_min, global.cam_y_min_t, t);
global.cam_y_max = lerp(global.cam_y_max, global.cam_y_max_t, t);

// posição alvo da câmera (centro do player)
var target_x = global.cam_alvo.x - global.cam_w / 2;
var target_y = global.cam_alvo.y - global.cam_h / 2;

// suavizar movimento da câmera
global.cam_x = lerp(global.cam_x, target_x, 0.1);
global.cam_y = lerp(global.cam_y, target_y, 0.1);

// limitar a câmera dentro da room atual
global.cam_x = clamp(global.cam_x, global.cam_x_min, global.cam_x_max);
global.cam_y = clamp(global.cam_y, global.cam_y_min, global.cam_y_max);

// aplicar posição na câmera
camera_set_view_pos(view_camera[0], global.cam_x, global.cam_y);




