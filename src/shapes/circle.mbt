///|
/// A wrapper for drawing circles.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Circle {
  point : Point
  diameter : Int32
  style : Style
}

///|
pub extend Circle with Shape::{draw}

///|
/// Draw this circle to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Circle with fn draw(self : Circle) -> Unit {
  @firefly.draw_circle(self.point, self.diameter, self.style)
}

///|
/// Convert this `Circle` to a `Ellipse`.
///
/// The size is set to `{ w: self.diameter, h: self.diameter }`
pub fn Circle::as_ellipse(self : Circle) -> Ellipse {
  Ellipse::{
    point: self.point,
    size: Size::{ w: self.diameter, h: self.diameter, },
    style: self.style,
  }
}
