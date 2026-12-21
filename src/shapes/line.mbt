///|
/// A wrapper for drawing lines.
#derive(Debug, Eq, Compare, Hash, Default)
pub(all) struct Line {
  a : Point
  b : Point
  style : LineStyle
}

///|
pub extend Line with Shape::{draw}

///|
/// Draw this line to the screen (or the current canvas, if one is set).
#inline
pub impl Shape for Line with fn draw(self : Line) -> Unit {
  @firefly.draw_line(self.a, self.b, self.style)
}
