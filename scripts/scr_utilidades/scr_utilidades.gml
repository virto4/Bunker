// Funções compartilhadas por vários objetos do jogo.

// true = o jogo começa com todos os itens no Bunker e sem as cenas de texto (só para testes!)
#macro MODO_TESTE false

carregou_jogo = false //a tela de carregamento só aparece uma vez, na abertura do jogo
pular_pergunta_tutorial = false //true quando o jogador sai do tutorial direto para o jogo de verdade
tratamento_instalado = false

// ---------------------------------------------------------------- tratamento de exceção

function registrar_erro(_onde, _erro) { //grava o erro em erros.log (pasta de saves do jogo) sem derrubar o jogo
	var _texto = is_struct(_erro) ? string(_erro.longMessage) : string(_erro)
	show_debug_message("[ERRO] " + _onde + ": " + _texto)
	try {
		var _arquivo = file_text_open_append("erros.log")
		file_text_write_string(_arquivo, date_datetime_string(date_current_datetime()) + " - " + _onde + ": " + _texto)
		file_text_writeln(_arquivo)
		file_text_close(_arquivo)
	} catch (_falha) {
		show_debug_message("Não foi possível gravar erros.log")
	}
}

function instalar_tratamento_de_erros() { //chamada uma vez, na tela inicial
	if global.tratamento_instalado {
		return
	}
	global.tratamento_instalado = true
	exception_unhandled_handler(function(_erro) {
		registrar_erro("Erro não tratado", _erro)
		show_message("O Bunker encontrou um problema e precisa ser fechado.\n\nOs detalhes foram salvos no arquivo erros.log.")
		return 0
	})
}

// ---------------------------------------------------------------- entrada e som

function esc_apertado() { //consome a tecla, para que o mesmo ESC não feche um menu e abra a pausa
	if keyboard_check_pressed(vk_escape) {
		keyboard_clear(vk_escape)
		return true
	}
	return false
}

function tocar_em_loop(_som) {
	if !audio_is_playing(_som) {
		audio_play_sound(_som, 1, true)
	}
}

function clicou_voltar(_x, _y) { //botão spr_voltar desenhado em (_x, _y)
	var _w = sprite_get_width(spr_voltar) / 2
	var _h = sprite_get_height(spr_voltar) / 2
	return mouse_check_button_pressed(mb_left) and point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _x - _w, _y - _h, _x + _w, _y + _h)
}

// ---------------------------------------------------------------- personagens

function davi_presente() { //Davi pode não ter vindo, ter morrido ou estar fora do Bunker
	return instance_exists(obj_davi) and obj_personagem.ativada
}

function perda_de_sanidade(_dia) {
	if _dia < 16 {
		return 9
	} else if _dia < 32 {
		return 15
	}
	return 21
}

function dar_sanidade(_quantidade) {
	if davi_presente() {
		obj_davi.sao = true
		obj_davi.aumento_sanidade += _quantidade
	}
	obj_personagem.sao = true
	obj_personagem.aumento_sanidade += _quantidade
}

// ---------------------------------------------------------------- itens

function eh_alimento(_objeto) {
	return array_contains(global.alimentos, _objeto)
}

function eh_item_unico(_objeto) { //armas, rádio, mapa...: só pode haver um de cada
	return array_contains(obj_personagem.itens_nao_consumiveis, _objeto)
}

function ganhar_item(_objeto, _qtde) { //coloca itens no Bunker (freezer ou prateleiras). devolve false se o item é único e já existe
	var _nome = object_get_name(_objeto)
	var _atual = variable_struct_get(obj_personagem.qtde_itens1, _nome)
	if eh_item_unico(_objeto) {
		if _atual >= 1 {
			return false
		}
		_qtde = 1
	}
	if _qtde <= 0 {
		return false
	}
	if eh_alimento(_objeto) {
		for (var _i = 0; _i < array_length(obj_freezer.quantidades); _i++) {
			if obj_freezer.quantidades[_i][0] == _objeto {
				obj_freezer.quantidades[_i][1] += _qtde
			}
		}
	} else if instance_exists(_objeto) {
		_objeto.qtde_itens += _qtde
	} else {
		var _posicao = variable_struct_get(global.posicoes, _nome)
		var _novo = instance_create_layer(variable_struct_get(_posicao, "x"), variable_struct_get(_posicao, "y"), "Instances", _objeto)
		_novo.qtde_itens = _qtde
	}
	variable_struct_set(obj_personagem.qtde_itens1, _nome, _atual + _qtde)
	return true
}

