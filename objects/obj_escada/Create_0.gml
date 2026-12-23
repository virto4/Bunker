/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
retrato_davi = spr_davi_neutro
retrato_roger = spr_roger_neutro
davi_subimage = 0
roger_subimage = 0
inimigo_subimage = 0
morte_subimage = 0
tempo_subimage = current_time / 1000

atacou = true
inimigo_piscar = 1
roger_piscar = 1
davi_piscar = 1
tempo_piscar = 0

vida_davi_original = 0
vida_roger_original = 0
balas_pistola_original = 0
balas_metra_original = 0
municoes_original = 0
davi_morreu_definitivo = false

correr = false

curativo_roger = false
curativo_davi = false
mes = 0
vermelho = false
escrita = ""
instrucoes = false
etapa_instrucoes = false
alpha_instrucoes = 0
morte_davi = false
morte_roger = false
alpha_morte = 0
etapa1_morte = false
etapa2_morte = false
morte_davi_aux = true
tempo_morte = 0
cor_botao = c_white
tempo_over = false
tempo_over2 = false
tempo_over3 = false
aux1 = false
pode_comecar = true
pode_comecar2 = true
scale = 0
etapa2 = false
question = false
venceu = false

draw_set_font(fnt_dialogos)
largura_sim = string_width("Sim")
altura_sim = string_height("Sim")
largura_nao = string_width("Não")
altura_nao = string_height("Não")
sim = [[290, 930], [310 + largura_sim, 950 + altura_sim]]
nao = [[1610, 930], [1630 + largura_nao, 950 + altura_nao]]
mouse_aux1 = false
mouse_aux2 = false
escureceu = false
escureceu_aux = false
escureceu2 = false
escureceu3 = false

musica = -1
musicas = [
	snd_fantaisie_impromptu,
	snd_moonlight_sonata_third,
	snd_vivaldi_summer,
	snd_fantaisie_impromptu,
	snd_moonlight_sonata_third,
	snd_vivaldi_summer,
	snd_fantaisie_impromptu,
	snd_moonlight_sonata_third,
	snd_vivaldi_summer,
	snd_fantaisie_impromptu,
	snd_moonlight_sonata_third,
	snd_vivaldi_summer,
	snd_fantaisie_impromptu,
	snd_moonlight_sonata_third,
	snd_vivaldi_summer,
]

tocar = false
i_selecionado = 0
i_selecionado_novo = 0
aaa = false
bbb = false
i_selecionadob = 0
i_selecionado_novob = 0

clicou = false
nome_inimigo = "inimigo"
cor_atacar = #990A0E
cor_correr = #B2760B
cor_circulo1 = #2E7F0E
cor_circulo2 = #2E7F0E
selecionar_arma_roger = false
selecionar_arma_davi = false
selecionar_hab_roger = false
selecionar_hab_davi = false
arma_roger = noone
arma_davi = noone
arma_x_davi = 1
arma_x_roger = 1
cor_hab  = #43717F
cor_hab_1 = #43717F
hab_roger = false
hab_davi = false
cor_unidade = #43717F
habilidade_roger = ""
habilidade_davi = ""
mensagem = false
codigo = ""
tempo = 0
tempo_turno = 0
batalha = false
sua_vez = 0
executar = false
ataque_inimigo = false
_y = 0
alpha = 0
golpe_duplo = false
mensagem_turno = true
aux = false
tempo_aux = 0
derrotou = false
cor_circulo = #2E7F0E

seguir = false
loots = []
final = false

golpe_morte_tempo1 = false
golpe_morte_numero1 = 1
mestre_tempo1 = false
mestre_numero1 = 1

golpe_morte_tempo2 = false
golpe_morte_numero2 = 1
mestre_tempo2 = false
mestre_numero2 = 1
contagem = false

critico2 = false
errou2 = false
receptor = noone


obj = noone
dano = 0

x_inimigo = 960
y_inimigo = 540
largura_inimigo = 246

x_roger = 172
y_roger = 894
largura_roger = 246

