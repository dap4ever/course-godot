extends CharacterBody2D

const MAX_SPEED = 40

# Chamada quando o nó inimigo chega fisicamente ao jogo (instanciado).
# Atualmente sem uso extra, mas pode ser usada para predefinir atributos de status baseados num nível (HP, escalonamentos de velocidade, etc.).
func _ready() -> void:
	$Area2D.area_entered.connect(on_area_entered)

# Método executado em loop a cada novo quadro do engine.
# Funciona como o 'cérebro' central do comportamento de inteligência artificial simples, comandando fisicamente o movimento para a caça.
func _process(_delta: float) -> void:
	var direction = get_direction_to_player()
	velocity = direction * MAX_SPEED
	move_and_slide()
	
# Função central da IA que tem responsabilidade única de decidir para qual vetor apontar para se aproximar do jogador.
# Isolada em uma função especial pois facilita se um dia o inimigo for usar navegação de Pathfinding (NavigationAgent) pra contornar obstáculos.
func get_direction_to_player():
	# Encontra dinamicamente o único jogador vivo no grupo definido
	var player_node = get_tree().get_first_node_in_group("player") as Node2D
	if player_node != null:
		# Cálculo escalar do meu ponto do jogador subtraindo minha posição física; Resulta com ele correndo ao centro
		# normalized() força qualquer tamanho de distância e a transforma fixamente para unidade de comprimento 1 (para movimento igualado)
		return (player_node.global_position - global_position).normalized()
	# Se ele não previu ou não achou o player (morto), retorna que não há trajeto e o vetor zera (inimigo para de andar).
	return Vector2.ZERO
	
func on_area_entered(_other_area: Area2D):
	queue_free()
	
