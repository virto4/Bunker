/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
jogou_hoje = false
qtde_itens = 1
scale = 0
nao_pode = false
tirar = false
clicou = false
pecas = []
pecas_jogador = []
pecas_adversario = []
pecas_tela = []
index = 0
comecou = false
monte = []
pecas_mesa = []
largura = 0
vez_davi = false
calculo_davi = false
tempo = 0
cor_peca = #CCCCCC
prim = 0
ult = 0
primeira_peca = true
alpha = 0
maismais = false
reverse = false
cor1 = #092E4C
cor2 = #084C48
comprou = false //só dá para comprar uma peça por vez
tempo_botao = 0
msg_davi = ""
davi_pulou = false
davi_pulou_comeco = false
davi_pulou_fim = false
alpha2 = 0
timer = 0
ganhou = false
travado = false //ninguém tem peça e o monte acabou
msg_fim = ""

function pontos_da_mao(_mao) {
	var _soma = 0
	for (var i = 0; i < array_length(_mao); i++) {
		_soma += _mao[i][0] + _mao[i][1]
	}
	return _soma
}

function tem_jogada(_mao) {
	for (var i = 0; i < array_length(_mao); i++) {
		if _mao[i][0] == prim or _mao[i][1] == prim or _mao[i][0] == ult or _mao[i][1] == ult {
			return true
		}
	}
	return false
}

function davi_joga() { //devolve true se Davi conseguiu colocar uma peça
	for (var i = 0; i < array_length(pecas_adversario); i++) {
		var _peca = pecas_adversario[i]
		if _peca[0] == prim or _peca[1] == prim {
			array_insert(pecas_mesa, 0, _peca)
			array_delete(pecas_adversario, i, 1)
			return true
		} else if _peca[0] == ult or _peca[1] == ult {
			array_push(pecas_mesa, _peca)
			array_delete(pecas_adversario, i, 1)
			return true
		}
	}
	return false
}

for (var i = 0; i < 7; i++) {
	for (var j = i; j < 7; j++) {
		array_push(pecas, [i, j])
	}
}
function embaralhar(_array) {
	var i = array_length(_array) - 1;
	while (i > 0) {
		var j = random_range(0, i + 1);
		var temp = _array[i];
		_array[i] = _array[j];
		_array[j] = temp;
		i -= 1;
	}
	return _array;
}
