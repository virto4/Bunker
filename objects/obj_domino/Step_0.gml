/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y

if point_in_rectangle(x, y, obj_personagem.x - 40, obj_personagem.y, obj_personagem.x + 40, obj_personagem.y + 62) and y < 320 {
	depth = obj_personagem.depth + 1
}
if instance_exists(obj_davi) and obj_personagem.ativada {
	if point_in_rectangle(x, y, obj_davi.x - 40, obj_davi.y, obj_davi.x + 40, obj_davi.y + 62) and y < 320 {
		depth = obj_davi.depth + 1
	}
}

if clicou and !jogou_hoje {
	if clicou_voltar(1800, 50) or esc_apertado() {
		if ganhou {
			dar_sanidade(10)
			jogou_hoje = true
		}
		clicou = false
		global.tem_tela_aberta = false
		primeira_peca = true
		maismais = false
		ganhou = false
		travado = false
		vez_davi = false
		calculo_davi = false
		davi_pulou = false
		comprou = false
		index = 0
		audio_stop_sound(snd_jazz)
		exit
	}
	if comecou {
		pecas_tela = []
		pecas_jogador = []
		pecas_adversario = []
		monte = []
		pecas_mesa = []
		comecou = false
		pecas = embaralhar(pecas)
		var tamanho = array_length(pecas)
		for (var i = 0; i < tamanho; i++) {
			if i < 7 {
				array_push(pecas_jogador, pecas[i])
			} else if i < 14 {
				array_push(pecas_adversario, pecas[i])
			} else {
				array_push(monte, pecas[i])
			}
		}
	}
	//na tela cabem 14 peças; as setas mudam o índice da primeira
	index = clamp(index, 0, max(0, array_length(pecas_jogador) - 14))
	pecas_tela = []
	array_copy(pecas_tela, 0, pecas_jogador, index, min(14, array_length(pecas_jogador) - index))
	
	if !primeira_peca and !ganhou and !vez_davi and array_length(pecas_mesa) > 0 and array_length(monte) == 0 {
		if !tem_jogada(pecas_jogador) and !tem_jogada(pecas_adversario) {
			ganhou = true
			travado = true
			msg_fim = (pontos_da_mao(pecas_jogador) <= pontos_da_mao(pecas_adversario)) ? "Jogo travado! Você ganhou, tem menos pontos na mão." : "Jogo travado! Davi ganhou, tem menos pontos na mão."
		}
	}
}

if clicou and vez_davi and !ganhou {
	if current_time / 1000 > tempo {
		calculo_davi = true
	}
	if calculo_davi {
		//mesmas regras do jogador: sem peça que encaixe, compra uma; se ela não servir, passa a vez
		var encontrou = davi_joga()
		msg_davi = ""
		if !encontrou {
			msg_davi = "Davi não tinha peça e passou a vez"
			if array_length(monte) > 0 {
				array_push(pecas_adversario, monte[0])
				array_delete(monte, 0, 1)
				encontrou = davi_joga()
				msg_davi = encontrou ? "Davi comprou uma peça e jogou" : "Davi comprou uma peça e passou a vez"
			}
		}
		vez_davi = false
		calculo_davi = false
		comprou = false
		if msg_davi != "" {
			davi_pulou = true
			timer = current_time / 1000 + 3
		}
	}
}