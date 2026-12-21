///|
/// A wrapper for drawing rectangles.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Rect {
  point : Point
  size : Size
  style : Style
}

///|
pub extend Rect with Shape::{draw}

///|
/// Draw this rectangle to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Rect with fn draw(self : Rect) -> Unit {
  @firefly.draw_rect(self.point, self.size, self.style)
}

///|
/// Convert this `Rect` to a `RoundedRect`.
///
/// The corner size defaults to `{ width: 0, height: 0 }`
pub fn Rect::as_rect(
  self : Rect,
  corner~ : Size = Default::default(),
) -> RoundedRect {
  RoundedRect::{
    point: self.point,
    size: self.size,
    corner,
    style: self.style,
  }
}
