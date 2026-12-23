/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if room_get_name(room) == "rm_tela_inicial" {
	//o céu fica parado: só a cena desliza, e ele escurece ao entrar nas conquistas
	//corte lateral do terreno: a casa em cima e, embaixo, o bunker, em que cada cômodo é um botão
	var dx = x_jogar - 960
	var dy = y_jogar - y_comodos
	draw_sprite_ext(spr_menu_ceu, 0, 0, 0, 4, 4, 0, c_white, 1)
	draw_sprite_ext(spr_nuvem1, 0, x_nuvem1, y_nuvem1, 2, 2, 0, c_white, n_alpha)
	draw_sprite_ext(spr_nuvem1, 0, x_nuvem4, y_nuvem4, 1.5, 1.5, 0, c_white, n_alpha * 0.8)
	draw_sprite_ext(spr_nuvem2, 0, x_nuvem2, y_nuvem2, 2, 2, 0, c_white, n_alpha)
	draw_sprite_ext(spr_nuvem3, 0, x_nuvem3, y_nuvem3, 2, 2, 0, c_white, n_alpha)
	draw_sprite_ext(spr_menu_cena, 0, dx, dy, 4, 4, 0, c_white, 1)
	//a lâmpada do cômodo sob o mouse acende
	var comodos = [[x_conquistas, primeiro3], [x_jogar, primeiro], [x_sair, primeiro4]]
	for (var i = 0; i < 3; i++) {
		var luz = comodos[i][1] ? 0.28 : 0.07 + 0.03 * sin(current_time / 400 + i * 2)
		draw_set_alpha(luz)
		draw_triangle_color(comodos[i][0], y_jogar - 150, comodos[i][0] - 230, y_jogar + 148, comodos[i][0] + 230, y_jogar + 148, #FFE08A, #FFE08A, #FFE08A, false)
		draw_set_alpha(1)
	}
	draw_sprite_ext(spr_logo, 0, x_logo, y_logo, 4.5, 4.5, 0, c_white, 1)
	draw_sprite_ext(spr_jogar, 0, x_jogar, y_jogar, a_jogar * 0.75, a_jogar * 0.75, 0, c_white, 1)
	draw_sprite_ext(spr_conquistas, 0, x_conquistas, y_conquistas, a_conquistas * 0.75, a_conquistas * 0.75, 0, c_white, 1)
	draw_sprite_ext(spr_sair, 0, x_sair, y_sair, a_sair * 0.75, a_sair * 0.75, 0, c_white, 1)
	
	if window_get_fullscreen() {
		draw_sprite(spr_windowed, 0, x_dividir, y_dividir)
	} else {
		draw_sprite(spr_fullscreen, 0, x_dividir, y_dividir)
	}
} else if room_get_name(room) == "rm_conquistas" {
	draw_sprite_ext(spr_voltar, 0, x_voltar, y_voltar, a_voltar, a_voltar, 0, c_white, 1)
	draw_sprite_ext(spr_menu_ceu, 0, 0, 0, 4, 4, 0, c_white, alpha_conquistas)
}
if room_get_name(room) == "rm_tela_inicial" and sair_jogo {
	draw_set_alpha(alpha)
	draw_set_color(c_black)
	draw_rectangle(0, 0, 1920, 1080, false)
	alpha += 0.03
	draw_set_alpha(1)
} else if room_get_name(room) = "rm_tela_inicial" and mudar_jogo {
	draw_sprite_ext(spr_mudar_casa, 0, 0, 0, 1, 1, 0, c_white, alpha_jogo)
	if alpha_jogo < 1 {
		alpha_jogo += 0.05
	} else {
		room_goto(rm_casa)
		instance_destroy()
	}
}

if carregando { //tela de carregamento da abertura
	draw_set_alpha(alpha_carregando)
	draw_rectangle_color(0, 0, 1920, 1080, #0B1214, #0B1214, #0B1214, #0B1214, false)
	draw_sprite_ext(spr_logo, 0, 960, 400, 5, 5, 0, c_white, alpha_carregando)
	var progresso = sprite_atual / max(1, array_length(sprites_carregar))
	draw_rectangle_color(560, 700, 1360, 750, #7F5E25, #7F5E25, #7F5E25, #7F5E25, false)
	draw_rectangle_color(566, 706, 1354, 744, #2B1D0A, #2B1D0A, #2B1D0A, #2B1D0A, false)
	draw_rectangle_color(566, 706, 566 + 788 * progresso, 744, #E5CE72, #E5CE72, #B28435, #B28435, false)
	draw_set_font(fnt_dialogos)
	draw_set_color(c_white)
	var txt_carregando = "Carregando... " + string(floor(progresso * 100)) + "%"
	draw_text(960 - string_width(txt_carregando) / 2, 630, txt_carregando)
	draw_set_color(#B9AE86)
	draw_text(960 - string_width(dica) / 2, 800, dica)
	draw_set_alpha(1)
}
