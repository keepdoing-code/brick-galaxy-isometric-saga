extends Node2D

var player := Vector2(230, 215)
var coins := 0
var defeated := false
var terminal_open := false
var secret_open := false
var message := "Цель: доберитесь до лагеря повстанцев"
var pulse := 0.0
var coin_spots := [Vector2(205, 198), Vector2(225, 188), Vector2(245, 178)]

func _ready() -> void:
	queue_redraw()

func _process(delta: float) -> void:
	pulse += delta
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	player += direction * 100.0 * delta
	player.x = clamp(player.x, 40.0, 440.0)
	player.y = clamp(player.y, 70.0, 285.0)
	if Input.is_action_just_pressed("jump"):
		message = "Люк подпрыгнул!  A — прыжок"
	if Input.is_action_just_pressed("attack"):
		if player.distance_to(Vector2(330, 220)) < 55.0:
			defeated = true
			coins += 8
			message = "Штурмовик побеждён!  +8 монет"
		else:
			message = "Удар световым мечом!  B — атака"
	if Input.is_action_just_pressed("ability"):
		if player.distance_to(Vector2(366, 153)) < 55.0 and not terminal_open:
			terminal_open = true
			coins += 18
			message = "R2-D2 взломал терминал!  +18 монет"
		else:
			message = "Сила Люка: предметы можно перемещать"
	if player.distance_to(Vector2(130, 145)) < 55.0 and not secret_open and Input.is_action_pressed("ability"):
		secret_open = true
		coins += 25
		message = "Секретная дверь открыта!  +25 монет"
	queue_redraw()

func _draw() -> void:
	# Небо и пустыня
	draw_rect(Rect2(0, 0, 480, 320), Color("#b96f50"))
	draw_rect(Rect2(0, 48, 480, 272), Color("#d9a85b"))
	draw_circle(Vector2(420, 73), 25, Color("#f6d37a"))
	# Изометрические песчаные плитки
	for y in range(80, 310, 32):
		for x in range(0, 480, 64):
			var p := Vector2(x + (32 if (y / 32 as int) % 2 else 0), y)
			draw_colored_polygon(PackedVector2Array([p, p + Vector2(32, -16), p + Vector2(64, 0), p + Vector2(32, 16)]), Color("#e8c477"))
	# Хижина и секретный вход
	draw_colored_polygon(PackedVector2Array([Vector2(55,130),Vector2(130,92),Vector2(205,130),Vector2(130,168)]), Color("#70432f"))
	draw_rect(Rect2(92, 130, 76, 48), Color("#a9653d"))
	draw_rect(Rect2(119, 145, 23, 33), Color("#38251f") if not secret_open else Color("#5ee0d0"))
	draw_string(ThemeDB.fallback_font, Vector2(83, 190), "СЕКРЕТ" if secret_open else "???", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#fff1a8"))
	# Лагерь — цель уровня
	draw_rect(Rect2(388, 225, 55, 35), Color("#7d4938"))
	draw_colored_polygon(PackedVector2Array([Vector2(380,225),Vector2(415,205),Vector2(450,225)]), Color("#d56d43"))
	draw_string(ThemeDB.fallback_font, Vector2(375, 278), "ЛАГЕРЬ", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.WHITE)
	# Терминал R2-D2
	draw_rect(Rect2(355, 145, 22, 38), Color("#59636b"))
	draw_circle(Vector2(366, 153), 4, Color("#50d5ff") if not terminal_open else Color("#65ed8b"))
	draw_string(ThemeDB.fallback_font, Vector2(337, 198), "ТЕРМИНАЛ", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color.WHITE)
	# Рекомендуемый маршрут: отдельные короткие стрелки, а не линия от героя
	draw_line(Vector2(255, 180), Vector2(285, 165), Color("#39a9ff"), 2)
	draw_line(Vector2(285, 165), Vector2(315, 155), Color("#39a9ff"), 2)
	draw_colored_polygon(PackedVector2Array([Vector2(315,155), Vector2(306,151), Vector2(309,160)]), Color("#39a9ff"))
	draw_line(Vector2(377, 180), Vector2(401, 210), Color("#39a9ff"), 2)
	draw_colored_polygon(PackedVector2Array([Vector2(401,210), Vector2(393,204), Vector2(395,214)]), Color("#39a9ff"))
	# Монеты
	for coin in coin_spots:
		draw_circle(coin + Vector2(0, sin(pulse * 3.0 + coin.x) * 2), 6, Color("#f5d33d"))
		draw_circle(coin + Vector2(-2, -2), 2, Color("#fff4a8"))
	# Люк и R2-D2
	draw_circle(player + Vector2(0, -13), 7, Color("#f0e5c4"))
	draw_rect(Rect2(player + Vector2(-9, -6), Vector2(18, 24)), Color("#4d83b8"))
	draw_line(player + Vector2(-8, 3), player + Vector2(8, 3), Color("#68aee0"), 3)
	draw_circle(Vector2(285, 222), 12, Color("#d9e3e5"))
	draw_rect(Rect2(274, 222, 22, 16), Color("#7895a0"))
	draw_circle(Vector2(285, 224), 4, Color("#50d5ff"))
	# Враг
	if not defeated:
		draw_circle(Vector2(330, 205), 8, Color("#eeeeee"))
		draw_rect(Rect2(319, 213, 22, 25), Color("#303844"))
		draw_string(ThemeDB.fallback_font, Vector2(304, 255), "ШТУРМОВИК", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color.WHITE)
	else:
		draw_string(ThemeDB.fallback_font, Vector2(305, 230), "Побеждён", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#9affae"))
	# HUD
	draw_rect(Rect2(0, 0, 480, 48), Color("#172338"))
	draw_string(ThemeDB.fallback_font, Vector2(12, 18), "ЭПИЗОД IV — ТАТУИН", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#fff1a8"))
	draw_string(ThemeDB.fallback_font, Vector2(12, 37), "ЛЮК  ♥♥♥   R2-D2   МОНЕТЫ: %03d" % coins, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(320, 18), "ЦЕЛЬ: ЛАГЕРЬ", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#8fd7ff"))
	draw_string(ThemeDB.fallback_font, Vector2(320, 37), "A прыжок  B удар  Y действие", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#d1d8e6"))
	draw_rect(Rect2(0, 292, 480, 28), Color("#172338"))
	draw_string(ThemeDB.fallback_font, Vector2(10, 310), message, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE)
