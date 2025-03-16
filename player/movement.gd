
class_name Movement
extends RefCounted

const P_METER_INC := 30.0
const P_METER_DEC := 15.0
const P_METER_MAX := 28.0

enum MoveType {
	STOPPING,
	WALKING,
	RUNNING,
	SPRINTING,
	SKIDDING_WALK,
	SKIDDING_RUN,
}

# sinister(/) and dexter(\)
enum SlopeType {
	NONE,
	FLAT,
	VERY_GRADUAL_SINISTER,
	VERY_GRADUAL_DEXTER,
	GRADUAL_SINISTER,
	GRADUAL_DEXTER,
	REGULAR_SINISTER,
	REGULAR_DEXTER,
	STEEP_SINISTER,
	STEEP_DEXTER,
}


static func desired_vel_x_b(in_dir: int, move: MoveType, slope: SlopeType) -> float:
	match slope:
		SlopeType.NONE, SlopeType.FLAT:
			match move:
				MoveType.STOPPING:
					return 0.0
				MoveType.WALKING, MoveType.SKIDDING_WALK:
					return in_dir * 4.6875
				MoveType.RUNNING, MoveType.SKIDDING_RUN:
					return in_dir * 8.4375
				MoveType.SPRINTING:
					return 11.25
		_:
			assert(false)
			return 0.0

static func move_type(cur_dir: int, in_dir: int, hold_run: bool, p_meter: float) -> MoveType:
	if in_dir == 0:
		return MoveType.STOPPING
	elif in_dir == -cur_dir:
		return MoveType.SKIDDING_RUN if hold_run else MoveType.SKIDDING_WALK
	elif p_meter >= P_METER_MAX:
		return MoveType.SPRINTING
	elif hold_run:
		return MoveType.RUNNING
	else:
		return MoveType.WALKING


static func slope_type(on_floor: bool, slope_angle_rad: float, slope_normal: Vector2) -> SlopeType:
	var slope_angle_deg = rad_to_deg(slope_angle_rad)
	var is_sinister := slope_normal.x < 0.0
	if not on_floor:
		return SlopeType.NONE
	elif slope_angle_deg <= 11.0:
		return SlopeType.FLAT
	elif slope_angle_deg <= 22.0:
		return SlopeType.VERY_GRADUAL_SINISTER if is_sinister else SlopeType.VERY_GRADUAL_DEXTER
	elif slope_angle_deg <= 44.0:
		return SlopeType.GRADUAL_SINISTER if is_sinister else SlopeType.GRADUAL_DEXTER
	elif slope_angle_deg <= 66.0:
		return SlopeType.REGULAR_SINISTER if is_sinister else SlopeType.REGULAR_DEXTER
	else:
		return SlopeType.STEEP_SINISTER if is_sinister else SlopeType.STEEP_DEXTER
