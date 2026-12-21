///|
/// A peer obtained either from `Peers` (`get_peers`) or from `get_me`.
pub trait AnyPeer {
  fn to_int(self : Self) -> Int32
}

///|
/// The peer representing the current device.
///
/// Can be compared to `Peer` or used to `get_settings`.
///
/// **IMPORTANT:** Using this type may cause state drift between device in multiplayer.
/// See [the docs](https://docs.fireflyzero.com/dev/net/) for more info.
#derive(Hash)
#valtype
struct Me {
  raw : Int32
}

///|
pub impl AnyPeer for Me with fn to_int(self : Me) -> Int32 {
  self.raw
}

///|
/// Check if the given `Peer` represents the current device.
pub fn Me::equal(self : Self, peer : Peer) -> Bool {
  self.raw == peer.raw
}

///|
/// Multi-player peer/player ID.
#derive(Eq, Compare, Hash)
#valtype
struct Peer {
  raw : Int32
}

///|
pub impl AnyPeer for Peer with fn to_int(self : Peer) -> Int32 {
  self.raw
}

///|
pub impl Debug for Peer with fn to_repr(self) -> Repr {
  match self.raw {
    0xFF => Repr::opaque_("Peer", Repr::literal("any"))
    _ => Repr::opaque_("Peer", Repr::integer(self.raw.to_string()))
  }
}

///|
/// Returns a `Peer` with a special ID that represents a combined input of all peers.
///
/// Useful for single-player games that don't have any special logic for multiplayer.
pub fn Peer::combined() -> Peer {
  Peer::{ raw: 0xFF, }
}

///|
/// `Peer` type default value, which is `Peer::combined`.
#inline
pub impl Default for Peer with fn default() -> Peer {
  Peer::combined()
}

///|
pub extend Peer with Default::{default}

///|
/// The map of peers online.
///
/// Can be obtained using `get_peers`.
#valtype
struct Peers {
  raw : UInt32
}

///|
/// Check if the given `Peer` is online.
pub fn Peers::contains(self : Peers, peer : Peer) -> Bool {
  ((self.raw >> peer.raw) & 1) != 0
}

///|
/// Get how many peers are online.
pub fn Peers::length(self : Peers) -> Int32 {
  self.raw.popcnt()
}

///|
pub fn Peers::to_fixed_array(self : Peers) -> FixedArray[Peer] {
  FixedArray::from_array(self.to_array())
}

///|
pub fn Peers::to_array(self : Peers) -> Array[Peer] {
  let res : Array[Peer] = Array()
  for peer in 0..<32 {
    let peer = Peer::{ raw: peer, }
    if self.contains(peer) {
      res.push(peer)
    }
  }
  res
}

///|
test "peer debug" {
  debug_inspect(
    Peer::{ raw: 0xff, },
    content=(
      #|<Peer: any>
    ),
  )
  debug_inspect(
    Peer::{ raw: 1, },
    content=(
      #|<Peer: 1>
    ),
  )
}

///|
test "peers to array" {
  debug_inspect(Peers::{ raw: 0b0000_0000, }.to_array(), content="[]")
  debug_inspect(
    Peers::{ raw: 0b0000_0001, }.to_array(),
    content=(
      #|[<Peer: 0>]
    ),
  )
  debug_inspect(
    Peers::{ raw: 0b0010_1101, }.to_array(),
    content=(
      #|[<Peer: 0>, <Peer: 2>, <Peer: 3>, <Peer: 5>]
    ),
  )
  debug_inspect(
    Peers::{ raw: 0b1111_1111, }.to_array(),
    content=(
      #|[
      #|  <Peer: 0>,
      #|  <Peer: 1>,
      #|  <Peer: 2>,
      #|  <Peer: 3>,
      #|  <Peer: 4>,
      #|  <Peer: 5>,
      #|  <Peer: 6>,
      #|  <Peer: 7>,
      #|]
    ),
  )
}

///|
/// Get the `Peer` representing the local device.
pub fn get_me() -> Me {
  Me::{ raw: @ffi.get_me(), }
}

///|
/// Get the list of peers that are currently online.
///
/// Includes the local device.
///
/// It can be used to detect if multiplayer is active:
/// if there is more than 1 peer, you're playing with friends.
pub fn get_peers() -> Peers {
  Peers::{ raw: @ffi.get_peers(), }
}

///|
/// Stash is a serialized binary state of the app that you want to persist
/// between app runs and to be available in multiplayer.
///
/// For single-player purposes, you can save data in a regular file
/// using [DumpFile]. File saved that way can be bigger (and you can create lots of them)
/// but it cannot be accessed in multiplayer.
///
/// It's your job to serialize data into a binary stash and later parse it.
/// Stash can be saved using [SaveStash] and later read using [LoadStash].
pub type Stash = FixedArray[Byte]

///|
/// Save the given stash.
///
/// When called, the stash for the given peer will be stored in RAM.
/// Calling `load_stash` for the same peer will return that stash.
/// On exit, the runtime will persist the stash in FS.
/// Next time the app starts, calling `load_stash` will restore the stash
/// saved earlier.
pub fn save_stash(peer : Peer, stash : Stash) -> Unit {
  @ffi.save_stash(
    peer.raw,
    @memory.fixedbytes_addr(stash),
    @memory.fixedbytes_size(stash),
  )
  @memory.keep(stash)
}

///|
/// Load stash saved earlier (in this or previous run) by `save_stash`.
///
/// The buffer should be big enough to fit the stash.
/// If it's not, the stash will be truncated.
/// If there is no stash or it's empty, nil is returned.
///
/// If the given buffer is nil, a new buffer will be allocated
/// big enough to fit the biggest allowed stash. At the moment, it is 80 bytes.
pub fn load_stash(peer : Peer, buf : Stash) -> ArrayView[Byte] {
  let size = @ffi.load_stash(
    peer.raw,
    @memory.fixedbytes_addr(buf),
    @memory.fixedbytes_size(buf),
  )
  buf[:size]
}
