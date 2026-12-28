extends RigidBody2D

var posicao_anterior_x = 0.0
var configurado = false

func _ready() -> void:
	var tipos_carros = $Animacao.sprite_frames.get_animation_names()
	var carro = tipos_carros[randi_range(0, tipos_carros.size() - 1)]
	$Animacao.animation = carro
	posicao_anterior_x = global_position.x
	
	
func _physics_process(_delta: float) -> void:
	if not configurado:
		if linear_velocity.x < 0:
			self.scale.x = -1
		elif linear_velocity.x > 0:
			self.scale.x = 1
		configurado = true 


func _on_notificador_screen_exited() -> void:
	queue_free()
