/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if global.tem_tela_aberta or point_distance(x, y, obj_personagem.x, obj_personagem.y) > 200 {
	exit
}
clicou = true
function is_ferramentas(slot) {
	if slot == obj_argamassa and cliques < total {
		cliques++
		if cliques mod 2 == 1 {
			audio_play_sound(snd_argamassa, 1, false)
		}
		largura = 36 * cliques / total
		clicou2 = true
		tempo = current_time
	}
	if cliques == total {
		audio_play_sound(snd_concluido, 1, false)
	}
}

switch (obj_personagem.slot_selecionado) {
	case 1:
		is_ferramentas(obj_personagem.slot1)
		break
	case 2:
		is_ferramentas(obj_personagem.slot2)
		break
	case 3:
		is_ferramentas(obj_personagem.slot3)
		break
	case 4:
		is_ferramentas(obj_personagem.slot4)
		break
	case 5:
		is_ferramentas(obj_personagem.slot5)
		break
}
