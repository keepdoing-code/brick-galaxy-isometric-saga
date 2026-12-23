extends Node2D

var player := Vector2(240, 180)
var coins := 0
var message := "Татуин: найдите путь к лагерю повстанцев"

func _ready() -> void:
	queue_redraw()

func _process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	player += direction * 100.0 * delta
	player.x = clamp(player.x, 40.0, 440.0)
	player.y = clamp(player.y, 70.0, 285.0)
	if Input.is_action_just_pressed("jump"):
		message = "Прыжок (A)"
	if Input.is_action_just_pressed("attack"):
		message = "Удар (B)"
	if Input.is_action_just_pressed("ability"):
		message = "Способность (Y)"
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(0, 0, 480, 320), Color("#d9a85b"))
	# простая изометрическая сетка-песок
	for y in range(80, 310, 32):
		for x in range(0, 480, 64):
			var p := Vector2(x + (32 if (y / 32 as int) % 2 else 0), y)
			draw_colored_polygon(PackedVector2Array([p, p + Vector2(32, -16), p + Vector2(64, 0), p + Vector2(32, 16)]), Color("#e8c477"))
	# хижина
	draw_colored_polygon(PackedVector2Array([Vector2(70,130),Vector2(130,100),Vector2(190,130),Vector2(130,160)]), Color("#8b5638"))
	draw_rect(Rect2(105, 130, 50, 38), Color("#b97845"))
	# терминал
	draw_rect(Rect2(355, 145, 22, 38), Color("#59636b"))
	draw_circle(Vector2(366, 153), 4, Color("#50d5ff"))
	# монетки
	for coin in [Vector2(215,205), Vector2(235,195), Vector2(255,185)]:
		draw_circle(coin, 6, Color("#f5d33d"))
	# герой-заглушка и R2-заглушка
	draw_circle(player, 12, Color("#f0e5c4"))
	draw_rect(Rect2(player + Vector2(-9, 8), Vector2(18, 18)), Color("#4d83b8"))
	draw_circle(Vector2(300,220), 12, Color("#d9e3e5"))
	draw_rect(Rect2(289, 220, 22, 16), Color("#7895a0"))
	draw_line(Vector2(player.x, player.y), Vector2(366,153), Color("#39a9ff"), 2)
	draw_string(ThemeDB.fallback_font, Vector2(12, 22), "ЭПИЗОД IV  |  ЛЮК + R2-D2   Монеты: %03d" % coins, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(12, 305), message, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color.WHITE)
