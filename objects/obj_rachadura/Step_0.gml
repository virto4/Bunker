/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y
if numero == 1 {
	sprite_index = spr_rachadura_1
}
if cliques >= total { //some aos poucos
	image_alpha -= 0.05
	if image_alpha <= 0 {
		instance_destroy()
	}
}
