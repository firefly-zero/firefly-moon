///|
/// Fill the whole frame with the given color.
pub fn clear_screen(color : Color) -> Unit {
  @ffi.clear_screen(color.to_int())
}

///|
/// Horizontally flip the image currently rendered on the screen.
///
/// Most commonly used together with [`set_canvas`] to flip images (sprites).
pub fn flip_x() -> Unit {
  @ffi.flip_x()
}

///|
/// Vertically flip the image currently rendered on the screen.
///
/// Most commonly used together with [`set_canvas`] to flip images (sprites).
pub fn flip_y() -> Unit {
  @ffi.flip_y()
}

///|
/// Set a color value in the palette.
pub fn set_color(color : Color, rgb : RGB) -> Unit {
  @ffi.set_color(color.to_int(), rgb.r.to_int(), rgb.g.to_int(), rgb.b.to_int())
}

///|
/// Set all colors in the palette.
///
/// The `palette` fixed array is expected to have 16 elements.
/// If it has more, then only the first 16 values in the palette are used.
pub fn set_palette(palette : FixedArray[RGB]) -> Unit {
  for i, color in palette[0:16] {
    set_color(Color::from_int(i), color)
  }
}

///|
/// Replace a color on the screen/canvas with another color.
///
/// Only affects pixels currently present on the screen.
/// Does not affect future drawing operations or the color palette.
pub fn replace_color(c1 : Color, c2 : Color) -> Unit {
  @ffi.replace_color(c1.to_int(), c2.to_int())
}

///|
/// Swap two colors on the screen/canvas.
///
/// Only affects pixels currently present on the screen.
/// Does not affect future drawing operations or the color palette.
pub fn swap_colors(c1 : Color, c2 : Color) -> Unit {
  @ffi.swap_colors(c1.to_int(), c2.to_int())
}

///|
/// Render a single pixel.
pub fn draw_point(x : Int32, y : Int32, color : Color) -> Unit {
  @ffi.draw_point(x, y, color.to_int())
}

///|
/// Render a line between two points.
pub fn draw_line(a : Point, b : Point, style : LineStyle) -> Unit {
  @ffi.draw_line(a.x, a.y, b.x, b.y, style.color.to_int(), style.width)
}

