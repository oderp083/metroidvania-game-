// Você pode escrever seu código neste editor

global.cam_alvo = obj_player;

global.cam_w = camera_get_view_width(view_camera[0]);
global.cam_h = camera_get_view_height(view_camera[0]);

global.cam_x = global.cam_alvo.x;
global.cam_y = global.cam_alvo.y;

// limites atuais
global.cam_x_min = 0;
global.cam_x_max = 0;
global.cam_y_min = 0;
global.cam_y_max = 0;

// limites alvo
global.cam_x_min_t = 0;
global.cam_x_max_t = 0;
global.cam_y_min_t = 0;
global.cam_y_max_t = 0;