function numero_do_slot(_n) { //slotN_n: identifica qual item ocupa o slot
	return variable_instance_get(obj_personagem.id, "slot" + string(_n) + "_n")
}

function item_do_slot(_n) {
	return variable_instance_get(obj_personagem.id, "slot" + string(_n))
}

function slot_vazio() { //número de um slot livre, ou 0 se a hotbar está cheia
	for (var _i = 1; _i <= 5; _i++) {
		if item_do_slot(_i) == noone {
			return _i
		}
	}
	return 0
}

function hotbar_vazia() {
	for (var _i = 1; _i <= 5; _i++) {
		if item_do_slot(_i) != noone {
			return false
		}
	}
	return true
}

function esvaziar_slots(_numero) { //esvazia todos os slots ocupados pelo mesmo item
	for (var _i = 1; _i <= 5; _i++) {
		if item_do_slot(_i) != noone and numero_do_slot(_i) == _numero {
			variable_instance_set(obj_personagem.id, "slot" + string(_i), noone)
			variable_instance_set(obj_personagem.id, "slot" + string(_i) + "_novo", false)
		}
	}
}

function tirar_da_hotbar(_objeto) { //tira UMA unidade do item da hotbar. devolve false se ele não estava lá
	for (var _i = 1; _i <= 5; _i++) {
		if item_do_slot(_i) == _objeto {
			esvaziar_slots(numero_do_slot(_i))
			return true
		}
	}
	return false
}

function gastar_item_selecionado() { //consome o item que está na mão do jogador
	var _n = obj_personagem.slot_selecionado
	var _objeto = item_do_slot(_n)
	if _objeto == noone {
		return
	}
	var _nome = object_get_name(_objeto)
	variable_struct_set(obj_personagem.qtde_itens1, _nome, variable_struct_get(obj_personagem.qtde_itens1, _nome) - 1)
	esvaziar_slots(numero_do_slot(_n))
}

function gastar_item(_objeto) { //consome uma unidade de onde ela estiver: hotbar, freezer ou prateleira
	var _nome = object_get_name(_objeto)
	var _atual = variable_struct_get(obj_personagem.qtde_itens1, _nome)
	if _atual <= 0 {
		return false
	}
	if !tirar_da_hotbar(_objeto) {
		if eh_alimento(_objeto) {
			for (var _i = 0; _i < array_length(obj_freezer.quantidades); _i++) {
				if obj_freezer.quantidades[_i][0] == _objeto {
					obj_freezer.quantidades[_i][1] -= 1
				}
			}
		} else if instance_exists(_objeto) {
			_objeto.qtde_itens -= 1
			if _objeto.qtde_itens <= 0 {
				instance_destroy(_objeto)
			}
		}
	}
	variable_struct_set(obj_personagem.qtde_itens1, _nome, _atual - 1)
	return true
}

function avisar_sem_espaco() {
	ds_list_add(global.lista_ganhos, {sprite: spr_aviso, tempo: 0, alpha: 0})
	obj_conquistas.ganhou_conquista = true
}

// ---------------------------------------------------------------- interface

function geladeira_aberta() {
	return room == rm_casa and instance_exists(obj_geladeira) and obj_geladeira.desenhar
}

function desenhar_nome_caixa(_nome) { //etiqueta com o nome de quem fala, em cima da caixa de diálogo
	draw_set_font(fnt_dialogos)
	draw_set_color(c_black)
	var _largura = string_width(_nome)
	var _y = 640 - (78 - string_height("A")) / 2
	draw_sprite_part_ext(spr_dialogo, 0, 0, 0, 10, 60, 160, _y, 1.3, 1.3, c_white, 1)
	var _x = 0
	for (var _i = 0; _i < _largura / 10; _i++) {
		draw_sprite_part_ext(spr_dialogo, 0, 10, 0, 10, 60, 170 + _x, _y, 1.3, 1.3, c_white, 1)
		_x += 10
	}
	draw_sprite_part_ext(spr_dialogo, 0, 310, 0, 10, 60, 170 + _x, _y, 1.3, 1.3, c_white, 1)
	draw_text(170, 640, _nome)
}