x_davi = 1742
y_davi = 894 
largura_davi = 246

inimigo = {
	nome: "inimigo",
	total_vida: 200,
	vida: 200,
	forca: 40,
	resistencia: 30,
	sagacidade: 80,
	fugir: true,
	retrato: noone,
	morte: noone
}

armas = {
	"obj_metralhadora": 90,
	"obj_pistola": 80,
	"obj_machado": 75,
	"obj_picareta": 70,
	"obj_punhos": 50
}


function quebrar_texto(texto, largura_maxima) {
    var linhas = [];
    var palavras = string_split(texto, " ");
    var linha_atual = "";
    var i;

    for (i = 0; i < array_length(palavras); i++) {
        var palavra = palavras[i];
        var linha_teste = linha_atual + palavra + " ";

        if (string_width(linha_teste) > largura_maxima) {
            array_push(linhas, string_trim(linha_atual));
            linha_atual = palavra + " ";
        } else {
            linha_atual = linha_teste;
        }
    }

    if (linha_atual != "") {
        array_push(linhas, string_trim(linha_atual));
    }

    return linhas;
}

largura_pistola = 0
largura_metra = 0
tiros_pistola = 10
tiros_metra = 8
atirou = false

davi_som = false
roger_som = false
inimigo_som = false

tocou_vitoria = false
concentrado_roger = false
concentrado_davi = false

// ---- partículas da batalha: são desenhadas na interface, por isso não usam part_system
particulas_batalha = []

function soltar_particulas(_x, _y_, _cores, _qtde, _forca) {
	for (var i = 0; i < _qtde; i++) {
		var _direcao = random(360)
		var _velocidade = random_range(0.3, 1) * _forca
		array_push(particulas_batalha, {
			px: _x + random_range(-40, 40),
			py: _y_ + random_range(-40, 40),
			vx: lengthdir_x(_velocidade, _direcao),
			vy: lengthdir_y(_velocidade, _direcao) - _forca * 0.4,
			cor: _cores[irandom(array_length(_cores) - 1)],
			tamanho: irandom_range(2, 5) * 2,
			vida: random_range(30, 55),
			total: 55,
			peso: 0.25
		})
	}
}

