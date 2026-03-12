extends Area2D



var posicao_inicial : Vector2 = Vector2(640, 360)
var direcao_inicial : Vector2 = Vector2(0, 0)
var nova_direcao : Vector2 = Vector2(0, 0)

const Y_MINIMO : int = 0
const Y_MAXIMO : int = 720

const X_MINIMO  : int = 0
const X_MAXIMO : int = 1280

@export var velocidade_da_bola : int = 500
@export var tempo_espera_bola : float = 2.0

@onready var som_impacto_barreira : AudioStreamPlayer = $SomImpactoBarrinha
@onready var som_impacto_jogador : AudioStreamPlayer = $SomImpactoJogador

#inicializa a variavel quando os nos forem carregados
@onready var timer : Timer = $Timer


func _ready() -> void:
	timer.wait_time = tempo_espera_bola
	resetar_bola()


func _process(delta: float) -> void:
	movimentar_bola(delta)
	colidir_com_as_paredes()
	
	
func rodar_timer() -> void:
	timer.start()
	
	
func resetar_bola() -> void:
	position = posicao_inicial
	nova_direcao = Vector2.ZERO
	rodar_timer()
	
	
	
	
func escolher_direcao_inicial() -> void:
	# pick_random() - pega um valor aleatorio dentro do array
	var x_aleatorio = [-1, 1].pick_random()
	var y_aleatorio = [-1, 1].pick_random()
	
	# escolhe as direcoes aleatorias e define a direcao
	direcao_inicial = Vector2(x_aleatorio, y_aleatorio)
	nova_direcao = direcao_inicial
	
	
func movimentar_bola(delta : float) -> void:
	position += nova_direcao * velocidade_da_bola * delta
	
	
	
func colidir_com_as_paredes() -> void:
	if position.y >= Y_MAXIMO or position.y <= Y_MINIMO:
		if position.x >= X_MINIMO and position.x <= X_MAXIMO:
			nova_direcao.y *= -1
			som_impacto_barreira.play()
		
	
	


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jogadores"):
		nova_direcao.x *= -1
	elif body.name == ("Jogador"):
		print("detectado!")
		nova_direcao.x *= -1


func _on_timer_timeout() -> void:
	escolher_direcao_inicial()
