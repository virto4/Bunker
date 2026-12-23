/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y
if !global.tem_tela_aberta and !obj_personagem.passagem_dia and obj_controlador_evento.evento_inimigo and !derrotou {
	question = true
}
if room == rm_bunker {
	switch obj_calendario.mes_atual {
		case 7:	
			mes = "Julho"
			break
		case 8:
			mes = "Agosto"
			break
		case 9:	
			mes = "Setembro"
			break
		case 10:
			mes = "Outubro"
			break
		case 11:
			mes = "Novembro"
			break
		case 12:
			mes = "Dezembro"
			break
	}
}

if clicou and !derrotou {
	var mx = device_mouse_x_to_gui(0)
	var my = device_mouse_y_to_gui(0)
	var alvo_antes = alvo_mouse + string(alvo_indice)
	alvo_mouse = descobrir_alvo(mx, my)
	if alvo_indice >= 0 and alvo_mouse + string(alvo_indice) != alvo_antes {
		audio_play_sound(snd_menu_mouse, 1, false)
	}
	cor_atacar = (alvo_mouse == "atacar") ? #99093D : #990A0E
	cor_correr = (alvo_mouse == "correr") ? #B25A0B : #B2760B
	cor_hab = (alvo_mouse == "hab_roger") ? #335A66 : #43717F
	cor_hab_1 = (alvo_mouse == "hab_davi") ? #335A66 : #43717F
	cor_circulo2 = (alvo_mouse == "arma_roger") ? #649910 : #2E7F0E
	cor_circulo1 = (alvo_mouse == "arma_davi") ? #649910 : #2E7F0E
	
	var alvo_clicado = ""
	if mouse_check_button_pressed(mb_left) and !instrucoes {
		alvo_clicado = alvo_mouse
		clicar_na_batalha()
	}
	
	if alvo_clicado == "correr" {
		if !inimigo.fugir {
			mensagem = true
			codigo = "Não há para onde correr"
			tempo = current_time / 1000 + 3
			mensagem_turno = false
		} else {
			escureceu3 = true
		}
	}
	
	var pode_batalhar = true
	
	if alvo_clicado == "atacar" {
		if habilidade_davi == "Curandeiro mestre" and mestre_tempo2 and instance_exists(obj_davi) {
			mensagem = true
			codigo = "Davi ainda não pode usar esta habilidade"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
			pode_batalhar = false
		} else if habilidade_davi == "Golpe da morte" and golpe_morte_tempo2 and instance_exists(obj_davi) {
			mensagem = true
			codigo = "Davi ainda não pode usar esta habilidade"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
			pode_batalhar = false
		}
		if habilidade_roger == "Curandeiro mestre" and mestre_tempo1 {
			mensagem = true
			codigo = "Roger ainda não pode usar esta habilidade"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
			pode_batalhar = false
		} else if habilidade_roger == "Golpe da morte" and golpe_morte_tempo1 {
			mensagem = true
			codigo = "Roger ainda não pode usar esta habilidade"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
			pode_batalhar = false
		}
		if instrucoes {
				pode_batalhar = false
			}
			if ((arma_davi == obj_pistola or arma_roger == obj_pistola) and tiros_pistola <= 0)
			or ((arma_davi == obj_metralhadora or arma_roger == obj_metralhadora) and tiros_metra <= 0) {
			mensagem = true
			codigo = "Sua arma não pode ser utilizada"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
			pode_batalhar = false
		}
		if (arma_davi == obj_pistola and tiros_pistola <= 1 and habilidade_davi == "Golpe da morte") or
			(arma_roger == obj_pistola and tiros_pistola <= 1 and habilidade_roger == "Golpe da morte") or 
			(arma_roger == obj_metralhadora and tiros_metra <= 1 and habilidade_roger == "Golpe da morte") or
			(arma_davi == obj_metralhadora and tiros_metra <= 1 and habilidade_davi == "Golpe da morte") {
				mensagem = true
				codigo = "Sua arma não tem balas o suficiente para um ataque duplo"
				tempo = current_time / 1000 + 3 
				mensagem_turno = false
				pode_batalhar = false
			}			
		if habilidade_davi == "Sniper" and arma_davi != obj_metralhadora and arma_davi != obj_pistola or 
		habilidade_roger== "Sniper" and arma_roger != obj_metralhadora and arma_roger != obj_pistola {
			mensagem = true
			codigo = "A habilidade sniper só pode ser usada com armas de fogo"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
		} else if habilidade_davi == "Ferramenteiro" and arma_davi != obj_picareta and arma_davi != obj_machado or 
		habilidade_roger== "Ferramenteiro" and arma_roger != obj_picareta and arma_roger != obj_machado {
			mensagem = true
			codigo = "A habilidade ferramenteiro só pode ser usada com armas de corte"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
		} else if ((habilidade_davi == "" or arma_davi = noone) and instance_exists(obj_davi)) or habilidade_roger == "" or arma_roger == noone {
			mensagem = true
			codigo = "Selecione uma arma e uma habilidade para cada personagem"
			tempo = current_time / 1000 + 3 
			mensagem_turno = false
		} else if !batalha and pode_batalhar {
			batalha = true
			tempo_turno = current_time / 1000 + 3
			executar = true
			sua_vez = 0
		}
	}
}