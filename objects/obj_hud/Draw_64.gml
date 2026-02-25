if global.vida =2
{
draw_sprite_ext(spr_vida, 2, 119, 99, 2, 2, 0, c_white, 1);
}

if global.vida =1
{
draw_sprite_ext(spr_vida, 1, 119, 99, 2, 2, 0, c_white, 1);
}

if global.vida =0 
{
draw_sprite_ext(spr_vida, 0, 119, 99, 2, 2, 0, c_white, 1);
}


draw_set_font(Font1);
draw_set_color(c_black);
draw_text(200, 110, string(global.vida) + "x")