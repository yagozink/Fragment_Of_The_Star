
{	//movimentação do player
	
if (keyboard_check(vk_right))				// checando se esta apertando a tecla
{
    lado = 1;								// lado 1 direita

    if (!place_meeting(x + velocidade, y, obj_chao))	// checando colisão na parede
    {
        sprite_index = spr_player_correndoD_2;	// troca a sprite para 
        x += velocidade;						// velocidade do x é 4
    }
    else
    {
        sprite_index = spr_player_paradoDF;	//se lado for igual a 1 sprite é 
    }
}

else if (keyboard_check(vk_left))			// chencando se esta apertando a tecla
{
    lado = -1;								// lado -1 é esquerda 

    if (!place_meeting(x - velocidade, y, obj_chao))	// checando colisão na parede
    {
        sprite_index = spr_player_correndoE_2;    // trocando a sprite
        x -= velocidade;						// velocidade do x é -4
    }
    else
    {
        sprite_index = spr_player_paradoEF;	//se lado for igual a -1 sprite é 	
    }
}
else // caso não estiver apetando 
{
    if (lado == 1) sprite_index = spr_player_paradoDF;	//se lado for igual a 1 sprite é 
    else          sprite_index = spr_player_paradoEF;	//se lado for igual a -1 sprite é 	
}

}
	
	
{	//pulo do player
	
velv += gravidade;	// velocidade vertical é igual a gravidade ou seja ele cai

if (place_meeting(x, y + 1, obj_chao))		// verifica se esta colidindo com o chão
{
    if (keyboard_check_pressed(vk_space))	// se sim o espaço pula 
    {
        velv = forca_pulo;					// velocidade veertical é igual a força do pulo 
    }
}


if (!place_meeting(x, y + velv, obj_chao))	// se não tiver colidindo com chão
{
    y += velv;								// y é += velocidade vertical
}
else
{
    // tira o player de dentro do chão/teto (evita travar)
    while (!place_meeting(x, y + sign(velv), obj_chao))
    {
        y += sign(velv);
    }

    velv = 0; // para ao encostar
}

if (!place_meeting(x, y + 1, obj_chao))		// se não tiver colidindo com o chão 
{
    sprite_index = spr_player_pulandoD;		// ativar a animação de pulo
}

}

	// dash do player
	

{	// checa se o player morreu 
if (global.vida <= 0)
{
  room_goto(rm_derrota)
}
}

