/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y

if esc {
	esc = false
	pressionou = false
	global.tem_tela_aberta = false
	global.tela_hotbar = false
}

if point_in_rectangle(x, y, obj_personagem.x - 40, obj_personagem.y, obj_personagem.x + 40, obj_personagem.y + 90) and y < 320 {
	depth = obj_personagem.depth + 1
}
if instance_exists(obj_davi) and obj_personagem.ativada {
	if point_in_rectangle(x, y, obj_davi.x - 40, obj_davi.y, obj_davi.x + 40, obj_davi.y + 90) and y < 320 {
		depth = obj_davi.depth + 1
	}
}
function coletar(objeto) { //devolve false se não houver espaço (a ferramenta continua na caixa)
	if slot_vazio() == 0 {
		avisar_sem_espaco()
		return false
	}
	audio_play_sound(snd_menu_in, 1, false)
	global.mudar_slot_vazio()
	switch (obj_personagem.slot_selecionado) { //se o slot_selecionado esta vazio
		case 1: 
			if obj_personagem.slot1 == noone {
				obj_personagem.slot1 = global.coletar_destruir(objeto, obj_personagem.slot1)
			}
			break
		case 2: 
			if obj_personagem.slot2 == noone {
				obj_personagem.slot2 = global.coletar_destruir(objeto, obj_personagem.slot2)
			}
			break
		case 3: 
			if obj_personagem.slot3 == noone {
				obj_personagem.slot3 = global.coletar_destruir(objeto, obj_personagem.slot3)
			}
			break
		case 4: 
			if obj_personagem.slot4 == noone {
				obj_personagem.slot4 = global.coletar_destruir(objeto, obj_personagem.slot4)
			}
			break
		case 5: 
			if obj_personagem.slot5 == noone {
				obj_personagem.slot5 = global.coletar_destruir(objeto, obj_personagem.slot5)
			}
			break
	}
	return true
}

var width_sair = sprite_get_width(spr_voltar) / 2
var height_sair = sprite_get_height(spr_voltar) / 2 
var tx_sair = 1800
var ty_sair = 50

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

if pressionou {
	if esc_apertado() {
		esc = true
	}
	if mouse_check_button_pressed(mb_left) {
		if mx > tx_sair - width_sair && mx < tx_sair + width_sair &&
		my > ty_sair - height_sair && my < ty_sair + height_sair {
			pressionou = false
			global.tem_tela_aberta = false
			global.tela_hotbar = false
		}
		if mx < posicoes[0][0] + 64 and mx > posicoes[0][0] - 64 and my < posicoes[0][1] + 64 and my > posicoes[0][1] - 64 and !martelo {
			if coletar(obj_martelo) {
				martelo = true
				martelo_cor = c_black
			}
		} 
		if mx < posicoes[1][0] + 64 and mx > posicoes[1][0] - 64 and my < posicoes[1][1] + 64 and my > posicoes[1][1] - 64 and !argamassa {
			if coletar(obj_argamassa) {
				argamassa = true
				argamassa_cor = c_black
			}
		}
		if mx < posicoes[2][0] + 64 and mx > posicoes[2][0] - 64 and my < posicoes[2][1] + 64 and my > posicoes[2][1] - 64 and !chave {
			if coletar(obj_chave_fenda) {
				chave = true
				chave_cor = c_black
			}
		}
		if mx < posicoes[3][0] + 64 and mx > posicoes[3][0] - 64 and my < posicoes[3][1] + 64 and my > posicoes[3][1] - 64 and !fita {
			if coletar(obj_fita_isolante) {
				fita = true
				fita_cor = c_black
			}
		}
	}
}