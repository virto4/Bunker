/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
depth = -y
if abrindo {
	image_index += 16 * delta_time / 1000000 //abre em cerca de 0,4 s
	if image_index >= image_number - 1 {
		image_index = image_number - 1
		is_aberta = true
		abrindo = false
		instance_destroy(instance_place(x, y + 56, obj_chao_1))
	}
}
