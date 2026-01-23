extends ColorRect

var noise = FastNoiseLite.new()
var time = 0.0

func _ready():
	noise.noise_type = FastNoiseLite.TYPE_WHITE_NOISE
	noise.seed = randi()

func _process(delta):
	time += delta * 10.0
	noise.seed = int(time)
	queue_redraw()

func _draw():
	for x in range(0, int(size.x), 4):
		for y in range(0, int(size.y), 4):
			var val = noise.get_noise_2d(x, y)
			var gray = (val + 1.0) / 2.0
			draw_rect(Rect2(x, y, 4, 4), Color(gray, gray, gray))
