///|
/// Style of a line used when drawing.
#derive(Debug, Eq, Compare, Hash, Default)
#valtype
pub(all) struct LineStyle {
  color : Color
  width : Int32
}

///|
/// Shorthand for creating a new LineStyle.
pub fn LineStyle::new(color : Color, width~ : Int32 = 1) -> LineStyle {
  { color, width, }
}

///|
/// Draw a line from `a` to `b` using this style.
pub fn LineStyle::draw(self : LineStyle, a : Point, b : Point) -> Unit {
  draw_line(a, b, self)
}