function desenhar_particulas() {
	if random(1) < 0.12 { //poeira que cai do teto do bunker
		array_push(particulas_batalha, {px: random(1920), py: -10, vx: random_range(-0.4, 0.4), vy: random_range(0.8, 1.8), cor: #6E8C8C, tamanho: 4, vida: 420, total: 900, peso: 0})
	}
	for (var i = array_length(particulas_batalha) - 1; i >= 0; i--) {
		var _p = particulas_batalha[i]
		_p.px += _p.vx
		_p.py += _p.vy
		_p.vy += _p.peso
		_p.vida -= 1
		if _p.vida <= 0 {
			array_delete(particulas_batalha, i, 1)
			continue
		}
		draw_set_alpha(clamp(_p.vida / _p.total * 1.5, 0, 1))
		draw_rectangle_color(_p.px, _p.py, _p.px + _p.tamanho, _p.py + _p.tamanho, _p.cor, _p.cor, _p.cor, _p.cor, false)
	}
	draw_set_alpha(1)
}

function efeito_golpe(_x, _y_, _golpe, _arma) { //cor e quantidade dependem da arma e do resultado
	if _golpe.errou {
		soltar_particulas(_x, _y_, [ #B9C2C2, #8D9999], 10, 5)
		return
	}
	var _cores = [ #9E0B0F, #C9302C, #6B0508]
	if _arma == obj_pistola or _arma == obj_metralhadora {
		_cores = [ #FFD24A, #FF9532, #E55B16, #FFF3C4]
	} else if _arma == obj_machado or _arma == obj_picareta {
		_cores = [ #C9302C, #9E0B0F, #D9D9D9]
	}
	soltar_particulas(_x, _y_, _cores, _golpe.critico ? 60 : 28, _golpe.critico ? 14 : 9)
}

function davi_caiu_na_batalha() { //sem isso, a arma e a habilidade dele travavam o botão de atacar
	arma_davi = noone
	habilidade_davi = ""
	selecionar_arma_davi = false
	hab_davi = false
}

function enterrar_davi() { //fim da batalha: quem caiu lutando não volta mais
	if !obj_personagem.ativada and !obj_controlador_evento.esperando_davi {
		instance_activate_object(obj_davi)
		instance_destroy(obj_davi)
		obj_personagem.ativada = true
	}
}

function preparar_revanche() { //devolve tudo ao estado do começo da batalha perdida
	if !obj_personagem.ativada and !obj_controlador_evento.esperando_davi {
		instance_activate_object(obj_davi)
		obj_personagem.ativada = true
	}
	if davi_presente() {
		obj_davi.atributos.saude = vida_davi_original
	}
	obj_personagem.atributos.saude = vida_roger_original
	tiros_metra = balas_metra_original
	tiros_pistola = balas_pistola_original
	ganhar_item(obj_municao, municoes_original)
	municoes_original = 0
	inimigo.vida = inimigo.total_vida
	morte_davi = false
	morte_davi_aux = true
	etapa2_morte = false
	aux1 = false
	pode_comecar = true
	pode_comecar2 = true
	mensagem = false
	escureceu_aux = false
	escureceu = true
}

function iniciar_batalha() {
	audio_stop_all()
	musica = (musica + 1) mod array_length(musicas)
	audio_play_sound(musicas[musica], 1, true)
	particulas_batalha = []
	tocou_vitoria = false
	executar = false
	ataque_inimigo = false
	golpe_duplo = false
	inimigo_subimage = 0
	morte_subimage = 0
	inimigo_piscar = 1
	roger_piscar = 1
	davi_piscar = 1
	clicou = true
	global.tem_tela_aberta = true
	
	seguir = false
	largura_inimigo = (246 * inimigo.vida / inimigo.total_vida < 0) ? 0 : 246 * inimigo.vida / inimigo.total_vida


	largura_roger = (246 * obj_personagem.atributos.saude / 100 < 0) ? 0 : 246 * obj_personagem.atributos.saude / 100
	habilidade_roger = ""
	habilidade_davi = ""
	arma_davi = noone
	arma_roger = noone
	obj_personagem.mudou_humor = true
	obj_personagem.atributos.humor = obj_personagem.humores[0]
	retrato_roger = spr_roger_neutro
	
	if instance_exists(obj_davi) {
		largura_davi = (246 * obj_davi.atributos.saude / 100 < 0 ) ? 0 : 246 * obj_davi.atributos.saude / 100
		obj_davi.mudou_humor = true
		obj_davi.atributos.humor = obj_davi.humores[0]
		retrato_davi = spr_davi_neutro //mudar !!!!!!
	}
	
	golpe_morte_tempo1 = false
	golpe_morte_numero1 = 1
	mestre_tempo1 = false
	mestre_numero1 = 1

	golpe_morte_tempo2 = false
	golpe_morte_numero2 = 1
	mestre_tempo2 = false
	mestre_numero2 = 1
	contagem = false
	
	critico2 = false
	errou2 = false
	receptor = noone
	
	sua_vez = 0
	batalha = false
}

// ---------------------------------------------------------------- áreas clicáveis da batalha
// O desenho e o clique usam as mesmas contas, e só existe um alvo por vez sob o cursor.
alvo_mouse = ""
alvo_indice = -1
morte_inicio = 0

function dentro(_mx, _my, _area) { //as bordas de baixo e da direita ficam de fora: áreas vizinhas nunca se sobrepõem
	return _mx >= _area[0] and _mx < _area[2] and _my >= _area[1] and _my < _area[3]
}

function area_habilidade(_davi) { //caixa "Habilidade" de cada personagem
	draw_set_font(fnt_dialogos) //as medidas dependem da fonte
	var _cx = _davi ? x_davi : x_roger
	var _humor = _davi ? obj_davi.atributos.humor : obj_personagem.atributos.humor
	var _base = y_roger - 128 - 45 - string_height(_humor)
	return [_cx - 128, _base - 160, _cx + 128, _base - 10]
}

function area_opcao_habilidade(_i, _davi) { //linhas da lista que abre acima da caixa
	var _caixa = area_habilidade(_davi)
	var _largura = max(256, string_width(obj_personagem.habilidades_adquiridas[_i][0]) + 56)
	var _y2 = _caixa[1] - 15 - _i * 45
	if _davi {
		return [_caixa[2] - _largura, _y2 - 45, _caixa[2], _y2]
	}
	return [_caixa[0], _y2 - 45, _caixa[0] + _largura, _y2]
}

function habilidade_bloqueada(_nome, _davi) { //habilidades fortes precisam de alguns turnos para voltar
	if _nome == "Curandeiro mestre" {
		return _davi ? mestre_tempo2 : mestre_tempo1
	}
	if _nome == "Golpe da morte" {
		return _davi ? golpe_morte_tempo2 : golpe_morte_tempo1
	}
	return false
}

function armas_livres() { //armas que ninguém está usando, mais os punhos
	var _armas = []
	for (var i = 0; i < array_length(obj_personagem.armas_pegas); i++) {
		var _arma = obj_personagem.armas_pegas[i]
		if _arma != arma_roger and _arma != arma_davi {
			array_push(_armas, _arma)
		}
	}
	array_push(_armas, obj_punhos)
	return _armas
}

function x_opcao_arma(_i, _davi) {
	return _davi ? 1524 - (_i + 1) * 80 : 390 + (_i + 1) * 80
}

function sem_balas(_arma) {
	return (_arma == obj_pistola and tiros_pistola <= 0) or (_arma == obj_metralhadora and tiros_metra <= 0)
}

function descobrir_alvo(_mx, _my) {
	alvo_indice = -1
	if instrucoes or batalha or escureceu or escureceu2 or escureceu3 or morte_roger or morte_davi or inimigo.vida <= 0 {
		return ""
	}
	var _tem_davi = instance_exists(obj_davi)
	//as listas abertas têm prioridade sobre o que está embaixo delas
	if hab_roger or (hab_davi and _tem_davi) {
		for (var i = 0; i < array_length(obj_personagem.habilidades_adquiridas); i++) {
			if dentro(_mx, _my, area_opcao_habilidade(i, !hab_roger)) {
				alvo_indice = i
				return "opcao_habilidade"
			}
		}
	}
	if selecionar_arma_roger or (selecionar_arma_davi and _tem_davi) {
		var _armas = armas_livres()
		for (var i = 0; i < array_length(_armas); i++) {
			if point_in_circle(_mx, _my, x_opcao_arma(i, !selecionar_arma_roger), 894, 36) {
				alvo_indice = i
				return "opcao_arma"
			}
		}
	}
	if point_in_circle(_mx, _my, 390, 894, 40) {
		return "arma_roger"
	}
	if dentro(_mx, _my, area_habilidade(false)) {
		return "hab_roger"
	}
	if _tem_davi {
		if point_in_circle(_mx, _my, 1524, 894, 40) {
			return "arma_davi"
		}
		if dentro(_mx, _my, area_habilidade(true)) {
			return "hab_davi"
		}
	}
	if dentro(_mx, _my, [832, 863, 1088, 943]) {
		return "atacar"
	}
	if correr and dentro(_mx, _my, [832, 963, 1088, 1043]) {
		return "correr"
	}
	return ""
}

function fechar_listas() { //devolve true se havia alguma aberta
	var _aberta = hab_roger or hab_davi or selecionar_arma_roger or selecionar_arma_davi
	hab_roger = false
	hab_davi = false
	selecionar_arma_roger = false
	selecionar_arma_davi = false
	return _aberta
}

function recarregar_arma(_arma) { //cada munição enche um pente
	if !sem_balas(_arma) or !gastar_item(obj_municao) {
		return false
	}
	municoes_original++
	audio_play_sound(snd_recarregar, 1, false)
	if _arma == obj_pistola {
		tiros_pistola = 10
	} else {
		tiros_metra = 8
	}
	return true
}

function clicar_na_batalha() { //um clique faz uma coisa só
	switch alvo_mouse {
		case "opcao_habilidade":
			var _nome = obj_personagem.habilidades_adquiridas[alvo_indice][0]
			if habilidade_bloqueada(_nome, !hab_roger) {
				break
			}
			if hab_roger {
				habilidade_roger = _nome
			} else {
				habilidade_davi = _nome
			}
			fechar_listas()
			audio_play_sound(snd_menu_in, 1, false)
			break
		case "opcao_arma":
			var _livres = armas_livres()
			if selecionar_arma_roger {
				arma_roger = _livres[alvo_indice]
			} else {
				arma_davi = _livres[alvo_indice]
			}
			fechar_listas()
			audio_play_sound(snd_menu_in, 1, false)
			break
		case "arma_roger":
			var _abrir1 = !selecionar_arma_roger
			fechar_listas()
			if !recarregar_arma(arma_roger) {
				selecionar_arma_roger = _abrir1
			}
			break
		case "arma_davi":
			var _abrir2 = !selecionar_arma_davi
			fechar_listas()
			if !recarregar_arma(arma_davi) {
				selecionar_arma_davi = _abrir2
			}
			break
		case "hab_roger":
			var _abrir3 = !hab_roger
			fechar_listas()
			hab_roger = _abrir3
			break
		case "hab_davi":
			var _abrir4 = !hab_davi
			fechar_listas()
			hab_davi = _abrir4
			break
		default:
			if fechar_listas() {
				audio_play_sound(snd_menu_out, 1, false)
			}
	}
}

function desenhar_dica(_texto, _mx, _my) { //balão ao lado do cursor, sempre dentro da tela
	var _l = string_width(_texto) + 20
	var _h = string_height(_texto) + 15
	var _x1 = (_mx < 960) ? _mx + 50 : _mx - 30 - _l
	_x1 = clamp(_x1, 10, 1910 - _l)
	draw_rectangle_color(_x1, _my, _x1 + _l + 5, _my + _h + 5, c_black, c_black, c_black, c_black, false)
	draw_rectangle_color(_x1, _my - 5, _x1 + _l, _my + _h, #B28435, #B28435, #B28435, #B28435, false)
	draw_set_color(c_black)
	draw_text(_x1 + 10, _my + 3, _texto)
}

function desenhar_habilidades(_davi) {
	for (var i = 0; i < array_length(obj_personagem.habilidades_adquiridas); i++) {
		var _nome = obj_personagem.habilidades_adquiridas[i][0]
		var _a = area_opcao_habilidade(i, _davi)
		var _cor = #43717F
		if habilidade_bloqueada(_nome, _davi) {
			_cor = #26434C
		} else if alvo_mouse == "opcao_habilidade" and alvo_indice == i {
			_cor = #335A66
		}
		draw_rectangle_color(_a[0], _a[1], _a[2], _a[3], c_black, c_black, c_black, c_black, false)
		draw_rectangle_color(_a[0] + 4, _a[1] + 3, _a[2] - 4, _a[3] - 3, _cor, _cor, _cor, _cor, false)
		draw_set_color(c_black)
		draw_text(_a[0] + 28, (_a[1] + _a[3] - string_height(_nome)) / 2, _nome)
	}
}

function desenhar_armas(_davi) {
	var _armas = armas_livres()
	for (var i = 0; i < array_length(_armas); i++) {
		var _x = x_opcao_arma(i, _davi)
		var _cor = (alvo_mouse == "opcao_arma" and alvo_indice == i) ? #649910 : #2E7F0E
		var _spr = object_get_sprite(_armas[i])
		var _e = 58 / max(sprite_get_width(_spr), sprite_get_height(_spr))
		draw_circle_color(_x, 894, 36, _cor, _cor, false)
		draw_sprite_ext(_spr, 0, _x, 894, _e, _e, 0, c_white, 1)
	}
}
