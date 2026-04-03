extends Camera2D

var target_position = Vector2.ZERO

# Executado automaticamente ao iniciar o nó da Câmera.
# Usado aqui para garantir que esta câmera se torne a câmera principal ("current") a ser usada pelo Godot.
# Isso garante que a engine saiba de onde renderizar o jogo quando a cena começar.
func _ready() -> void:
	make_current()


# Acionado todos os quadros (frames) do jogo (o parâmetro 'delta' previne inconsistências por taxas de quadros variadas).
# Essencial para garantir que a câmera siga suavemente o jogador e atualize sua posição em tempo real.
func _process(delta: float) -> void:
	# Atualiza o target_position (para onde a câmera deve tentar ir, no caso, no jogador)
	acquire_target()
	# Função de interpolação linear (lerp) com suavização temporal para fazer um seguimento suave de câmera.
	# A fórmula (1.0 - exp(-delta * 10)) ajusta matematicamente o frame-rate para que o efeito fique consistente a qualquer FPS.
	global_position = global_position.lerp(target_position, 1.0 - exp(-delta * 20 ))


# Função personalizada (helper function) responsável por descobrir em qual espaço do mundo o jogador está agora.
# Isso abstrai o mecanismo de encontrar informações do Player de outras responsabilidades da câmera, mantendo o código limpo.
func acquire_target():
	# Obtém todos os nós que compõem o grupo "player" na cena
	var player_nodes = get_tree().get_nodes_in_group("player")
	if player_nodes.size() > 0:
		var player = player_nodes[0] as Node2D  # Cast seguro para Node2D
		# Opcionalmente poderíamos calcular uma média se houvessem múltiplos players, mas aqui assumimos que é singleplayer
		target_position = player.global_position
