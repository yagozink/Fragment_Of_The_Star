
velocidade = 10;		 // define a velocidade do player 
lado = 1;			 // 1 = direita, -1 = esquerda
velv = 0;			 // velocidade vertical 
gravidade = 0.8;	 // gravidade (precisa explicar?)
forca_pulo = -15;	 // quanto mais alto pula 
mask_index = spr_player_mask;
global.vida = 2;        // quantidade de vida global para pegar em qualquer obj 
vida_max = 2;		// adiciona vida para o player 
vida = vida_max;

{  // check point
	if global.check_x != 0
	{
		global.check_x =x;
		global.check_y =y;
	}
}