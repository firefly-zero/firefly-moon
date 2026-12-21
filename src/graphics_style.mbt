///|
/// Style of a shape used when drawing.
#derive(Debug, Eq, Compare, Hash, Default)
#valtype
pub(all) struct Style {
  fill : Color
  stroke : Color
  stroke_width : Int32
}

///|
/// Create a new style transparent and empty style.
pub fn Style::new(
  fill~ : Color = None,
  stroke~ : Color = None,
  stroke_width~ : Int32 = 1,
) -> Style {
  Style::{ fill, stroke, stroke_width, }
}

///|
/// Create a style for a solid shape (without stroke).
pub fn Style::new_solid(color : Color) -> Style {
  Style::{ fill: color, stroke: None, stroke_width: 0, }
}

///|
/// Create a style for an outlined shape (without fill).
pub fn Style::new_outlined(color : Color, width~ : Int32 = 1) -> Style {
  Style::{ fill: None, stroke: color, stroke_width: width, }
}
