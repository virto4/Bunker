/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if global.tem_tela_aberta or point_distance(x, y, obj_personagem.x, obj_personagem.y) > 200 {
	exit
}
clicou = true
function is_ferramentas(slot) {
	if slot == obj_martelo and !martelo and !fita and !argamassa {
		cliques++
		audio_play_sound(snd_martelo, 1, false)
		largura = 36 * cliques / total_martelo
		clicou2 = true
		tempo = current_time
		if cliques >= total_martelo {
			martelo = true
			cliques = 0
			largura = 36 * cliques / total_fita
			ferramentas = spr_fita_isolante
		}
	}
	if slot == obj_fita_isolante and martelo and !fita and !argamassa {
		cliques++
		if cliques mod 3 == 1 {
			audio_play_sound(snd_fita, 1, false)
		}
		largura = 36 * cliques / total_fita
		clicou2 = true
		tempo = current_time
		if cliques >= total_fita {
			fita = true
			cliques = 0 
			largura = 0
			ferramentas = spr_argamassa
		}
	}
	if slot == obj_argamassa and martelo and fita and !argamassa {
		cliques++
		if cliques mod 2 == 1 {
			audio_play_sound(snd_argamassa, 1, false)
		}
		largura = 36 * cliques / total_argamassa
		clicou2 = true
		tempo = current_time
		if cliques >= total_argamassa {
			argamassa = true
			audio_play_sound(snd_concluido, 1, false)
		}
	}
}
is_ferramentas(obj_personagem.item_selecionado)