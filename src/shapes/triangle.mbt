///|
/// A wrapper for drawing triangles.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Triangle {
  a : Point
  b : Point
  c : Point
  style : Style
}

///|
pub extend Triangle with Shape::{draw}

///|
/// Draw this triangle to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Triangle with fn draw(self : Triangle) -> Unit {
  @firefly.draw_triangle(self.a, self.b, self.c, self.style)
}
