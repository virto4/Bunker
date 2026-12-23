/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if question {
	global.tem_tela_aberta = true
	draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, fala_scale, fala_scale, 0, c_white, 1)
	if fala_scale < 5 {
		fala_scale += 0.5
	} else if fala_scale >= 5 {
		draw_set_font(fnt_dialogos)
		draw_set_color(c_black)
		draw_text_ext(210, 760, "Meredith está doente. Você gostaria de dar um remédio para ela? (Você não sabe se vai funcionar ou não)", 30, 1520)
		var mx = device_mouse_x_to_gui(0)
		var my = device_mouse_y_to_gui(0)
		if point_in_rectangle(mx, my, 280, 920, 320 + largura_sim, 960 + altura_sim) {
			if !primeiro {
				primeiro = true
				audio_play_sound(snd_menu_mouse, 1, false)
			}
			draw_rectangle_color(280, 920, 320 + largura_sim, 960 + altura_sim, #7F5E25, #7F5E25, #7F5E25, #7F5E25, false)
			draw_rectangle_color(290, 930, 310 + largura_sim, 950 + altura_sim, #E5CE72, #E5CE72, #E5CE72, #E5CE72, false)
			if mouse_check_button_pressed(mb_left) {
				global.tem_tela_aberta = false
				deu_remedio = true
				question = false
				etapa2 = true
				gastar_item_selecionado()
			}
		} else {
			primeiro = false
		}
		draw_text(300, 940, "Sim")
		if point_in_rectangle(mx, my, 1600, 920, 1640 + largura_nao, 960 + altura_nao) {
			if !segundo {
				segundo = true
				audio_play_sound(snd_menu_mouse, 1, false)
			}
			draw_rectangle_color(1600, 920, 1640 + largura_nao, 960 + altura_nao, #7F5E25, #7F5E25, #7F5E25, #7F5E25, false)
			draw_rectangle_color(1610, 930, 1630 + largura_nao, 950 + altura_nao, #E5CE72, #E5CE72, #E5CE72, #E5CE72, false)
			if mouse_check_button_pressed(mb_left) {
				question = false
				etapa2 = true
				global.tem_tela_aberta = false
			}
		} else {
			segundo = false
		}
		draw_text(1620, 940, "Não")
	}
}

if !global.tem_tela_aberta {
	if tem_fala {
		if point_in_rectangle(mouse_x, mouse_y, x - 32, y - 32, x + 32, y + 32) {
			variable_struct_set(obj_cursor.interagir, "meredith", true)
			if mouse_check_button_pressed(mb_left) {
				if obj_controlador_evento.remedio_gata and !deu_remedio and array_contains(global.remedios, obj_personagem.item_selecionado) {
					question = true
				}
				if !question {
					etapa = true
					msg = obj_controlador_evento.remedio_gata ? "Miau... (Meredith está abatida e com o focinho quente. Você poderia segurar um remédio e clicar nela, mas remédio de gente pode não fazer bem a um gato. Talvez ela melhore sozinha em alguns dias.)" : "Miau, miau."
					tempo_fala = current_time + type_speed
					global.tem_tela_aberta = true
				}
			}
		} else {
			variable_struct_set(obj_cursor.interagir, "meredith", false)
		}
	}
}

if etapa {
	draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, fala_scale, fala_scale, 0, c_white, 1)
	if fala_scale < 5 {
		fala_scale += 0.5
	} else if fala_scale >= 5 {
		etapa = false
		mostrar = true
	}
}
if tem_fala {
	draw_set_font(fnt_dialogos)
	draw_set_color(c_black)
	if mostrar {
		if current_time > tempo_fala {
			if char_index < string_length(msg) {
				char_index++
			}
			tempo_fala = current_time + type_speed
		}
		draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, 5, 5, 0, c_white, 1)
		draw_text_ext(210, 760, string_copy(msg, 1, char_index), 30, 1520)
		var largura = string_width("Meredith")
		var altura = 640 - (78 - string_height("A")) / 2
		draw_sprite_part_ext(spr_dialogo, 0, 0, 0, 10, 60, 160, altura, 1.3, 1.3, c_white, 1)
		var xis = 0
		for (var i = 0; i < largura / 10; i++) {
			draw_sprite_part_ext(spr_dialogo, 0, 10, 0, 10, 60, 170 + xis, altura, 1.3, 1.3, c_white, 1)
			xis += 10
		}
		draw_sprite_part_ext(spr_dialogo, 0, 310, 0, 10, 60, 170 + xis, altura, 1.3, 1.3, c_white, 1)
		draw_text(170, 640, "Meredith")
		draw_sprite_ext(spr_retrato, 0, 1632, 552, 1, 1, 0, c_white, 1)
		draw_sprite_ext(spr_retrato_meredith, 0, 1632, 552, 2, 2, 0, c_white, 1)
		if mouse_check_button_pressed(mb_left) and aux {
			if char_index < string_length(msg) {
				char_index = string_length(msg)
			} else {
				dar_sanidade(5)
				variable_struct_set(obj_cursor.interagir, "meredith", false)
				tem_fala = false
				mostrar = false
				global.tem_tela_aberta = false
				aux = false
				current_text = ""
				char_index = 0
				etapa2 = true
			}
		} else if !aux and mouse_check_button_pressed(mb_left) {
			aux = true
		}
	}
}

if etapa2 {
	draw_sprite_ext(spr_dialogo, 0, 1920 / 2, 880, fala_scale, fala_scale, 0, c_white, 1)
	if fala_scale > 0 {
		fala_scale -= 0.5
	} else if fala_scale == 0 {
		etapa2 = false
		mostrar = false
	}
}