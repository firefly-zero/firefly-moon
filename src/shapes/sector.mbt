///|
/// A wrapper for drawing circle sectors.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Sector {
  point : Point
  diameter : Int32
  start : Angle
  sweep : Angle
  style : Style
}

///|
pub extend Sector with Shape::{draw}

///|
/// Draw this circle sector to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Sector with fn draw(self : Sector) -> Unit {
  @firefly.draw_sector(
    self.point,
    self.diameter,
    self.start,
    self.sweep,
    self.style,
  )
}

///|
/// Convert this `Sector` to a `Arc`.
pub fn Sector::as_arc(self : Sector) -> Arc {
  Arc::{
    point: self.point,
    diameter: self.diameter,
    start: self.start,
    sweep: self.sweep,
    style: self.style,
  }
}
