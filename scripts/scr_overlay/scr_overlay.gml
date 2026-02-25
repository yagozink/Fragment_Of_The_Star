var o = instance_find(obj_overlay, 0);

if (o != noone)
{
    o.ativo = 1;
    o.timer = argument1;                  // duração em frames
    o.spr = argument0;                    // sprite escolhido
    o.frame = 0;
    o.frames_total = sprite_get_number(argument0);
}