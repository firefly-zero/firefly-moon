///|
struct Out {}

///|
pub impl Node for Out with fn id(_self) -> UInt32 {
  return 0
}

///|
pub extend Out with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// The output audio node. Mixes all inputs and plays them on the device's speaker.
pub let out : Out = Out::{ }

///|
/// A marker for a specific node type. See `Node::add_mix`.
struct Mix {
  id : UInt32
}

///|
pub impl Node for Mix with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Mix with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_all_for_one`.
struct AllForOne {
  id : UInt32
}

///|
pub impl Node for AllForOne with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend AllForOne with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_gain`.
struct Gain {
  id : UInt32
}

///|
pub impl Node for Gain with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Gain with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_loop`.
struct Loop {
  id : UInt32
}

///|
pub impl Node for Loop with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Loop with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_concat`.
struct Concat {
  id : UInt32
}

///|
pub impl Node for Concat with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Concat with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_pan`.
struct Pan {
  id : UInt32
}

///|
pub impl Node for Pan with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Pan with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_mute`.
struct Mute {
  id : UInt32
}

///|
pub impl Node for Mute with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Mute with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_pause`.
struct Pause {
  id : UInt32
}

///|
/// A marker for a specific node type. See `Node::add_peer`.
struct Peer {
  id : UInt32
}

///|
pub impl Node for Pause with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Pause with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_track_position`.
struct TrackPosition {
  id : UInt32
}

///|
pub impl Node for TrackPosition with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend TrackPosition with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_low_pass`.
struct LowPass {
  id : UInt32
}

///|
pub impl Node for LowPass with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend LowPass with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_high_pass`.
struct HighPass {
  id : UInt32
}

///|
pub impl Node for HighPass with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend HighPass with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_take_left`.
struct TakeLeft {
  id : UInt32
}

///|
pub impl Node for TakeLeft with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend TakeLeft with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_take_right`.
struct TakeRight {
  id : UInt32
}

///|
pub impl Node for TakeRight with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend TakeRight with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_swap`.
struct Swap {
  id : UInt32
}

///|
pub impl Node for Swap with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Swap with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// A marker for a specific node type. See `Node::add_clip`.
struct Clip {
  id : UInt32
}

///|
pub impl Node for Clip with fn id(self) -> UInt32 {
  return self.id
}

///|
pub extend Clip with Node::{
  id,
  add_sine,
  add_square,
  add_sawtooth,
  add_triangle,
  add_noise,
  add_empty,
  add_zero,
  add_file,
  add_mix,
  add_all_for_one,
  add_gain,
  add_loop,
  add_concat,
  add_pan,
  add_mute,
  add_pause,
  add_peer,
  add_track_position,
  add_low_pass,
  add_high_pass,
  add_take_left,
  add_take_right,
  add_swap,
  add_clip,
  reset,
  reset_all,
  clear,
}

///|
/// Modulate the gain level.
pub fn[Mod : Modulator] Gain::modulate(
  self : Gain,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the pan value (from 0. to 1.: 0. is only left, 1. is only right).
pub fn[Mod : Modulator] Pan::modulate(
  self : Pan,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the muted state.
///
/// Below 0.5 is muted, above is unmuted.
pub fn[Mod : Modulator] Mute::modulate(
  self : Mute,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the paused state.
///
/// Below 0.5 is paused, above is playing.
pub fn[Mod : Modulator] Pause::modulate(
  self : Pause,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the cut-off frequency.
pub fn[Mod : Modulator] LowPass::modulate(
  self : LowPass,
  low : Hz,
  high : Hz,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the cut-off frequency.
pub fn[Mod : Modulator] HighPass::modulate(
  self : HighPass,
  low : Hz,
  high : Hz,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the low cut amplitude and adjust the high amplitude to keep the gap.
///
/// In other words, the difference between low and high cut points will stay the same.
pub fn[Mod : Modulator] Clip::modulate_both(
  self : Clip,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 0, low, high)
}

///|
/// Modulate the low cut amplitude.
pub fn[Mod : Modulator] Clip::modulate_low(
  self : Clip,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 1, low, high)
}

///|
/// Modulate the high cut amplitude.
pub fn[Mod : Modulator] Clip::modulate_high(
  self : Clip,
  low : Float,
  high : Float,
  mod : Mod,
) -> Unit {
  mod.modulate(self.id(), 2, low, high)
}

///|
/// Set the gain level.
pub fn Gain::set(self : Gain, val : Float) -> Unit {
  @ffi.audio_set_param(self.id(), 0, val)
}

///|
/// Set the pan value (from 0. to 1.: 0. is only left, 1. is only right).
pub fn Pan::set(self : Pan, val : Float) -> Unit {
  @ffi.audio_set_param(self.id(), 0, val)
}

///|
pub fn Mute::mute(self : Mute) -> Unit {
  @ffi.audio_set_param(self.id(), 0, 0)
}

///|
pub fn Mute::unmute(self : Mute) -> Unit {
  @ffi.audio_set_param(self.id(), 0, 1)
}

///|
pub fn Pause::pause(self : Pause) -> Unit {
  @ffi.audio_set_param(self.id(), 0, 0)
}

///|
pub fn Pause::play(self : Pause) -> Unit {
  @ffi.audio_set_param(self.id(), 0, 1)
}

///|
/// Set the cut-off frequency.
pub fn LowPass::set(self : LowPass, val : Hz) -> Unit {
  @ffi.audio_set_param(self.id(), 0, val)
}

///|
/// Set the cut-off frequency.
pub fn HighPass::set(self : HighPass, val : Hz) -> Unit {
  @ffi.audio_set_param(self.id(), 0, val)
}

///|
/// Set the low cut amplitude and adjust the high amplitude to keep the gap.
///
/// In other words, the difference between low and high cut points will stay the same.
pub fn Clip::set_both(self : Clip, val : Float) -> Unit {
  @ffi.audio_set_param(self.id(), 0, val)
}

///|
/// Set the low cut amplitude.
pub fn Clip::set_low(self : Clip, val : Float) -> Unit {
  @ffi.audio_set_param(self.id(), 1, val)
}

///|
/// Set the high cut amplitude.
pub fn Clip::set_high(self : Clip, val : Float) -> Unit {
  @ffi.audio_set_param(self.id(), 2, val)
}
