extends Node2D
class_name UnitView


const OUTLINE_WIDTH: float = 2.0
const ICON_WIDTH: float = 2.0
const STACK_OFFSET: Vector2 = Vector2(4, -4)

# echelon -> Vector2i(세로 막대 수, X 표식 수)
const ECHELON_MARKS: Dictionary = {
	UnitData.Echelon.COMPANY: Vector2i(1, 0),
	UnitData.Echelon.BATTALION: Vector2i(2, 0),
	UnitData.Echelon.REGIMENT: Vector2i(3, 0),
	UnitData.Echelon.BRIGADE: Vector2i(0, 1),
	UnitData.Echelon.DIVISION: Vector2i(0, 2),
	UnitData.Echelon.CORPS: Vector2i(0, 3),
}

const HQ_STAFF_LENGTH: float = 12.0


var map_data: MapData
var unit_state: UnitState
var faction_state: FactionState


func refresh() -> void:
	queue_redraw()


func _draw() -> void:
	var stack_count: Dictionary = {}

	for i in unit_state.names.size():
		if unit_state.flags[i] & (1 << UnitState.Flag.ELIMINATED):
			continue

		var cell_id: int = unit_state.positions[i]
		var order: int = stack_count.get(cell_id, 0)
		stack_count[cell_id] = order + 1

		var center: Vector2 = (
			Layout.axial_to_pixel(map_data.id_to_axial(cell_id))
			+ STACK_OFFSET * order
		)
		_draw_symbol(i, center)


func _draw_symbol(unit_id: int, center: Vector2) -> void:
	var faction_id: int = unit_state.factions[unit_id]
	var fill: Color = faction_state.colors[faction_id]
	var frame: Dictionary = _make_frame(faction_state.affiliations[faction_id])
	var points: PackedVector2Array = frame.points
	var icon_half: Vector2 = frame.icon_half

	# 프레임을 center 기준으로 이동
	var moved := PackedVector2Array()
	var top: float = INF
	var bottom: float = -INF
	var left: float = INF
	for p in points:
		var q: Vector2 = p + center
		moved.append(q)
		top = minf(top, q.y)
		bottom = maxf(bottom, q.y)
		left = minf(left, q.x)

	draw_colored_polygon(moved, fill)
	var outline := moved.duplicate()
	outline.append(moved[0])
	draw_polyline(outline, Color.BLACK, OUTLINE_WIDTH)

	# 병종 기호
	var icon_color: Color = Color.WHITE if fill.get_luminance() < 0.5 else Color.BLACK
	_draw_branch(unit_state.branches[unit_id], center, icon_half, icon_color)

	# 부대 규모 (프레임 위)
	_draw_echelon(unit_state.echelons[unit_id], Vector2(center.x, top - 6.0))

	# HQ 깃대 (프레임 왼쪽 아래에서 아래로)
	if unit_state.is_hqs[unit_id]:
		_draw_hq_staff(moved, left, bottom)


# 프레임 외곽선(중심 0,0 기준)과 기호가 들어갈 내부 영역 반크기
func _make_frame(affiliation: int) -> Dictionary:
	match affiliation:
		FactionData.Affiliation.HOSTILE:  # 마름모
			var r: float = 18.0
			return {
				"points": PackedVector2Array([
					Vector2(0, -r), Vector2(r, 0), Vector2(0, r), Vector2(-r, 0)
				]),
				"icon_half": Vector2(9, 9),
			}
		FactionData.Affiliation.NEUTRAL:  # 정사각형
			var h: float = 14.0
			return {
				"points": PackedVector2Array([
					Vector2(-h, -h), Vector2(h, -h), Vector2(h, h), Vector2(-h, h)
				]),
				"icon_half": Vector2(h, h),
			}
		FactionData.Affiliation.UNKNOWN:  # 네잎 클로버형 (근사)
			var pts := PackedVector2Array()
			var radius: float = 16.0
			for i in 32:
				var t: float = TAU * i / 32.0
				var rr: float = radius * (0.62 + 0.38 * absf(cos(2.0 * t)))
				pts.append(Vector2(cos(t), sin(t)) * rr)
			return {"points": pts, "icon_half": Vector2(7, 7)}
		_:  # FRIENDLY: 직사각형 (3:2에 가까운 비율)
			var hx: float = 17.0
			var hy: float = 12.0
			return {
				"points": PackedVector2Array([
					Vector2(-hx, -hy), Vector2(hx, -hy), Vector2(hx, hy), Vector2(-hx, hy)
				]),
				"icon_half": Vector2(hx, hy),
			}


func _draw_branch(branch: int, center: Vector2, half: Vector2, color: Color) -> void:
	var tl: Vector2 = center - half
	var br: Vector2 = center + half
	var bl := Vector2(tl.x, br.y)
	var tri := Vector2(br.x, tl.y)

	match branch:
		UnitData.Branch.INFANTRY:
			draw_line(tl, br, color, ICON_WIDTH)
			draw_line(bl, tri, color, ICON_WIDTH)
		UnitData.Branch.ARMOR:
			_draw_oval(center, half * Vector2(0.8, 0.55), color)
		UnitData.Branch.MECHANIZED:
			draw_line(tl, br, color, ICON_WIDTH)
			draw_line(bl, tri, color, ICON_WIDTH)
			_draw_oval(center, half * Vector2(0.8, 0.55), color)
		UnitData.Branch.ARTILLERY:
			draw_circle(center, minf(half.x, half.y) * 0.4, color)
		UnitData.Branch.RECON:
			draw_line(bl, tri, color, ICON_WIDTH)


func _draw_oval(center: Vector2, radii: Vector2, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in 25:
		var t: float = TAU * i / 24.0
		pts.append(center + Vector2(cos(t) * radii.x, sin(t) * radii.y))
	draw_polyline(pts, color, ICON_WIDTH)


func _draw_echelon(echelon: int, anchor: Vector2) -> void:
	var marks: Vector2i = ECHELON_MARKS.get(echelon, Vector2i.ZERO)

	if marks.x > 0:
		var spacing: float = 4.0
		var start_x: float = anchor.x - (marks.x - 1) * spacing * 0.5
		for i in marks.x:
			var x: float = start_x + i * spacing
			draw_line(Vector2(x, anchor.y - 4.0), Vector2(x, anchor.y + 4.0), Color.BLACK, ICON_WIDTH)
	elif marks.y > 0:
		var spacing: float = 9.0
		var s: float = 3.5
		var start_x: float = anchor.x - (marks.y - 1) * spacing * 0.5
		for i in marks.y:
			var c := Vector2(start_x + i * spacing, anchor.y)
			draw_line(c + Vector2(-s, -s), c + Vector2(s, s), Color.BLACK, ICON_WIDTH)
			draw_line(c + Vector2(-s, s), c + Vector2(s, -s), Color.BLACK, ICON_WIDTH)


# 프레임의 가장 왼쪽 지점(여러 개면 가장 아래쪽)에서 수직으로 내려가는 깃대
func _draw_hq_staff(frame: PackedVector2Array, left: float, bottom: float) -> void:
	var anchor := Vector2(left, -INF)

	for p in frame:
		if is_equal_approx(p.x, left) and p.y > anchor.y:
			anchor = p

	# 직사각형/정사각형은 왼쪽 아래 모서리, 마름모는 왼쪽 꼭짓점에서 시작
	draw_line(anchor, anchor + Vector2(0, maxf(HQ_STAFF_LENGTH, bottom - anchor.y + HQ_STAFF_LENGTH * 0.5)), Color.BLACK, OUTLINE_WIDTH)
