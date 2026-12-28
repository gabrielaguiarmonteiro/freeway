extends Node

const cena_carros = preload("res://Cenas/carros.tscn")
var pistas_rapidas_y = [104, 272]
var pistas_lentas_y = [160, 324, 438, 600]
var pistas_contrarias_y = [216, 384, 488, 544]
var score = 0
var score2 = 0
@onready var timer = $TempoJogo
@onready var label_tempo = $TextoTempo

func _ready():
	$HUD/Placar.text = str(score)
	$HUD/Placar2.text = str(score2)
	$HUD/Mensagem.text = " "
	$HUD/Button.hide()
	$AudioTema.play()


func _on_player_pontua():
	if score <= 3:
		score += 1
		$HUD/Placar.text = str(score)
		$AudioPonto.play()
		$Player.position = $Player.posicao_inicial
	if score == 3:
		$HUD/Mensagem.show()
		$HUD/Button.show()
		$CarrosRapidos.stop()
		$CarrosLentos.stop()
		$CarrosContrarios.stop()
		$AudioTema.stop()
		$AudioFoxSports.play()
		$Player.speed = 0
		$Player2.speed = 0
		$TempoJogo.stop()


func _on_hud_reinicia():
	get_tree().reload_current_scene()


func _on_carros_rapidos_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_rapidas_y[randi_range(0, pistas_rapidas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(700.0, 710.0), 0))
	carro.set_linear_damp(0.0)


func _on_carros_lentos_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_lentas_y[randi_range(0, pistas_lentas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(300.0, 310.0), 0))
	carro.set_linear_damp(0.0)


func _on_carros_contrarios_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_contrarias_y[randi_range(0, pistas_contrarias_y.size() - 1)]
	carro.position = Vector2(1300, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(-710.0, -700.0), 0))
	carro.set_linear_damp(0.0)


func _process(_delta: float) -> void:
	var tempo = int(timer.time_left)
	var minutos = tempo / 60
	var segundos_restantes = tempo % 60
	
	label_tempo.text = "%02d:%02d" % [minutos, segundos_restantes]


func _on_tempo_jogo_timeout() -> void:
	$HUD/Mensagem.text = "Fim de Jogo!\n\nGalinha: " + str(score) + "\n\nRaposa: " + str(score2)
	$HUD/Mensagem.show()
	$HUD/Button.show()
	$CarrosRapidos.stop()
	$CarrosLentos.stop()
	$CarrosContrarios.stop()
	$AudioTema.stop()
	$AudioFoxSports.play()
	$Player.speed = 0
	$Player2.speed = 0


func _on_player_2_pontua_2() -> void:
	if score2 <= 3:
		score2 += 1
		$HUD/Placar2.text = str(score2)
		$AudioPonto.play()
		$Player2.position = $Player2.posicao_inicial
	if score2 == 3:
		$HUD/Mensagem.text = "Fim de Jogo!\n\nGalinha: " + str(score) + "\n\nRaposa: " + str(score2)
		$HUD/Mensagem.show()
		$HUD/Button.show()
		$CarrosRapidos.stop()
		$CarrosLentos.stop()
		$CarrosContrarios.stop()
		$AudioTema.stop()
		$AudioFoxSports.play()
		$Player.speed = 0
		$Player2.speed = 0
		$TempoJogo.stop()
