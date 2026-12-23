/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if clicou {
	draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, scale, scale, 0, c_white, 1)
	if scale < 5 {
		scale += 0.5
	} else if pilhas {
		draw_set_font(fnt_dialogos)
		draw_set_color(c_black)
		draw_text(200, 760, "Seu rádio está sem bateria! Segure uma pilha e clique nele para trocá-la.")
		if mouse_check_button_pressed(mb_left) {
			desligar()
		}
	} else if is_array(programacao) {
		if current_time > tempo {
			escrever(programacao[indice_atual])
			tempo = current_time + type_speed
		}
		if programa != "" {
			desenhar_nome_caixa(programa)
		}
		draw_set_font(fnt_dialogos)
		draw_set_color(c_black)
		var linhas = quebrar_texto(current_text, 1520)
		for (var i = 0; i < array_length(linhas); i++) {
			draw_text(200, 760 + i * string_height("A") + 5, linhas[i])
		}
	}
}

if etapa2 {
	draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, scale, scale, 0, c_white, 1)
	if scale > 0 {
		scale -= 0.5
	} else if scale == 0 {
		etapa2 = false
	}
}
