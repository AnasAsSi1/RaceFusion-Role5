@tool
extends Node2D

const VIOLET := Color("#bb62ff")
const RED := Color("#ff284e")
const FONT := preload("res://assets/fonts/Orbitron-Bold.ttf")
@export var track_id := "neon_chaos"
@export_range(64, 86) var half_width := 78:
	set(value):
		half_width = value
		if is_node_ready():
			_rebuild()
@onready var curve: Curve2D = $Route.curve
var track: Dictionary
var rails: Array[PackedVector2Array] = []

func _ready() -> void:
	curve.changed.connect(_rebuild)
	_rebuild()

func setup(_settings: Dictionary, _route: RefCounted) -> void:
	track = preload("res://scripts/data/track_catalog.gd").CHAOS

func _rebuild() -> void:
	rails.clear()
	if curve.point_count < 2:
		return
	var length := curve.get_baked_length()
	var count := ceili(length / 7.0)
	var segments := PackedVector2Array()
	for side in [-1, 1]:
		var edge := PackedVector2Array()
		for i in count:
			var frame := curve.sample_baked_with_rotation(length * i / count)
			edge.append(frame.origin + frame.y * half_width * float(side))
		edge.append(edge[0])
		rails.append(edge)
		for i in count:
			segments.append(edge[i])
			segments.append(edge[i + 1])
	var walls := ConcavePolygonShape2D.new()
	walls.segments = segments
	$TrackBoundaries/CollisionShape2D.shape = walls
	for gate in $Gates.get_children():
		var frame := curve.sample_baked_with_rotation(length * gate.get_index() / 4.0)
		gate.transform = frame
		gate.get_node("Crossing").shape.size = Vector2(8, half_width * 2)
	queue_redraw()

func _draw() -> void:
	if rails.is_empty():
		return
	draw_rect(Rect2(0, 0, 1920, 1080), Color("#0c081c"))
	var rng := RandomNumberGenerator.new()
	rng.seed = 504
	for x in range(0, 1920, 96):
		for y in range(0, 1080, 84):
			var p := Vector2(x, y)
			var tint := RED if rng.randf() < 0.35 else VIOLET
			draw_rect(Rect2(p, Vector2(89, 77)), Color(tint, 0.07))
			draw_rect(Rect2(p + Vector2(5, 5), Vector2(79, 67)), Color("#120e24"))
			for j in 5:
				if rng.randf() < 0.45:
					draw_rect(Rect2(p + Vector2(9 + j * 14, 8), Vector2(9, 3)), Color(tint, 0.6))
	var road := curve.get_baked_points()
	draw_polyline(road, Color("#160e2c"), half_width * 2 + 28, true)
	draw_polyline(road, Color("#302644"), half_width * 2, true)
	draw_polyline(road, Color("#211d33"), half_width * 2 - 30, true)
	for i in 2:
		var color := RED if i == 0 else VIOLET
		for width in [28, 14, 6, 2]:
			draw_polyline(rails[i], Color(color, 0.12 if width > 6 else 0.95), width, true)
		draw_polyline(rails[i], Color("#ffeaff"), 1.5, true)
	for d in range(36, int(curve.get_baked_length()) - 20, 36):
		var frame := curve.sample_baked_with_rotation(d)
		draw_set_transform(frame.origin, frame.get_rotation())
		draw_line(Vector2(-8, 0), Vector2(8, 0), Color("#9981bc88"), 2)
		for side in [-1, 1]:
			var y: float = side * (half_width - 8)
			draw_line(Vector2(-10, y), Vector2(10, y), Color("#ffe8ff") if d % 72 else (RED if side < 0 else VIOLET), 5)
		if d % 216 == 0:
			draw_polyline(PackedVector2Array([Vector2(-8,-12), Vector2(4,0), Vector2(-8,12)]), Color("#d2bbff99"), 3)
	var start := curve.sample_baked_with_rotation(0)
	draw_set_transform(start.origin, start.get_rotation())
	for i in 16:
		for j in 2:
			draw_rect(Rect2(j * 10 - 10, (i - 8) * half_width / 8.0, 10, half_width / 8.0), Color.WHITE if (i+j)%2 else Color.BLACK)
	draw_set_transform(Vector2.ZERO)
	draw_string(FONT, Vector2(760, 598), "NEON", HORIZONTAL_ALIGNMENT_CENTER, 400, 38, VIOLET)
	draw_string(FONT, Vector2(760, 646), "CHAOS", HORIZONTAL_ALIGNMENT_CENTER, 400, 46, RED)