function botao_dialogo(_x, _y, _texto) { //desenha um botão da caixa de diálogo e devolve true quando ele é clicado
	draw_set_font(fnt_dialogos)
	draw_set_color(c_black)
	var _w = string_width(_texto)
	var _h = string_height(_texto)
	var _em_cima = point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _x - 20, _y - 20, _x + _w + 20, _y + _h + 20)
	if _em_cima {
		draw_rectangle_color(_x - 20, _y - 20, _x + _w + 20, _y + _h + 20, #7F5E25, #7F5E25, #7F5E25, #7F5E25, false)
		draw_rectangle_color(_x - 10, _y - 10, _x + _w + 10, _y + _h + 10, #E5CE72, #E5CE72, #E5CE72, #E5CE72, false)
	}
	draw_text(_x, _y, _texto)
	return _em_cima and mouse_check_button_pressed(mb_left)
}

// ---------------------------------------------------------------- batalha

// base: força do golpe antes da defesa. Devolve {dano, critico, errou}
function calcular_golpe(_base, _sagacidade, _resistencia) {
	var _chance_critico = clamp((_sagacidade - 30) / 5, 0, 25)
	var _chance_erro = clamp((40 - _sagacidade) / 5, 0, 16)
	var _rolagem = irandom(99)
	var _critico = _rolagem < _chance_critico
	var _errou = !_critico and _rolagem > 99 - _chance_erro
	var _dano = 0
	if !_errou {
		var _defesa = 1 - power(clamp(_resistencia, 0, 100) / 100, 1.3)
		_dano = random_range(0.9, 1.1) * _base * _defesa
		if _critico {
			_dano *= 1.6
		}
		_dano = max(1, round(lerp(_dano, random_range(_dano * 0.8, _dano * 1.2), 0.25)))
	}
	return {dano: _dano, critico: _critico, errou: _errou}
}

function base_do_ataque(_forca, _dano_arma, _multiplicador) { //média geométrica entre a força e a arma
	var _ataque = sqrt(_forca * _dano_arma)
	_ataque = _ataque / (_ataque + 20) * 100 * _multiplicador
	return _ataque * 0.8 + 5
}

function base_do_inimigo(_forca) { //os inimigos não usam armas: só a força da tabela do GDD
	return 5 + _forca * 0.1
}

function bonus_da_habilidade(_habilidade, _arma) {
	if _habilidade == "Sniper" and (_arma == obj_metralhadora or _arma == obj_pistola) {
		return 1.3
	}
	if _habilidade == "Ferramenteiro" and (_arma == obj_machado or _arma == obj_picareta) {
		return 1.3
	}
	if _habilidade == "Concentração" {
		return 1.2
	}
	return 1
}

// ---------------------------------------------------------------- animações

function quadro_animacao(_sprite, _pausa) { //quadro atual de um sprite em loop, na velocidade dele, com uma pausa (em segundos) no primeiro quadro entre os ciclos
	var _vel = sprite_get_speed(_sprite)
	var _n = sprite_get_number(_sprite)
	var _quadro = floor(((current_time / 1000) mod (_n / _vel + _pausa)) * _vel)
	return (_quadro < _n) ? _quadro : 0
}

function pulsar() { //transparência de textos que piscam devagar
	return 0.65 + 0.35 * sin(current_time / 350)
}

function suavizar(_t) { //acelera no começo e freia no fim (0 a 1)
	_t = clamp(_t, 0, 1)
	return _t * _t * (3 - 2 * _t)
}

// ---------------------------------------------------------------- telas de tamanhos diferentes

janela_ajustada = false
gui_ajustada = false

function ajustar_tela() { //o jogo é sempre 16:9; o que sobra em telas de outra proporção vira faixa preta
	if !global.gui_ajustada {
		global.gui_ajustada = true
		display_set_gui_size(1920, 1080) //a interface usa sempre estas coordenadas, em qualquer monitor
	}
	if window_get_fullscreen() {
		global.janela_ajustada = false
	} else if !global.janela_ajustada { //a janela precisa caber no monitor, qualquer que seja ele
		global.janela_ajustada = true
		var _caber = min(display_get_width() * 0.85 / 1920, display_get_height() * 0.85 / 1080)
		window_set_size(round(1920 * _caber), round(1080 * _caber))
		window_center()
	}
	var _largura = 1920
	var _altura = 1080
	if view_enabled { //na casa e no Bunker, desenha direto na resolução do monitor em vez de esticar a imagem pronta
		var _escala = min(window_get_width() / 1920, window_get_height() / 1080)
		if _escala < 0.2 { //minimizada
			return
		}
		_largura = round(1920 * _escala)
		_altura = round(1080 * _escala)
	}
	if surface_exists(application_surface) and (surface_get_width(application_surface) != _largura or surface_get_height(application_surface) != _altura) {
		surface_resize(application_surface, _largura, _altura)
		if view_enabled {
			view_set_wport(0, _largura)
			view_set_hport(0, _altura)
		}
	}
}
