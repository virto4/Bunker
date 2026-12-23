/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y

if point_in_rectangle(x, y, obj_personagem.x - 40, obj_personagem.y, obj_personagem.x + 40, obj_personagem.y + 90) and y < 320 {
	depth = obj_personagem.depth + 1
}
if instance_exists(obj_davi) and obj_personagem.ativada {
	if point_in_rectangle(x, y, obj_davi.x - 40, obj_davi.y, obj_davi.x + 40, obj_davi.y + 90) and y < 320 {
		depth = obj_davi.depth + 1
	}
}

if room != rm_bunker {
	exit
}

if obj_diario.dia >= 19 and !pilha_aux1 {
	pilhas = true
	pilha_aux1 = true
} else if obj_diario.dia >= 38 and !pilha_aux2 {
	pilhas = true
	pilha_aux2 = true
}

function contar_programa(_ja_assistiu) { //conquista Rádio Amador
	if !_ja_assistiu and instance_exists(obj_conquistas) {
		obj_conquistas.programas_assistidos++
	}
	return true
}

if entrou and clicou and !pilhas { //primeira vez que liga o rádio no dia: escolhe a programação
	entrou = false
	receita_do_dia = noone
	habilidade_do_dia = -1
	switch obj_diario.dia mod 7 { //o dia 1 (16/07/1945) é uma segunda-feira
		case 0: // Domingo
			programacao = jesus[jesus_id mod array_length(jesus)]
			jesus_id++
			programa = "Rádio Jesus"
			assistiu_jesus = contar_programa(assistiu_jesus)
			break
		case 1: // Segunda
			programacao = sobrevivencia[sobrevivencia_id mod array_length(sobrevivencia)]
			programa = "Guia de Sobrevivência Pós-Apocalíptica"
			if sobrevivencia_id < array_length(habilidades_ensinadas) {
				habilidade_do_dia = habilidades_ensinadas[sobrevivencia_id]
			}
			sobrevivencia_id++
			assistiu_sob = contar_programa(assistiu_sob)
			break
		case 3: // Quarta
			programacao = cozinha[cozinha_id mod array_length(cozinha)]
			programa = "Cozinhando com Kelly"
			receita_do_dia = receitas_ensinadas[cozinha_id mod array_length(receitas_ensinadas)]
			cozinha_id++
			assistiu_comida = contar_programa(assistiu_comida)
			break
		case 4: // Quinta
			programacao = noticias[noticias_id mod array_length(noticias)]
			programa = "Notícias Urgentes"
			noticias_id++
			assistiu_noticias = contar_programa(assistiu_noticias)
			break
		default:
			programacao = sem_programa
			programa = ""
	}
}

function desligar() {
	clicou = false
	clicou_radio = false
	char_index = 0
	indice_atual = 0
	current_text = ""
	global.tem_tela_aberta = false
	etapa2 = true
	audio_stop_sound(snd_dialogo_escrito)
}

if clicou and esc_apertado() {
	desligar()
	exit
}

if clicou and !pilhas and is_array(programacao) {
	global.tem_tela_aberta = true
	if mouse_check_button_pressed(mb_left) {
		if !clicou_radio { //ignora o clique que ligou o rádio
			clicou_radio = true
		} else if char_index < string_length(programacao[indice_atual]) {
			current_text = programacao[indice_atual]
			char_index = string_length(programacao[indice_atual])
		} else if indice_atual < array_length(programacao) - 1 {
			char_index = 0
			indice_atual++
		} else {
			desligar()
			if receita_do_dia != noone and ds_list_find_index(obj_cozinha_bunker.receitas, receita_do_dia) == -1 {
				ds_list_add(obj_cozinha_bunker.receitas, receita_do_dia)
			}
			if habilidade_do_dia != -1 {
				array_push(obj_personagem.habilidades_adquiridas, obj_personagem.habilidades[habilidade_do_dia])
				habilidade_do_dia = -1
			}
			if !assistiu_hoje {
				assistiu_hoje = true
				dar_sanidade(5)
			}
		}
	}
}
