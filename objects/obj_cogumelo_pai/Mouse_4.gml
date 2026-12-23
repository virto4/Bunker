if !global.tem_tela_aberta and point_distance(x, y, obj_personagem.x, obj_personagem.y) <= 200 {
	global.tem_tela_aberta = true
	obj_controlador_evento.clicou_cogumelo = true
	obj_controlador_evento.instancia_clicada = id
}