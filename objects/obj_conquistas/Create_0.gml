/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
var _repetido = false
with (obj_conquistas) { //objeto persistente: ao voltar para a tela inicial a room criaria outro
	if id != other.id and object_index == obj_conquistas {
		_repetido = true
	}
}
if _repetido {
	instance_destroy()
	exit
}
ganhou_conquista = false
venceu_extasiados = false
batalhas = 0
programas_assistidos = 0
conversou = 0
persistent = true
carregar_conquistas()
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

function salvar_conquistas() {
	try {
		ini_open("conquistas.ini")
		var names = variable_struct_get_names(global.conquistas)
		for (var i = 0; i < array_length(names); i++) {
			ini_write_real("conquistas", names[i], global.conquistas[$ names[i]])
		}
		//contadores acumulados entre partidas (numa só partida não há 10 batalhas)
		ini_write_real("contadores", "batalhas", batalhas)
		ini_write_real("contadores", "conversou", conversou)
		ini_close()
	} catch (_erro) {
		registrar_erro("Salvar conquistas", _erro)
	}
}

function carregar_conquistas() {
	if !file_exists("conquistas.ini") {
		salvar_conquistas()
		return
	}
	try {
		ini_open("conquistas.ini")
		var names = variable_struct_get_names(global.conquistas)
		for (var i = 0; i < array_length(names); i++) {
			global.conquistas[$ names[i]] = ini_read_real("conquistas", names[i], 0)
		}
		batalhas = ini_read_real("contadores", "batalhas", 0)
		conversou = ini_read_real("contadores", "conversou", 0)
		ini_close()
	} catch (_erro) { //arquivo corrompido: segue o jogo com as conquistas zeradas
		registrar_erro("Carregar conquistas", _erro)
	}
}
