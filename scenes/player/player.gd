extends CharacterBody2D

const MAX_SPEED = 125
const ACCELERATION_SMOTHING = 25

# Função que é chamada uma única vez quando o nó entra na árvore de cena pela primeira vez (quando o jogador é instanciado/criado no jogo).
# Usada para inicializar configurações, variáveis ou conectar sinais necessários desde o início.
func _ready() -> void:
	pass # O jogador ainda não possui lógica de inicialização.


# Esta função é chamada a cada quadro (frame) do jogo. O parâmetro '_delta' é o tempo em segundos desde o último quadro.
# O processo é o núcleo onde calculamos toda a física de movimentação e garantimos que o jogador responda continuamente aos controles.
func _process(_delta: float) -> void:
	# Resgata um vetor com a direção do input do jogador
	var movement_vector = get_movement_vector()
	# Normaliza o vetor para que movimentos na diagonal não sejam mais rápidos do que movimentos retos
	var direction = movement_vector.normalized()
	# Multiplica a direção pela velocidade máxima para definir a velocidade atual do corpo (CharacterBody2D)
	var target_velocity = direction * MAX_SPEED
	
	velocity = velocity.lerp(target_velocity, 1 - exp(-_delta * ACCELERATION_SMOTHING))
	# Executa o movimento usando o motor de física do Godot, resolvendo colisões automaticamente
	move_and_slide()
	
	
# Função utilitária criada para concentrar e simplificar a lógica de captação de comandos do controle/teclado.
# Ela verifica os eixos X (esquerda/direita) e eixo Y (cima/baixo) de forma que se botões opostos forem pressionados 
# ao mesmo tempo, suas forças se anulem (retornando 0 para aquele eixo).
func get_movement_vector():
	var x_movement = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	var y_movement = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	return Vector2(x_movement, y_movement)
