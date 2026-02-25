tamanho = sprite_get_width(spr_transicao1);

cools = ceil(room_width / tamanho);

lins  = ceil(room_height / tamanho);

//Variáveis para a animação da sprite
//Imagem inicial
img = 0;

//Velocidade da animação
img_vel = sprite_get_speed(spr_transicao1) / game_get_speed(gamespeed_fps);