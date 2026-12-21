///|
/// A wrapper for drawing ellipses.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Ellipse {
  point : Point
  size : Size
  style : Style
}

///|
pub extend Ellipse with Shape::{draw}

///|
/// Draw this ellipse to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Ellipse with fn draw(self : Ellipse) -> Unit {
  @firefly.draw_ellipse(self.point, self.size, self.style)
}

///|
/// Convert this `Ellipse` to a `Circle`.
///
/// The diameter defaults to the maximum between the width and height.
pub fn Ellipse::as_circle(
  self : Ellipse,
  diameter~ : Int32 = @cmp.maximum(self.size.w, self.size.h),
) -> Circle {
  Circle::{ point: self.point, diameter, style: self.style, }
}
