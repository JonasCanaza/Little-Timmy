extends Parallax2D

@export var camera: Camera2D

# Multiplicadores para cada capa (ajustá nombres a los nodos hijos reales)
@export var layer_speeds := {
	"BgFar": Vector2(0.2, 0.1), # x,y multipliers
	"BgMid": Vector2(0.5, 0.2),
	"BgNear": Vector2(0.8, 0.4)
}

func _process(_delta):
	if camera == null:
		return

	for layer_name in layer_speeds.keys():
		var layer := get_node_or_null(layer_name)
		if layer == null:
			continue
		# Sólo trabajamos con Node2D (Sprite2D, TileMap, etc.)
		if not layer is Node2D:
			continue

		# Intentamos obtener el tamaño de la textura de forma segura
		var tex_w := 0.0
		var tex_h := 0.0
		if layer.has_method("get_texture") and layer.get_texture() != null:
			var tex = layer.get_texture()
			tex_w = float(tex.get_size().x)
			tex_h = float(tex.get_size().y)
		elif "texture" in layer and layer.texture != null:
			# para Sprite2D
			var tex2 = layer.texture
			tex_w = float(tex2.get_size().x)
			tex_h = float(tex2.get_size().y)
		else:
			# Si no hay textura, simplemente mover en base a camera sin repetición
			layer.position.x = -camera.position.x * layer_speeds[layer_name].x
			layer.position.y = -camera.position.y * layer_speeds[layer_name].y
			continue

		# Calculamos la posición parallax “sin repetición”
		var target_x = -camera.position.x * layer_speeds[layer_name].x
		var target_y = -camera.position.y * layer_speeds[layer_name].y

		# Si la textura tiene ancho > 0 usamos fmod para repetir en X
		if tex_w > 0.0:
			var px := fmod(target_x, tex_w)
			if px < 0.0:
				px += tex_w
			layer.position.x = px
		else:
			layer.position.x = target_x

		# Repetición vertical opcional (si activaste repeat y la textura tiene altura)
		if tex_h > 0.0:
			var py := fmod(target_y, tex_h)
			if py < 0.0:
				py += tex_h
			layer.position.y = py
		else:
			layer.position.y = target_y
