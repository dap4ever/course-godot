extends Node

const MAX_RANGE = 150
@export var sword_ability : PackedScene

# Inicializado assim que a cena deste controlador da espada entra no Game Tree (que está associada ao corpo invisível do player).
# Extremamente importante para programar o Timer base configurável dele já de início. O que faz este timer criar ciclos contínuos de batida.
func _ready() -> void:
	# Aqui a inteligência central diz "Toda vez que o temporizador acabar os segundos alocados nele, dispare `on_timer_timeout` automaticamente"
	$Timer.timeout.connect(on_timer_timeout)


# Responsável pelas ações contantes/por quadro.
# Presentemente inútil porque essa arma bate por cooldown fixado (Timer) e não por interações por quadros.
func _process(_delta: float) -> void:
	pass


# Esse é o gatilho, ou o 'gatilho de spawn', sempre ativo quando o "Tempo de Recarga da arma" reseta e esvazia o medidor.
# Função essencial que contém toda coordenação de surgimento do item visual ao redor do jogador.
func on_timer_timeout():
	var player = get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return

	var enemies = get_tree().get_nodes_in_group("enemy")
	enemies = enemies.filter(func(enemy: Node2D): 
		return enemy.global_position.distance_squared_to(player.global_position) < pow(MAX_RANGE, 2)
	)

	if enemies.size() == 0:
		return
	
	enemies.sort_custom(func(a: Node2D, b: Node2D):
		var a_distance = a.global_position.distance_squared_to(player.global_position)
		var b_distance = b.global_position.distance_squared_to(player.global_position)
		return a_distance < b_distance
	)
	# Usando o PackedScene exposto de cima do arquivo, usamos instantiate pra pegar um plano e construi-lo concretamente no próprio mundo.
	var sword_instance = sword_ability.instantiate() as Node2D
	# O controller está dentro de outras estruturas, por isso chamamos get_parent pra botar a espada na cena do mundo "solta" em volta dele
	player.get_parent().add_child(sword_instance)
	## Prega centralmente na coordena global o lugar da espada de igual a do herói
	sword_instance.global_position = enemies[0].global_position
	sword_instance.global_position += Vector2.RIGHT.rotated(randf_range(0, TAU)) * 4
	
	var enemy_direction = enemies[0].global_position - sword_instance.global_position
	sword_instance.rotation = enemy_direction.angle()
