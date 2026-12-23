/// @description Tela inicial, conquistas e carregamento
if instance_number(obj_tela_inicial) > 1 { //é persistente: ao voltar das conquistas a room criaria outra
	instance_destroy()
	exit
}
instalar_tratamento_de_erros()
persistent = true
global.tem_tela_aberta = false
tocar_em_loop(snd_floresta)
tocar_em_loop(snd_musica_menu)

//carregamento: manda os sprites para a memória de vídeo aos poucos, para não travar durante o jogo
carregando = !global.carregou_jogo
sprites_carregar = carregando ? asset_get_ids(asset_sprite) : []
sprite_atual = 0
alpha_carregando = 1
dicas = [
	"Dica: o mapa e um traje são indispensáveis para sair do Bunker.",
	"Dica: teste o contador Geiger quando sentir um gosto metálico.",
	"Dica: Kelly ensina uma receita nova toda quarta-feira no rádio.",
	"Dica: conversar, jogar e ouvir rádio mantêm a sanidade em dia.",
	"Dica: remédio de gente pode não fazer bem a um gato."
]
dica = dicas[irandom(array_length(dicas) - 1)]
pode_tocar = true
primeiro = false
primeiro2 = false
primeiro3 = false
primeiro4 = false
primeiro5 = false
alpha_jogo = 0

window_set_fullscreen(true)
cliques_dividir_tela = 0

n_alpha = 1

x_nuvem1 = 200
y_nuvem1 = 130

x_nuvem2 = 1900
y_nuvem2 = 330

x_nuvem3 = 1500
y_nuvem3 = 230

x_nuvem4 = 900
y_nuvem4 = 90

x_logo = 1920 / 2
y_logo = 230

x2 = 352
y2 = 150
width = 340
height = 170
//os três cômodos do bunker são os botões
y_comodos = 832

l_dividir = 36
x_dividir = 1840
y_dividir = 80

x_jogar = 1920 / 2
y_jogar = y_comodos
mudar_jogo = false
tempo = 0
a_jogar = 1

a_conquistas = 1
x_conquistas = x2
y_conquistas = y_comodos
mudar_conquistas = false
deslize = 0 //0 = menu no lugar; 1 = menu fora da tela, à direita
sair_conquistas = false
alpha_conquistas = 1

a_sair = 1
x_sair = 1920 - x2
y_sair = y_comodos
sair_jogo = false
alpha = 0

a_voltar = 1
x_voltar = x2
y_voltar = y2

posicoes_estrelas = {
	estrela1		: spr_estrela1,
	estrela1_x		: 300,
	estrela1_y		: 450,
	estrela2		: spr_estrela2,
	estrela2_x		: 550,
	estrela2_y		: 200
}

em_transicao = false

tempo = 0

function posicionar_menu() { //tudo sai da mesma conta; por isso o menu sempre volta exatamente ao lugar
	var _dx = round(1920 * suavizar(deslize))
	x_jogar = 960 + _dx
	x_logo = 960 + _dx
	x_conquistas = x2 + _dx
	x_sair = 1920 - x2 + _dx
	x_dividir = 1840 + _dx
	n_alpha = 1 - deslize
}
