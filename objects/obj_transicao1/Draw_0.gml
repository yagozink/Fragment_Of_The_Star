


for (var i = 0; i < lins; i++)
{
//Colunas
for (var j = 0; j < cols; j++)

//Celula
//draw_sprite(spr_quad, 9, j * tamanho, i * tamanho);
draw_sprite_ext(spr_transicao1, j, j * tamanho, i * tamanho, 1, 1, 0, c_white, 1);

}