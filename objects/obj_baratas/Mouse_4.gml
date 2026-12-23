/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if morreu or global.tem_tela_aberta { //clicar várias vezes na mesma barata não conta de novo
	exit
}
audio_play_sound(snd_barata_esmagada, 1, false)
function matar(slot) {
	if slot == obj_inseticida {
		obj_controlador_evento.morreu_inseticida++
		morreu_esmagada = false
		audio_play_sound(snd_spray, 1, false)
	}
	morreu = true
}

tempo = current_time

switch obj_personagem.slot_selecionado {
	case 1:
		matar(obj_personagem.slot1)
		break
	case 2:
		matar(obj_personagem.slot2)
		break
	case 3:
		matar(obj_personagem.slot3)
		break
	case 4:
		matar(obj_personagem.slot4)
		break
	case 5:
		matar(obj_personagem.slot5)
		break
}