///|
/// Render a rectangle filling the given bounding box.
///
/// The point specifies the upper-left corner.
pub fn draw_rect(point : Point, size : Size, style : Style) -> Unit {
  @ffi.draw_rect(
    point.x,
    point.y,
    size.w,
    size.h,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render a rectangle with rounded corners filling the given bounding box.
///
/// The point specifies the upper-left corner.
pub fn draw_rounded_rect(
  point : Point,
  size : Size,
  corner : Size,
  style : Style,
) -> Unit {
  @ffi.draw_rounded_rect(
    point.x,
    point.y,
    size.w,
    size.h,
    corner.w,
    corner.h,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render a circle.
///
/// The point specifies the upper-left corner.
pub fn draw_circle(point : Point, diameter : Int32, style : Style) -> Unit {
  @ffi.draw_circle(
    point.x,
    point.y,
    diameter,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render an ellipse (oval).
///
/// The point specifies the upper-left corner.
pub fn draw_ellipse(point : Point, size : Size, style : Style) -> Unit {
  @ffi.draw_ellipse(
    point.x,
    point.y,
    size.w,
    size.h,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render a triangle.
///
/// The order of the points doesn't matter.
pub fn draw_triangle(a : Point, b : Point, c : Point, style : Style) -> Unit {
  @ffi.draw_triangle(
    a.x,
    a.y,
    b.x,
    b.y,
    c.x,
    c.y,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render an arc (i.e "rainbow").
///
/// The angles start at pointing right, and continues clockwise.
/// The `start` sets where the arc begins, and the `sweep` sets the arc lenght.
/// Meaning, the arc goes from `start` to `start+sweep`
///
/// Negative angle `start` or `sweep` values are allowed.
///
/// The `style.fill` is ignored. The arc is always only a line.
///
/// The `sweep` is clamped between 0-2π (0-360°), meaning its value does not
/// wrap around. So a `sweep` of 3π is equivalent of 2π.
pub fn draw_arc(
  point : Point,
  diameter : Int32,
  start : Angle,
  sweep : Angle,
  style : Style,
) -> Unit {
  @ffi.draw_arc(
    point.x,
    point.y,
    diameter,
    start.0,
    sweep.0,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render a circle sector (i.e "pizza slice").
///
/// The angles start at pointing right, and continues clockwise.
/// The `start` sets where the arc begins, and the `sweep` sets the arc lenght.
/// Meaning, the arc goes from `start` to `start+sweep`
///
/// Negative angle `start` or `sweep` values are allowed.
///
/// The `sweep` is clamped between 0-2π (0-360°), meaning it does not wrap
/// around. So a `sweep` of 3π is equivalent of 2π.
pub fn draw_sector(
  point : Point,
  diameter : Int32,
  start : Angle,
  sweep : Angle,
  style : Style,
) -> Unit {
  @ffi.draw_sector(
    point.x,
    point.y,
    diameter,
    start.0,
    sweep.0,
    style.fill.to_int(),
    style.stroke.to_int(),
    style.stroke_width,
  )
}

///|
/// Render text using the given font.
///
/// Unlike in the other drawing functions, here `point` does not represent
/// the top-left corner, but instead the text baseline position
/// (such as the bottom left pixel of an underscore "`_`").
///
/// The text must be valid UTF-8. To convert String into text,
/// use [@encoding/utf8]:
///
/// ```
/// let utf8 = @encoding/utf8.encode("привет, мир!")
/// ignore(utf8)
/// ```
pub fn draw_text(
  text : Utf8View,
  font : Font,
  point : Point,
  color : Color,
) -> Unit {
  @ffi.draw_text(
    @memory.bytesview_addr(text),
    @memory.bytesview_size(text),
    @memory.fixedbytes_addr(font.0),
    @memory.fixedbytes_size(font.0),
    point.x,
    point.y,
    color.to_int(),
  )
  @memory.keep(text)
}

///|
/// Render a QR-code.
pub fn draw_qr(
  text : Utf8View,
  point : Point,
  black : Color,
  white : Color,
) -> Unit {
  @ffi.draw_qr(
    @memory.bytesview_addr(text),
    @memory.bytesview_size(text),
    point.x,
    point.y,
    black.to_int(),
    white.to_int(),
  )
  @memory.keep(text)
}

///|
/// Render an image.
pub fn draw_image(image : Image, point : Point) -> Unit {
  @ffi.draw_image(
    @memory.fixedbytes_addr(image.0),
    @memory.fixedbytes_size(image.0),
    point.x,
    point.y,
  )
}

///|
/// Render a sub-image, meaning a part of an image.
///
/// Useful for sprite sheets.
pub fn draw_sub_image(sub_image : SubImage, point : Point) -> Unit {
  @ffi.draw_sub_image(
    @memory.fixedbytes_addr(sub_image.image.0),
    @memory.fixedbytes_size(sub_image.image.0),
    point.x,
    point.y,
    sub_image.point_x,
    sub_image.point_y,
    sub_image.size_w,
    sub_image.size_h,
  )
  sub_image.image |> @memory.keep
}

///|
/// Tile the given screen area with the provided sub-image.
pub fn draw_sub_tile(sub_image : SubImage, point : Point, size : Size) -> Unit {
  @ffi.draw_sub_tile(
    @memory.fixedbytes_addr(sub_image.image.0),
    @memory.fixedbytes_size(sub_image.image.0),
    point.x,
    point.y,
    size.w,
    size.h,
    sub_image.point_x,
    sub_image.point_y,
    sub_image.size_w,
    sub_image.size_h,
  )
  sub_image.image |> @memory.keep
}

///|
/// Fill the given area with the given 9-slice.
///
/// A 9-slice is used to tile an area with 9 sub-images: 4 corners,
/// 4 edges, and 1 middle segment. It is useful for speech bubbles
/// and other stylish boxes.
///
/// The whole image is the 9-slice. The sub-image is the center area of the 9-slice.
///
/// If the target area is bigger than the 9-slice segments,
/// all the segments (except corners) are repeated ("tiled")
/// without stretching or mirroring.
pub fn draw_nine_slice(
  sub_image : SubImage,
  point : Point,
  size : Size,
) -> Unit {
  @ffi.draw_nine_slice(
    @memory.fixedbytes_addr(sub_image.image.0),
    @memory.fixedbytes_size(sub_image.image.0),
    point.x,
    point.y,
    size.w,
    size.h,
    sub_image.point_x,
    sub_image.point_y,
    sub_image.size_w,
    sub_image.size_h,
  )
  sub_image.image |> @memory.keep
}

///|
/// Reference to the current image. Kept to make sure the image doesn't
/// get garbage collected.
let current_canvas : Ref[Image?] = Ref(None)

///|
/// Run the function with all drawing operations being executed on the canvas.
pub fn[R] with_canvas(c : Image, f : () -> R) -> R {
  set_canvas(c)
  let r = f()
  unset_canvas()
  r
}

///|
/// Set the target canvas for all subsequent drawing operations.
///
/// To draw to the screen again, call `unset_canvas`.
pub fn set_canvas(canvas : Image) -> Unit {
  current_canvas.val = Some(canvas)
  @ffi.set_canvas(
    @memory.fixedbytes_addr(canvas.0),
    @memory.fixedbytes_size(canvas.0),
  )
}

///|
/// Make all subsequent drawing operations target the screen instead of a canvas.
///
/// This reverts the change of `set_canvas`.
///
/// This may be called even if there's no current canvas set.
pub fn unset_canvas() -> Unit {
  current_canvas.val = None
  @ffi.unset_canvas()
}
