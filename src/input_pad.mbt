///|
/// The lowest possible value for `Pad.x`
pub const PAD_MIN_X = -1000

///|
/// The lowest possible value for `Pad.y`
pub const PAD_MIN_Y = -1000

///|
/// The highest possible value for `Pad.x`
pub const PAD_MAX_X = -1000

///|
/// The highest possible value for `Pad.y`
pub const PAD_MAX_Y = -1000

///|
/// The minimum X or Y value when converting `Pad` into `DPad8`
/// for the direction to be considered pressed.
/// We do that to provide a dead zone in the middle of the pad.
const DPAD8_THRESHOLD = 400

///|
const DPAD4_THRESHOLD = 300

///|
/// A finger position on the touch pad.
///
/// Both `x` and `y` are within the range of -1000 and 1000 (both ends included).
///
/// - `Pad.x == -1000` is on the left
/// - `Pad.x == 1000` is on the right
/// - `Pad.y == -1000` is on downwards
/// - `Pad.y == 1000` is on upwards
#derive(Debug, Eq, Compare, Hash, Default)
#valtype
pub(all) struct Pad {
  x : Int32
  y : Int32
}

///|
/// Shorthand for creating a new `Pad`.
pub fn Pad::new(x : Int32, y : Int32) -> Pad {
  Pad::{ x, y, }
}

///|
/// Get the current touch pad state.
///
/// The `peer` can be a player ID, or `0xFF` to read the combined inputs
/// from all active players in the multiplayer session.
///
/// Returns `None` when the pad has no input.
/// Meaning, the user is not touching the touch pad at all.
pub fn Pad::read(peer~ : Peer = Peer::default()) -> Pad? {
  read_pad(peer~)
}

///|
/// Convert the `Pad` to a `Point`.
pub fn Pad::as_point(self : Pad) -> Point {
  Point::{ x: self.x, y: self.y, }
}

///|
/// Convert the `Pad` to a `DPad4`.
pub fn Pad::as_dpad4(self : Pad) -> DPad4 {
  let x = self.x
  let y = self.y
  if y > DPAD4_THRESHOLD && y > x.abs() {
    DPad4::Up
  } else if y < -DPAD4_THRESHOLD && -y > x.abs() {
    DPad4::Down
  } else if x > DPAD4_THRESHOLD && x > y.abs() {
    DPad4::Right
  } else if x < -DPAD4_THRESHOLD && -x > y.abs() {
    DPad4::Left
  } else {
    DPad4::None
  }
}

///|
/// Convert the `Pad` to a `DPad8`.
pub fn Pad::as_dpad8(self : Pad) -> DPad8 {
  DPad8::{
    left: self.x <= -DPAD8_THRESHOLD,
    right: self.x >= DPAD8_THRESHOLD,
    up: self.y >= DPAD8_THRESHOLD,
    down: self.y <= -DPAD8_THRESHOLD,
  }
}

///|
/// The angle of the [polar coordinate] of the touch point.
///
/// Uses [@micromath] for faster but less precise calculations.
///
/// [@micromath]: https://github.com/applejag/micromath
/// [polar coordinate]: https://en.wikipedia.org/wiki/Polar_coordinate_system
#inline
#alias(to_angle, deprecated)
#alias(as_angle, deprecated)
pub fn Pad::azimuth(self : Pad) -> Angle {
  Angle::from_rad(
    @micromath.atan2(Float::from_int(self.y), Float::from_int(self.x)),
  )
}

///|
test "azimuth" {
  inspect(Pad::new(1, 0).azimuth().to_deg(), content="0")
  inspect(Pad::new(0, 1).azimuth().to_deg(), content="90")
  inspect(Pad::new(-1, 0).azimuth().to_deg(), content="180")
  inspect(Pad::new(0, -1).azimuth().to_deg(), content="-90")
}

///|
/// The distance from the pad center to the touch point.
///
/// If the `Pad` is at `{x: 0, y: 0}`, then this returns 0.
///
/// Uses [@micromath] for faster but less precise calculations.
///
/// [@micromath]: https://github.com/applejag/micromath
#inline
#alias(length, deprecated)
pub fn Pad::radius(self : Pad) -> Float {
  @micromath.sqrt(Float::from_int(self.x * self.x + self.y * self.y))
}

///|
/// The squared distance from the pad center to the touch point,
/// which is easier for the computer to compute than the `length`.
///
/// This also returns an `Int` instead of a `Float` as it's guaranteed that
/// the result will be an integer.
#inline
#alias(length_squared, deprecated)
pub fn Pad::radius_squared(self : Pad) -> Int32 {
  self.x * self.x + self.y * self.y
}

///|
/// Returns a `Pad` with absolute (non-negative) `x` and `y` values.
pub fn Pad::abs(self : Pad) -> Pad {
  Pad::{ x: self.x.abs(), y: self.y.abs(), }
}

///|
/// Add together two Pads.
pub impl Add for Pad with fn add(self : Pad, other : Pad) -> Pad {
  { x: self.x + other.x, y: self.y + other.y, }
}

///|
/// Subtract one Pad from another.
pub impl Sub for Pad with fn sub(self : Pad, other : Pad) -> Pad {
  { x: self.x - other.x, y: self.y - other.y, }
}

///|
/// Negate a Pad.
pub impl Neg for Pad with fn neg(self : Pad) -> Pad {
  { x: -self.x, y: -self.y, }
}
