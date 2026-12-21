# Rattle library API (generated)

Source: the `rattle/` folder of this repository. Public items per file; [contract] marks a `requires`/`ensures`.
11511 entries.

## access

### access/src/lib.rt
- `pub use core::mem::forget`
- `pub use core::option::Option`
- `pub use os::thread_local::`
- `pub type Lending<T> = Result<Lent<T>, bool>`
- macro `thread_local!`
- `pub struct LocalKey`
- `pub static SLOT: $crate::ThreadLocal<$type>`
- `impl $name::LocalKey`
- `pub fn replace(self, __new: $type) -> $type`
- macro `lent_local!`
- `pub struct __LocalKey`
- `pub static __SLOT: $crate::ThreadLocal<$type>`
- `impl $name::__LocalKey`

## alloc

### alloc/src/alloc/by_layout.rt
- `pub unsafe fn alloc<level l>(layout: Layout) -> *mut u8 logic l ghost shape:`
- `pub unsafe fn alloc_zeroed<level l>(layout: Layout) -> *mut u8 logic l ghost shape:`
- `pub unsafe fn dealloc<level l>(block: *mut u8, layout: Layout) logic l ghost shape:`
- `pub unsafe fn realloc(block: *mut u8, layout: Layout, size: usize) -> *mut u8 ghost shape:`
- `pub fn handle_alloc_error(_layout: Layout) -> ! spec` [contract]

### alloc/src/alloc/program.rt
- `pub use core::result::Result`
- `pub use global::`
- macro `global_allocator!`

### alloc/src/alloc/unproved.rt
- `impl<T> Box<T>`
- `pub fn new_uninit() -> Box<MaybeUninit<T>>`
- `pub fn new_zeroed() -> Box<MaybeUninit<T>>`
- `impl<T> Box<MaybeUninit<T>>`
- `pub unsafe fn assume_init(self) -> Box<T>`
- `pub fn write(mut room: Self, value: T) -> Box<T> where T: Drop,`

### alloc/src/alloc.rt
- `pub mod program`
- `pub use by_layout::`
- `pub use core::alloc::`
- `pub struct Global`
- `unsafe impl Allocator for Global`
- `pub fn out_of_memory() -> ! spec` [contract]
- `pub fn sum(count: usize, more: usize) -> usize` [contract]
- `pub const fn allocate<#[may_dangle] T>(count: usize) -> NonNull<T>` [contract]
- `pub fn allocate_zeroed<T>(count: usize) -> NonNull<T>` [contract]
- `pub const fn checked_size<#[may_dangle] T>(count: usize) -> usize` [contract]
- `pub const fn max_count<#[may_dangle] T>() -> usize spec` [contract]
- `pub unsafe fn deallocate<#[may_dangle] T>(start: NonNull<T>, count: usize)` [contract]
- `pub fn allocate_one<T>() -> NonNull<T>` [contract]
- `pub unsafe fn deallocate_one<#[may_dangle] T>(start: NonNull<T>)` [contract]
- `pub const fn allocate_bytes(size: usize, align: usize) -> *mut u8` [contract]
- `pub fn try_allocate_bytes<level l>(size: usize, align: usize) -> *mut u8 logic l specs.layouts.unless_null result (specs.layouts.block_of` [contract]
- `pub(crate) unsafe fn try_reallocate_bytes( block: *mut u8, size: usize, new_size: usize, align: usize, ) -> *mut u8 ghost prefix:`
- `pub unsafe fn deallocate_bytes(block: *mut u8, size: usize, align: usize)` [contract]
- `unsafe impl Owns for Ledger`
- `unsafe impl Sync for Ledger`

### alloc/src/boxed/slice.rt
- `pub struct BoxSlice<T>`
- `impl<T> Model for BoxSlice<T>`
- `impl<T> Vec<T>`
- `pub fn into_boxed_slice(mut self) -> BoxSlice<T>` [contract]
- `impl<T> BoxSlice<T>`
- `pub fn into_vec(mut self) -> Vec<T>` [contract]
- `pub fn as_ref(&self) -> &[T]` [contract]
- `pub fn as_mut(&mut self) -> &mut [T]` [contract]
- `impl<#[may_dangle] T> BoxSlice<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for BoxSlice<T>`
- `impl<T: Clone> Clone for BoxSlice<T>`
- `impl<T> AsSlice<T> for BoxSlice<T>`
- `impl<T> AsMutSlice<T> for BoxSlice<T>`
- `impl<T> DerefSlice for BoxSlice<T>`
- `impl<T> DerefSliceMut for BoxSlice<T>`
- `impl<'a, T> ToTarget for &'a BoxSlice<T>`
- `impl<'a, T> ToTarget for &'a mut BoxSlice<T>`
- `impl<T: PartialEq> PartialEq for BoxSlice<T>`
- `impl<T: Eq> Eq for BoxSlice<T>`
- `impl<T: PartialOrd> PartialOrd for BoxSlice<T>`
- `impl<T: Ord> Ord for BoxSlice<T>`
- `impl<T: Hash> Hash for BoxSlice<T>`
- `impl<T> Default for BoxSlice<T>`
- `impl<T> From<Vec<T>> for BoxSlice<T>`
- `impl<'a, T: Clone> From<&'a [T]> for BoxSlice<T>`
- `impl<T, const N: usize> From<[T`
- `impl<T, const N: usize> FromArray<Box<[T`
- `pub(super) fn in_same_block<T, const N: usize>(boxed: Box<[T`
- `impl<T> From<BoxSlice<T>> for Vec<T>`
- `impl<T> FromIterator<T> for BoxSlice<T>`
- `impl<T> IntoIterator for BoxSlice<T>`
- `impl<'a, T> IntoIterator for &'a BoxSlice<T>`
- `impl<'a, T> IntoIterator for &'a mut BoxSlice<T>`

### alloc/src/boxed/text.rt
- `pub struct BoxStr`
- `impl BoxStr`
- `pub unsafe fn from_utf8_unchecked(bytes: BoxSlice<u8>) -> BoxStr` [contract]
- `pub fn into_boxed_bytes(self) -> BoxSlice<u8>` [contract]
- `pub fn as_ref(&self) -> &str` [contract]
- `impl Clone for BoxStr`
- `impl Default for BoxStr`
- `impl AsStr for BoxStr`
- `impl DerefStr for BoxStr`
- `impl<'a> ToTarget for &'a BoxStr`
- `impl Model for BoxStr`
- `impl PartialEq for BoxStr`
- `impl Eq for BoxStr`
- `impl Hash for BoxStr`
- `impl PartialOrd for BoxStr`
- `impl Ord for BoxStr`
- `impl From<&str> for BoxStr`
- `impl From<BoxStr> for BoxSlice<u8>`

### alloc/src/boxed.rt
- `pub use slice::BoxSlice`
- `pub use text::BoxStr`
- `pub struct Box<T, A: Allocator = Global>(NonNull<T>, A)`
- `unsafe impl<T, A: Allocator> Owns for Box<T, A>`
- `unsafe impl<T: Send, A: Allocator + Send> Send for Box<T, A>`
- `unsafe impl<T: Sync, A: Allocator + Sync> Sync for Box<T, A>`
- `impl<T> Box<T>`
- `pub fn new(value: T) -> Box<T>` [contract]
- `pub fn into_raw(boxed: Box<T>) -> *mut T where T: Drop, total_if` [contract]
- `pub unsafe fn into_raw_linear(boxed: Box<T>) -> *mut T` [contract]
- `pub unsafe fn from_raw(place: *mut T) -> Box<T> ghost model:`
- `impl<T, A: Allocator> Box<T, A>`
- `pub fn new_in(value: T, alloc: A) -> Box<T, A> where A: Drop,` [contract]
- `pub fn try_new_in(value: T, alloc: A) -> Result<Box<T, A>, T> where A: Drop,` [contract]
- `pub fn leak<'a>(boxed: Box<T, A>) -> &'a mut T where A: 'a, T: Drop, total_if` [contract]
- `pub fn into_inner(boxed: Box<T, A>) -> T where A: Drop,` [contract]
- `pub fn as_ref<'a>(&'a self) -> &'a T where A: 'a,` [contract]
- `pub fn as_mut<'a>(&'a mut self) -> &'a mut T where A: 'a,` [contract]
- `impl<T> AsRef<T> for Box<T>`
- `impl<T> AsMut<T> for Box<T>`
- `impl<T, A: Allocator> Deref for Box<T, A>`
- `impl<T, A: Allocator> DerefMut for Box<T, A>`
- `impl<T, A: Allocator + Drop> DerefMove for Box<T, A>`
- `impl<'a, T> ToTarget for &'a Box<T>`
- `impl<'a, T> ToTarget for &'a mut Box<T>`
- `impl<T: Default> Default for Box<T>`
- `impl<T> From<T> for Box<T>`
- `impl<T: Hash, A: Allocator> Hash for Box<T, A>`
- `impl<T: Clone> Clone for Box<T>`
- `unsafe impl<level m, #[may_dangle] T: Drop<m>, A: Allocator + Drop> Drop<m> for Box<T, A>`
- `impl<T: PartialEq, A: Allocator> PartialEq for Box<T, A>`
- `impl<T: Eq, A: Allocator> Eq for Box<T, A>`
- `impl<T: PartialOrd, A: Allocator> PartialOrd for Box<T, A>`
- `impl<T: Ord, A: Allocator> Ord for Box<T, A>`
- `impl<Arguments, R, F: Fn<Arguments, Output = R>> Fn<Arguments> for Box<F>`
- `impl<Arguments, R, F: FnMut<Arguments, Output = R>> FnMut<Arguments> for Box<F>`
- `impl<Arguments, R, F: FnOnce<Arguments, Output = R>> FnOnce<Arguments> for Box<F>`
- `impl<'a, T, const N: usize> IntoIterator for &'a Box<[T`
- `impl<'a, T, const N: usize> IntoIterator for &'a mut Box<[T`
- `impl<T, const N: usize> IntoIterator for Box<[T`
- `impl<T, I: Iterator<Item = T>, A: Allocator> Iterator for Box<I, A>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator, A: Allocator> DoubleEndedIterator for Box< I, A, >`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator, A: Allocator> ExactSizeIterator for Box<I, A>`

### alloc/src/intrinsics.rt
- `pub fn size_of<T>() -> usize`
- `pub fn align_of<T>() -> usize`
- `pub unsafe fn retype<From, To>(value: From) -> To`
- `pub fn forget<T>(value: T)`
- `pub fn addr<T>(pointer: *const T) -> usize`
- `pub unsafe fn load<T>(source: *const T) -> T`
- `pub unsafe fn store<T>(target: *mut T, value: T)`
- `pub unsafe fn drop_in_place<level m, T: Drop<m>>(target: *mut T)`
- `pub fn with_addr<T>(pointer: *const T, address: usize) -> *mut T`
- `pub fn heap_overflow() -> !`
- `pub unsafe fn drop_from(table: NonNull<()>, target: NonNull<u8>)`
- `pub unsafe fn size_from(table: NonNull<()>) -> usize`
- `pub unsafe fn align_from(table: NonNull<()>) -> usize`

### alloc/src/lang/rust/equality.rt
- `impl<T: LoosePartialEq<U>, U, A: Allocator, B: Allocator> LoosePartialEq<Vec<U, B>> for Vec<T, A>`
- `impl<T: LoosePartialEq<U>, U, A: Allocator, const N: usize> LoosePartialEq<[U`
- `impl<'b, T: LoosePartialEq<U>, U, A: Allocator, const N: usize> LoosePartialEq<&'b [U`
- `impl<'b, T: LoosePartialEq<U>, U, A: Allocator> LoosePartialEq<&'b [U]> for Vec<T, A>`
- `impl<T: LoosePartialEq<U>, U, A: Allocator> LoosePartialEq<Vec<U, A>> for &[T]`

### alloc/src/lang/rust.rt
- `impl<T: Drop, A: Allocator> Vec<T, A>`
- `pub fn dedup(&mut self) where T: LoosePartialEq,`
- `pub fn dedup_by_key<K, F>(&mut self, mut key_of: F) where K: LoosePartialEq + Drop, F: FnMut(&mut T) -> K + Unconditional + Drop,`

### alloc/src/lang.rt
- `pub(crate) mod rust`

### alloc/src/lib.rt
- `pub mod alloc`
- `pub mod boxed`
- `pub mod object`
- `pub mod pin`
- `pub mod slot`
- `pub mod vec`
- `pub use vec::gap::Gap`
- `pub use vec::removing::retained`

### alloc/src/object/calls.rt
- macro `calls!`
- `impl<'a, A, R> Fn<A> for Box<dyn Fn<A, Output = R> + Unconditional + Drop $(+ $marker)* + 'a>`
- `impl<'a, A, R> FnMut<A> for Box<dyn FnMut<A, Output = R> + Unconditional + Drop $(+ $marker)* + 'a>`
- `impl<'a, A, R> FnOnce<A> for Box<dyn FnOnce<A, Output = R> + Unconditional + Drop $(+ $marker)* + 'a>`

### alloc/src/object/iterators.rt
- `impl<D: DynIterator> Iterator for BoxDyn<D>`
- `impl<T, D: DynIterator<Item = T> + DynDoubleEndedIterator<Item = T>> DoubleEndedIterator for BoxDyn<D>`
- `impl<T, D: DynIterator<Item = T> + DynExactSizeIterator> ExactSizeIterator for BoxDyn<D>`

### alloc/src/object/unproved.rt
- `pub unsafe fn into_parts<D>(boxed: BoxDyn<D>) -> (NonNull<u8>, NonNull<()>)`
- macro `downcast!`
- `impl<'b> Box<dyn Any $(+ $bound)* + 'b>`
- `pub fn downcast<T: Any>(self) -> Result<Box<T>, Self>`

### alloc/src/object.rt
- `pub use core::object::tail`
- `pub use core::object::`
- `pub use unproved::into_parts`
- `pub struct BoxDyn<D>`
- `unsafe impl<D> Owns for BoxDyn<D>`
- `unsafe impl<D: Send> Send for BoxDyn<D>`
- `unsafe impl<D: Sync> Sync for BoxDyn<D>`
- `impl<D> BoxDyn<D>`
- `pub fn as_ref(&self) -> RefDyn<'_, D>` [contract]
- `pub fn as_mut(&mut self) -> MutDyn<'_, D>` [contract]
- `impl<T, D> FromSized<Box<T>> for BoxDyn<D>`
- `impl<level m, D: DynDrop<m>> Drop<m> for BoxDyn<D>`
- `pub unsafe fn free(data: NonNull<u8>, table: NonNull<()>) spec rows`

### alloc/src/pin/futures.rt
- `impl<D: DynFuture> Future for PinBoxDyn<D> where PinBoxDyn<D>: Drop,`

### alloc/src/pin/object.rt
- `pub struct PinBoxDyn<D>`
- `unsafe impl<D> Owns for PinBoxDyn<D>`
- `unsafe impl<D: Send> Send for PinBoxDyn<D>`
- `unsafe impl<D: Sync> Sync for PinBoxDyn<D>`
- `impl<D> Unpin for PinBoxDyn<D>`
- `impl<D> PinBoxDyn<D>`
- `pub fn as_mut(&mut self) -> PinDyn<'_, D>` [contract]
- `impl<T, D> FromSized<PinBox<T>> for PinBoxDyn<D>`
- `impl<level m, D: DynDrop<m>> Drop<m> for PinBoxDyn<D>`

### alloc/src/pin.rt
- `pub use core::pin_temporary as pin`
- `pub use object::PinBoxDyn`
- `pub type Pin<P: Pinnable> = <P as Pinnable>::Pinned`
- `pub trait Pinnable`
- `pub trait ToUnpin: Pinnable`
- `impl<'a, T: Unpin> ToUnpin for &'a mut T`
- `impl<'a, T: Unpin> ToUnpin for &'a T`
- `impl<'a, T: Unpin> ToUnpin for &'a mut [T]`
- `impl<'a, T: Unpin> ToUnpin for &'a [T]`
- `impl<T: Unpin> ToUnpin for Box<T>`
- `impl<'a, T> Pinnable for &'a mut T`
- `impl<'a, T> Pinnable for &'a T`
- `impl<'a, T> Pinnable for &'a mut [T]`
- `impl<'a, T> Pinnable for &'a [T]`
- `impl<'a, D> Pinnable for MutDyn<'a, D>`
- `impl<T> Pinnable for Box<T>`
- `impl<D> Pinnable for BoxDyn<D>`
- `pub struct PinBox<T>(NonNull<T>)`
- `unsafe impl<T> Owns for PinBox<T>`
- `unsafe impl<T: Send> Send for PinBox<T>`
- `unsafe impl<T: Sync> Sync for PinBox<T>`
- `impl<T> Unpin for PinBox<T>`
- `impl<T> Box<T>`
- `pub fn pin(value: T) -> PinBox<T>` [contract]
- `pub fn into_pin(boxed: Box<T>) -> PinBox<T>` [contract]
- `impl<T> From<Box<T>> for PinBox<T>`
- `impl<T> PinBox<T>`
- `pub fn as_mut(&mut self) -> &pin mut T` [contract]
- `pub fn set(&mut self, value: T) where T: Drop,` [contract]
- `pub unsafe fn into_raw(boxed: PinBox<T>) -> *mut T` [contract]
- `pub unsafe fn from_raw(place: *mut T) -> PinBox<T> ghost model:`
- `impl<T: Clone> Clone for PinBox<T>`
- `impl<T: Default> Default for PinBox<T>`
- `impl<T> Deref for PinBox<T>`
- `impl<level m, T: Drop<m>> Drop<m> for PinBox<T>`
- `impl<F: Future + Unpin + Drop> Future for Box<F>`
- `impl<F: Future + Drop> Future for PinBox<F>`

### alloc/src/slot.rt
- `pub use core::slot::`
- `pub use crate::vec::block::Slots`

### alloc/src/vec/block.rt
- `pub struct Slots<T>`
- `unsafe impl<T> Owns for Slots<T>`
- `unsafe impl<T: Send> Send for Slots<T>`
- `unsafe impl<T: Sync> Sync for Slots<T>`
- `unsafe impl<#[may_dangle] T> Drop for Slots<T>`
- `impl<T> Slots<T>`
- `pub fn try_with_capacity(capacity: usize) -> Result<Slots<T>, AllocError>` [contract]
- `pub fn try_grow(&mut self, capacity: usize) -> Result<(), AllocError> elim result [ | Ok _ ↦ self.new ≡ self.old ++ specs.slot.vacant (capacity - length self.old) | Err _ ↦ self.new ≡ self.old ] }` [contract]
- `pub fn from_vec(values: Vec<T>) -> Slots<T> result ≡ specs.slot.filled values ++ specs.slot.vacant (length result - length values) }` [contract]
- `pub fn as_slice(&self) -> &[Slot<T>]` [contract]
- `pub fn put(&mut self, index: usize, value: T)` [contract]
- `pub fn at(&self, index: usize) -> &T` [contract]
- `pub fn at_mut(&mut self, index: usize) -> &mut T` [contract]
- `impl<#[may_dangle] T> Slots<T>`
- `pub const fn new() -> Slots<T>` [contract]
- `pub const fn with_capacity(capacity: usize) -> Slots<T>` [contract]
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn into_vec(self, len: usize) -> Vec<T>` [contract]
- `pub fn vacated(self) -> Slots<T>` [contract]
- `pub fn take(&mut self, index: usize) -> T` [contract]
- `pub fn as_mut_slice(&mut self) -> &mut [Slot<T>]` [contract]

### alloc/src/vec/bounds.rt
- `impl<T> Index<usize> for Vec<T>`
- `impl<T> IndexMut<usize> for Vec<T>`
- `impl<'a, T> ToTarget for &'a Vec<T>`
- `impl<'a, T> ToTarget for &'a mut Vec<T>`

### alloc/src/vec/buffer.rt
- `pub(super) const fn dangling_address<level l, #[may_dangle] T>() -> usize logic l spec` [contract]
- `pub(super) fn allocate_in<T, A: Allocator>(alloc: &A, count: usize) -> Result<NonNull<T>, AllocError> specs.allocator.if_ok result-mir λ p. [ specs.vec.buffer A-Allocator.heap A-Allocator.Extra T-name A-name alloc-model p count [] ] } spec` [contract]
- `pub(super) unsafe fn deallocate_in<#[may_dangle] T, A: Allocator>(alloc: &A, buffer: NonNull<T>, capacity: usize) spec` [contract]
- `pub(super) unsafe fn reallocate_at<T, A: Allocator>( place: *mut A, old: NonNull<T>, old_capacity: usize, capacity: usize, ) -> Result<NonNull<T>, AllocError> ghost alloc:`
- `pub(super) unsafe fn grow_to<#[may_dangle] T, A: Allocator>( place: *mut A, old: NonNull<T>, old_capacity: usize, capacity: usize, ) -> NonNull<T> ghost alloc:`
- `pub(super) unsafe fn make_room<#[may_dangle] T, A: Allocator>(header: *mut Header<T>, place: *mut A, additional: usize) ghost alloc:`
- `pub(super) fn doubled(len: usize, size: usize) -> usize spec` [contract]
- `pub(super) fn least_capacity(size: usize) -> usize spec` [contract]

### alloc/src/vec/copying.rt
- `impl Vec<u8>`
- `pub fn extend_from_bytes(&mut self, bytes: &[u8])` [contract]
- `impl<T: Copy> Vec<T>`
- `pub fn extend_from_copies(&mut self, values: &[T])` [contract]
- `pub fn extend_repeating(&mut self, values: &[T], count: usize)` [contract]
- `pub fn extend_with_copies(&mut self, value: T, count: usize)` [contract]
- `pub fn resize_with_copies(&mut self, len: usize, value: T)` [contract]
- `pub fn extend_from_own<T: Copy>(items: &mut Vec<T>, start: usize, end: usize)` [contract]

### alloc/src/vec/drain.rt
- `impl<T: Drop> Vec<T>`
- `pub fn drain<R: RangeBounds<usize> + Drop>(&mut self, range: R) -> Drain<'_, T> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. (result.left ≡ specs.slice.between self.old start end) × (result.others ≡ take start self.old ++ drop end self.old) } panics_only_if` [contract]
- `impl<T> Vec<T>`
- `pub(super) fn open<R: RangeBounds<usize> + Drop>(&mut self, range: R) -> Gap<T> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. result ≡ specs.runs.cut self.old start end } panics_only_if` [contract]
- `impl<T> Gap<T>`
- `pub(super) fn take_closed(&mut self) -> Vec<T>` [contract]
- `pub struct Drain<'a, T>`
- `impl<'a, T> Model for Drain<'a, T>`
- `impl<T> Drain<'_, T>`
- `pub fn as_slice(&self) -> &[T]` [contract]
- `impl<'a, level l, T: Drop<l>> Drop<l> for Drain<'a, T> logic l`
- `impl<T> Iterator for Drain<'_, T>`
- `impl<T> FusedIterator for Drain<'_, T>`
- `impl<T> DoubleEndedIterator for Drain<'_, T>`
- `impl<T> ExactSizeIterator for Drain<'_, T>`

### alloc/src/vec/editing.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn try_push(&mut self, value: T) -> Result<(), T> ((result ≡ Ok tt) × (self.new ≡ self.old ++ [ value ])) ⊎ ((result ≡ Err value) × (self.new ≡ self.old)) } spec` [contract]
- `pub fn push_mut<'a>(&'a mut self, value: T) -> &'a mut T where A: 'a,` [contract]
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError> spec` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `pub fn pop(&mut self) -> Option<T> spec` [contract]
- `pub fn insert(&mut self, index: usize, value: T) panics_only_if` [contract]
- `pub fn remove(&mut self, index: usize) -> T total_if` [contract]
- `pub fn swap_remove(&mut self, index: usize) -> T total_if` [contract]
- `pub fn split_off(&mut self, start: usize) -> Vec<T, A> where A: Copy, panics_only_if` [contract]
- `pub fn append(&mut self, other: &mut Vec<T, A>)` [contract]
- `pub unsafe fn move_tail(&mut self, start: usize, target: &mut Vec<T, A>)` [contract]
- `pub fn clear(&mut self) where T: Drop,` [contract]
- `pub fn resize_with<F: FnMut() -> T + Unconditional + Drop>(&mut self, len: usize, mut make: F) where T: Drop, (made : List T) × specs.vec.Makes F-FnMut.post make made × (self.new ≡ take len self.old ++ made) }` [contract]
- `pub fn extend_from_slice(&mut self, other: &[T]) where T: Clone, total_if` [contract]
- `pub fn resize(&mut self, len: usize, value: T) where T: Clone + Drop, specs.clone.Appends (specs.clone.or_itself T-Clone.is_clone) (take len self.old) (specs.vec.replicate (len - length self.old) value) self.new }` [contract]
- `pub(super) fn filled<T: Clone + Drop, A: Allocator>(elements: Vec<T, A>, count: usize, value: T) -> Vec<T, A>` [contract]
- `pub(super) fn fill<T: Clone + Drop>(slots: &mut [Slot<T>], value: T) (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones (specs.clone.or_itself T-Clone.is_clone) (specs.vec.replicate (length slots.old) value) made }` [contract]

### alloc/src/vec/extending.rt
- `pub trait Takes<X, T>`
- `impl<T, A: Allocator> Takes<T, T> for Vec<T, A>`
- `impl<'a, T: Copy + 'a, A: Allocator> Takes<&'a T, T> for Vec<T, A>`
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn extend<I>(&mut self, items: I) where I: IntoIterator + Drop, I::IntoIter: Drop, Vec<T, A>: Takes<I::Item, T>, (made : I-IntoIter) × I-IntoIterator.into_iter_gives items made × specs.lists.Extends I-IntoIter-Iterator.next_gives Vec-Takes.element made self.old self.new } total_if` [contract]
- `impl<'a, T: Copy + 'a, A: Allocator> Extend<&'a T> for Vec<T, A>`

### alloc/src/vec/fallible.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn try_extend_from_copies(&mut self, values: &[T]) -> Result<(), AllocError> where T: Copy,` [contract]
- `pub fn try_extend_from_slice(&mut self, other: &[T]) -> Result<(), AllocError> where T: Clone,` [contract]
- `pub fn try_resize(&mut self, len: usize, value: T) -> Result<(), AllocError> where T: Clone + Drop, result ≡ Ok tt → specs.clone.Appends (specs.clone.or_itself T-Clone.is_clone) (take len self.old) (specs.vec.replicate (len - length self.old) value) self.new }` [contract]
- `pub fn try_insert(&mut self, index: usize, value: T) -> Result<(), T> ((result ≡ Ok tt) × (self.new ≡ take index self.old ++ value ∷ drop index self.old)) ⊎ ((result ≡ Err value) × (self.new ≡ self.old)) } panics_only_if` [contract]

### alloc/src/vec/gap.rt
- `pub struct Gap<T, A: Allocator = Global>`
- `impl<T, A: Allocator> Model for Gap<T, A>`
- `impl<T, A: Allocator> Gap<T, A>`
- `pub(super) fn new(elements: Vec<T, A>, start: usize, end: usize) -> Gap<T, A>` [contract]
- `pub fn whole(elements: Vec<T, A>) -> Gap<T, A>` [contract]
- `pub(super) fn tight(elements: Vec<T, A>) -> Gap<T, A>` [contract]
- `pub fn close(self) -> Vec<T, A>` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub(super) fn kept(&self) -> usize` [contract]
- `pub(super) fn is_tight(&self) -> bool` [contract]
- `pub fn middle(&self) -> &[T]` [contract]
- `pub(super) fn first(&self) -> &T` [contract]
- `pub(super) fn last_kept(&self) -> &T` [contract]
- `pub fn first_mut(&mut self) -> &mut T` [contract]
- `pub(super) fn neighbors_mut(&mut self) -> (&mut T, &mut T)` [contract]
- `pub(super) fn take_first(&mut self) -> T` [contract]
- `pub(super) fn take_last(&mut self) -> T` [contract]
- `pub fn drop_first(&mut self) where T: Drop,` [contract]
- `pub(super) fn drop_middle(&mut self) where T: Drop,` [contract]
- `pub(super) fn push(&mut self, value: T)` [contract]
- `pub fn keep_first(&mut self)` [contract]
- `pub(super) fn move_first(&mut self)` [contract]
- `pub(super) fn pass_first(&mut self)` [contract]
- `pub(super) fn settle_first(&mut self, is_kept: bool) where T: Drop, self.new.front ≡ cond is_kept (self.old.front ++ take 1 self.old.middle) self.old.front }` [contract]
- `pub(super) fn widen(&mut self, count: usize)` [contract]
- `pub(super) fn run<T>(slots: &[Slot<T>], start: usize, end: usize) -> &[T]` [contract]
- `pub(super) fn drop_run<#[may_dangle] T: Drop>(slots: &mut [Slot<T>], mut start: usize, end: usize) total_if` [contract]
- `pub(super) fn first_values<T, A: Allocator>(mut slots: Vec<Slot<T>, A>, len: usize) -> Vec<T, A>` [contract]
- `pub(super) fn replace_with<T, F: FnOnce(T) -> T>(place: &mut T, work: F) total_if` [contract]

### alloc/src/vec/growing.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn reserve_exact(&mut self, additional: usize)` [contract]
- `pub fn try_reserve_exact(&mut self, additional: usize) -> Result<(), AllocError>` [contract]
- `pub fn shrink_to(&mut self, capacity: usize)` [contract]
- `pub fn insert_mut<'a>(&'a mut self, index: usize, value: T) -> &'a mut T where A: 'a, panics_only_if` [contract]
- `pub fn extend_from_within<R: RangeBounds<usize> + Drop>(&mut self, source: R) where T: Clone, specs.bound.Picks (R-RangeBounds.starts_at source) (R-RangeBounds.ends_at source) (length self.old) λ start end. specs.clone.Appends T-Clone.is_clone self.old (specs.slice.between self.old start end) self.new } panics_only_if` [contract]
- `impl<T> Vec<T>`
- `pub fn leak<'a>(self) -> &'a mut [T] where T: Drop,` [contract]
- `impl<T: Drop, const N: usize> Vec<[T`
- `pub fn into_flattened(self) -> Vec<T> panics_only_if`

### alloc/src/vec/into_iter.rt
- `pub struct IntoIter<T, A: Allocator = Global>`
- `impl<T, A: Allocator> Model for IntoIter<T, A>`
- `impl<T, A: Allocator> IntoIter<T, A>`
- `pub(super) fn new(elements: Vec<T, A>) -> IntoIter<T, A>` [contract]
- `pub fn as_slice(&self) -> &[T]` [contract]
- `pub fn as_mut_slice(&mut self) -> &mut [T]` [contract]
- `impl<T: Clone, A: Allocator + Copy> Clone for IntoIter<T, A>`
- `impl<T> Default for IntoIter<T>`
- `unsafe impl<#[may_dangle] T: Drop, A: Allocator + Drop> Drop for IntoIter<T, A>`
- `impl<T, A: Allocator> Iterator for IntoIter<T, A>`
- `impl<T, A: Allocator> FusedIterator for IntoIter<T, A>`
- `impl<T, A: Allocator> DoubleEndedIterator for IntoIter<T, A>`
- `impl<T, A: Allocator> ExactSizeIterator for IntoIter<T, A>`

### alloc/src/vec/literal.rt
- `pub trait Literal: Copy`
- macro `zeroed!`
- `impl Literal for $T`
- macro `floats!`
- `impl Literal for $T`
- `impl Literal for MaybeNan<f32>`
- `impl Literal for MaybeNan<f64>`
- `impl Literal for char`
- `impl Literal for &str`
- `impl<T> Literal for &T`
- `impl<T> Literal for &[T]`
- `impl<T> Literal for *const T`
- `impl<D> Literal for RefDyn<'_, D>`

### alloc/src/vec/raw_parts.rt
- `impl<T> Vec<T>`
- `pub unsafe fn from_raw_parts(buffer: *mut T, len: usize, capacity: usize) -> Vec<T> ghost models:`
- `impl<T, A: Allocator> Vec<T, A>`
- `pub unsafe fn set_len(&mut self, len: usize) total_if` [contract]

### alloc/src/vec/removing.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn pop_if<F>(&mut self, is_chosen: F) -> Option<T> where F: FnOnce(&mut T) -> bool + Unconditional + Drop, (test : T → Bool) → specs.vec.Tests (F-FnOnce.post is_chosen) test → specs.vec.PopsIf test self.old result self.new }` [contract]
- `pub fn retain<F: FnMut(&T) -> bool + Unconditional + Drop>(&mut self, keep: F) where T: Drop,` [contract]
- `pub fn retain_mut<F: FnMut(&mut T) -> bool + Unconditional + Drop>(&mut self, keep: F) where T: Drop,` [contract]
- `pub fn dedup(&mut self) where T: PartialEq + Drop,` [contract]
- `pub fn dedup_by_key<K, F>(&mut self, mut key_of: F) where T: Drop, K: PartialEq + Drop, F: FnMut(&mut T) -> K + Unconditional + Drop,` [contract]
- `pub fn dedup_by<F>(&mut self, is_same: F) where T: Drop, F: FnMut(&mut T, &mut T) -> bool + Unconditional + Drop,` [contract]
- `pub fn retained<T: Drop, A: Allocator, F>(elements: Vec<T, A>, mut keep: F) -> (Vec<T, A>, usize) where F: FnMut(&T) -> bool + Unconditional + Drop,` [contract]

### alloc/src/vec/replacing.rt
- `impl<T: Drop> Vec<T>`
- `pub fn splice<R, I>(&mut self, range: R, replacement: I) -> Splicing<'_, T, I::IntoIter> where R: RangeBounds<usize> + Drop, I: IntoIterator<Item = T>, specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. (result.left ≡ specs.slice.between self.old start end) × (result.front ≡ take start self.old) × (result.tail ≡ drop end self.old) } panics_only_if` [contract]
- `pub fn extract_if<F, R>(&mut self, range: R, is_chosen: F) -> ExtractIf<'_, T, F> where F: FnMut(&mut T) -> bool, R: RangeBounds<usize> + Drop, specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. (result.range.kept ≡ take start self.old) × (result.range.rest ≡ specs.slice.between self.old start end) × (result.tail ≡ drop end self.old) } panics_only_if` [contract]
- `pub type Splice<'a, I: Iterator> = Splicing<'a, I::Item, I>`
- `pub struct Splicing<'a, T, I>`
- `impl<'a, T, I> Model for Splicing<'a, T, I>`
- `impl<'a, T: Drop, I: Iterator<Item = T> + Drop> Drop for Splicing<'a, T, I>`
- `impl<'a, T, I> Iterator for Splicing<'a, T, I>`
- `impl<'a, T, I> FusedIterator for Splicing<'a, T, I>`
- `impl<'a, T, I> DoubleEndedIterator for Splicing<'a, T, I>`
- `impl<'a, T, I> ExactSizeIterator for Splicing<'a, T, I>`
- `pub struct ExtractIf<'a, T, F>`
- `impl<'a, T, F> Model for ExtractIf<'a, T, F>`
- `impl<'a, level l, T: Drop<l>, F: Drop<l>> Drop<l> for ExtractIf<'a, T, F> logic l`
- `impl<'a, T, F: FnMut(&mut T) -> bool + Unconditional> Iterator for ExtractIf<'a, T, F>`

### alloc/src/vec/shifting.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub(super) fn insert_at(&mut self, index: usize, value: T)` [contract]
- `pub(super) fn remove_at(&mut self, index: usize) -> T total_if` [contract]
- `pub(super) fn move_tail_to(&mut self, start: usize, target: &mut Vec<T, A>)` [contract]
- `pub(super) fn copy_in(&mut self, values: &[T], count: usize) where T: Copy,` [contract]

### alloc/src/vec/slots.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub(crate) fn into_slots(self) -> Vec<Slot<T>, A> total_if` [contract]
- `impl<T, A: Allocator> Vec<Slot<T>, A>`
- `pub(crate) fn into_values(self) -> Vec<T, A> total_if` [contract]
- `pub(crate) fn add_slots(&mut self, count: usize)` [contract]
- `impl<#[may_dangle] T, A: Allocator> Vec<Slot<T>, A>`
- `pub(crate) fn set_slot_count(&mut self, count: usize) total_if` [contract]

### alloc/src/vec/unproved.rt
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn spare_capacity_mut(&mut self) -> &mut [MaybeUninit<T>]`

### alloc/src/vec/zeroed.rt
- `pub trait Zeroable`
- `impl<T: Zeroable> Vec<T>`
- `pub fn zeroed(len: usize) -> Vec<T>` [contract]
- `impl<T> Vec<T>`
- `pub unsafe fn one_zeroed() -> Vec<T> ghost model:`
- `impl Zeroable for bool`
- `impl Zeroable for u8`
- `impl Zeroable for u16`
- `impl Zeroable for u32`
- `impl Zeroable for u64`
- `impl Zeroable for usize`
- `impl Zeroable for u128`
- `impl Zeroable for i8`
- `impl Zeroable for i16`
- `impl Zeroable for i32`
- `impl Zeroable for i64`
- `impl Zeroable for i128`
- `impl Zeroable for isize`
- `impl Zeroable for f32`
- `impl Zeroable for f64`

### alloc/src/vec.rt
- `pub(crate) mod block`
- `pub(crate) mod gap`
- `pub(crate) mod removing`
- `pub use copying::extend_from_own`
- `pub use drain::Drain`
- `pub use into_iter::IntoIter`
- `pub use replacing::`
- `pub use literal::Literal`
- `pub use zeroed::Zeroable`
- `pub struct Vec<T, A: Allocator = Global>`
- `impl<T> Copy for Header<T>`
- `impl<T> Clone for Header<T>`
- `unsafe impl<T, A: Allocator> Owns for Vec<T, A>`
- `unsafe impl<T: Send, A: Allocator + Send> Send for Vec<T, A>`
- `unsafe impl<T: Sync, A: Allocator + Sync> Sync for Vec<T, A>`
- `impl<T> Vec<T>`
- `pub const fn new() -> Vec<T>` [contract]
- `pub const fn with_capacity(capacity: usize) -> Vec<T>` [contract]
- `pub unsafe fn from_parts(buffer: NonNull<T>, len: usize, capacity: usize) -> Vec<T> ghost models:`
- `pub unsafe fn into_parts(self) -> (NonNull<T>, usize, usize)` [contract]
- `impl<T, A: Allocator> Vec<T, A>`
- `pub fn new_in(alloc: A) -> Vec<T, A>` [contract]
- `pub fn with_capacity_in(capacity: usize, alloc: A) -> Vec<T, A>` [contract]
- `pub fn allocator(&self) -> &A`
- `pub fn is_empty(&self) -> bool spec` [contract]
- `pub fn capacity(&self) -> usize spec` [contract]
- `pub fn as_slice<'a>(&'a self) -> &'a [T] where A: 'a, spec` [contract]
- `pub fn push(&mut self, value: T) spec` [contract]
- `pub fn push_within_capacity(&mut self, value: T) -> Result<(), T> ((result ≡ Ok tt) × (self.new ≡ self.old ++ [ value ])) ⊎ ((result ≡ Err value) × (self.new ≡ self.old)) } total_if` [contract]
- `pub unsafe fn remove_last(&mut self) -> T total_if` [contract]
- `pub fn destroy_empty(self) where A: Drop,` [contract]
- `pub fn at<'a, T, A: Allocator>(whole: &'a Vec<T, A>, index: usize) -> &'a T where A: 'a, spec` [contract]
- `pub fn at_mut<'a, T, A: Allocator>(whole: &'a mut Vec<T, A>, index: usize) -> &'a mut T where A: 'a,` [contract]
- `impl<#[may_dangle] T, A: Allocator> Vec<T, A>`
- `pub fn truncate(&mut self, len: usize) where T: Drop, total_if` [contract]
- `pub fn len(&self) -> usize total_if` [contract]
- `pub fn as_mut_slice<'a>(&'a mut self) -> &'a mut [T] where A: 'a, spec` [contract]
- `impl<T, A: Allocator> DerefSlice for Vec<T, A>`
- `unsafe impl<#[may_dangle] T, A: Allocator> DerefSliceMut for Vec<T, A>`
- `unsafe impl<#[may_dangle] T: Drop, A: Allocator + Drop> Drop for Vec<T, A>`
- `impl<T: Clone, A: Allocator + Copy> Clone for Vec<T, A>`
- `impl<T> Default for Vec<T>`
- `impl<'a, T: Clone> From<&'a [T]> for Vec<T>`
- `impl<T, const N: usize> From<[T`
- `impl<'a, T: Clone> From<&'a mut [T]> for Vec<T>`
- `impl<'a, T: Clone, const N: usize> From<&'a [T`
- `impl<'a, T: Clone, const N: usize> From<&'a mut [T`
- `impl<T> AsSlice<T> for Vec<T>`
- `impl<T> AsMutSlice<T> for Vec<T>`
- `impl From<&str> for Vec<u8>`
- `impl<T: Drop, const N: usize> TryFrom<Vec<T>> for [T`
- `impl<T: PartialEq, A: Allocator> PartialEq for Vec<T, A>`
- `impl<T: Eq, A: Allocator> Eq for Vec<T, A>`
- `impl<T: PartialOrd, A: Allocator> PartialOrd for Vec<T, A>`
- `impl<T: Ord, A: Allocator> Ord for Vec<T, A>`
- `impl<T: Hash, A: Allocator> Hash for Vec<T, A>`
- `impl<T, A: Allocator> IntoIterator for Vec<T, A>`
- `impl<'a, T> IntoIterator for &'a Vec<T>`
- `impl<'a, T> IntoIterator for &'a mut Vec<T>`
- `impl<T: Drop, A: Allocator> Extend<T> for Vec<T, A>`
- `impl<T> FromIterator<T> for Vec<T>`
- `pub fn from_elem<T: Clone + Drop>(value: T, len: usize) -> Vec<T> specs.clone.AreClones (specs.clone.or_itself T-Clone.is_clone) (specs.vec.replicate len value) result }` [contract]
- `pub fn from_array<T, const N: usize>(array: [T`

## arena

### arena/src/given.rt
- `impl Arena<NoParent>`
- `pub unsafe fn from_block(start: *mut u8, size: usize) -> Arena<NoParent>` [contract]
- `pub struct NoParent`
- `unsafe impl Owns for NoParent`
- `unsafe impl Allocator for NoParent`

### arena/src/lib.rt
- `pub mod local`
- `pub use given::NoParent`
- `pub struct Arena<P: Allocator>`
- `unsafe impl<P: Allocator> Owns for Arena<P>`
- `unsafe impl<P: Allocator + Send> Send for Arena<P>`
- `impl<P: Allocator + Drop> Arena<P>`
- `pub fn new_in(size: usize, parent: P) -> Result<Arena<P>, AllocError>`
- `impl<P: Allocator> Arena<P>`
- `pub fn reset(&mut self)`
- `impl<P: Allocator + Drop> Drop for Arena<P>`
- `impl<P: Allocator> Deref for Arena<P>`
- `pub struct Bump(UnsafeCell<Cursor>, Ledger)`
- `unsafe impl Owns for Ledger`
- `unsafe impl Owns for Bump`
- `unsafe impl Sync for Bump`
- `unsafe impl Sync for Cursor`
- `unsafe impl Allocator for &Bump`

### arena/src/local.rt
- `pub struct Arena<P: Allocator>`
- `unsafe impl<P: Allocator> Owns for Arena<P>`
- `unsafe impl<P: Allocator + Send> Send for Arena<P>`
- `impl<P: Allocator + Drop> Arena<P>`
- `pub fn new_in(size: usize, parent: P) -> Result<Arena<P>, AllocError>`
- `impl<P: Allocator> Arena<P>`
- `pub fn reset(&mut self)`
- `impl<P: Allocator + Drop> Drop for Arena<P>`
- `impl<P: Allocator> Deref for Arena<P>`
- `unsafe impl<'heap> Owns for Free<'heap>`
- `unsafe impl<'heap> Send for Free<'heap>`
- `pub struct Bump(Cursor<'static>, Ledger)`
- `unsafe impl Owns for Bump`
- `unsafe impl Allocator for &Bump`

## bump

### bump/src/lib.rt
- `pub struct PerThread`
- `unsafe impl Allocator for PerThread`
- `unsafe impl Owns for Chunks`
- `unsafe impl Sync for Chunks`
- `impl Chunks`
- `unsafe impl Owns for Top`

## core

### core/src/algebra.rt
- `pub unsafe trait Algebra`
- `pub struct Element<A: Algebra>(PhantomData<*mut A>)`
- `unsafe impl<A: Algebra> Owns for Element<A>`
- `unsafe impl<A: Algebra> Send for Element<A>`
- `unsafe impl<A: Algebra> Sync for Element<A>`
- `impl<A: Algebra> Element<A>`
- `pub fn new() -> Self ghost part:`
- `pub fn split(self) -> (Self, Self) ghost parts:`
- `pub fn join(self, other: Self) -> Self result ≡ record` [contract]
- `pub fn exchange(&mut self, other: &mut Self) ghost parts:`
- `pub struct Halves`
- `unsafe impl Algebra for Halves`
- `pub type Half = Element<Halves>`
- `impl Element<Halves>`
- `pub fn pair() -> (Half, Half)` [contract]
- `pub fn update(&mut self, other: &mut Half) ghost change:`
- `pub fn advance(&mut self, other: &mut Half)` [contract]

### core/src/alloc/allocator.rt
- `pub struct AllocError`
- `pub unsafe trait Allocator<level l> logic l`

### core/src/alloc/layout.rt
- `pub struct Layout`
- `impl Model for Layout`
- `pub struct LayoutError(())`
- `impl Layout`
- `pub const fn new<#[may_dangle] T>() -> Layout specs.fact ((ends : specs.Ends) → result-source.decode ends result-model ≡ specs.layout.shape (specs.size_of T-name) (specs.align_of T-name)) }` [contract]
- `pub const fn for_value<T>(_value: &T) -> Layout specs.fact ((ends : specs.Ends) → result-source.decode ends result-model ≡ specs.layout.shape (specs.size_of T-name) (specs.align_of T-name)) }` [contract]
- `pub fn array<#[may_dangle] T>(count: usize) -> Result<Layout, LayoutError> specs.fact ((ends : specs.Ends) → let all = specs.layout.shape (specs.size_of T-name * count) (specs.align_of T-name) in specs.layout.OkIf (result-source.decode ends result-model) (specs.layout.IsValid usize_bits all) all) }` [contract]
- `pub const fn from_size_align(size: usize, align: usize) -> Result<Layout, LayoutError> let it = specs.layout.shape size align in specs.layout.OkIf result (specs.layout.IsValid usize_bits it) it }` [contract]
- `pub const unsafe fn from_size_align_unchecked(size: usize, align: usize) -> Layout` [contract]
- `pub const fn size(&self) -> usize` [contract]
- `pub const fn align(&self) -> usize` [contract]
- `pub fn align_to(&self, align: usize) -> Result<Layout, LayoutError> let it = specs.layout.aligned_to self.now align in specs.layout.OkIf result (specs.IsAlignment align × specs.layout.IsValid usize_bits it) it }` [contract]
- `pub fn pad_to_align(&self) -> Layout specs.layout.IsValid usize_bits self.now → (result ≡ specs.layout.padded self.now) × specs.layout.IsValid usize_bits result }` [contract]
- `pub fn extend(&self, next: Layout) -> Result<(Layout, usize), LayoutError> let both = specs.layout.extended self.now next in specs.layout.IsValid usize_bits self.now → specs.layout.IsValid usize_bits next → specs.layout.OkIf result (specs.layout.IsValid usize_bits both) (both, specs.layout.offset_after self.now next) }` [contract]

### core/src/alloc/zeros.rt
- `pub unsafe fn write_zeros(p: *mut u8, size: usize) spec` [contract]

### core/src/alloc.rt
- `pub use allocator::`
- `pub use layout::`
- `pub use zeros::write_zeros`

### core/src/any/name.rt
- `pub struct Letters<const A: usize, const B: usize, const C: usize, const D: usize, Rest>( PhantomData<Rest>, )`
- `pub trait Template`
- `impl Template for ()`
- `impl<const A: usize, const B: usize, const C: usize, const D: usize, Rest: Template> Template for Letters<A, B, C, D, Rest>`
- `pub(super) fn write_template<N: Template, A: Arguments>(out: &mut [u8], mut at: usize) -> usize`
- `pub(super) fn write_constant(bits: usize, hole: u8, out: &mut [u8], at: usize) -> usize`

### core/src/any/outline.rt
- `pub unsafe trait NotGeneric`
- `unsafe impl<T> NotGeneric for T`
- `pub struct Outline`
- `impl<T> Identity for (T, fn())`
- `impl Outline`
- `pub fn of<T>() -> Outline`
- `impl Outline`
- `pub fn is<T: NotGeneric>(self) -> bool`

### core/src/any/spelling.rt
- `pub trait Spelled: 'static`
- `impl<T: 'static, const HASH: usize, A: Arguments, N: Template> Spelled for T`
- `pub trait Arguments`
- `impl Arguments for ()`
- `impl<T: Spelled, Rest: Arguments> Arguments for (T, Rest)`
- `impl<const N: usize, Rest: Arguments> Arguments for ([()`
- `pub trait Identity`
- `impl<T: Spelled> Identity for T`
- `pub struct IdTable`
- `unsafe impl Owns for IdTable`
- `impl Copy for IdTable`
- `unsafe impl Send for IdTable`
- `unsafe impl Sync for IdTable`
- `impl IdTable`
- `pub(super) fn of<T: Spelled>() -> IdTable`
- `pub(super) fn pointer(self) -> NonNull<()>`
- `impl PartialEq for IdTable`
- `impl Eq for IdTable`
- `impl Hash for IdTable`

### core/src/any/unknown.rt
- `pub struct UnknownRef<'a>`
- `unsafe impl<'a> Owns for UnknownRef<'a>`
- `impl<'a> UnknownRef<'a>`
- `pub(super) fn new<T: Spelled>(value: &'a T) -> UnknownRef<'a>`
- `pub(super) fn downcast<T: Spelled>(self) -> Option<&'a T>`
- `pub struct UnknownMut<'a>`
- `unsafe impl<'a> Owns for UnknownMut<'a>`
- `impl<'a> UnknownMut<'a>`
- `pub(super) fn new<T: Spelled>(value: &'a mut T) -> UnknownMut<'a>`
- `pub(super) fn downcast<T: Spelled>(self) -> Option<&'a mut T>`

### core/src/any.rt
- `pub use outline::`
- `pub(crate) use spelling::Identity`
- `pub trait Any: Spelled`
- `impl<T: Spelled> Any for T`
- `pub struct TypeId`
- `impl TypeId`
- `pub fn of<T: Any>() -> TypeId`
- `pub fn fingerprint(self) -> u64`
- `impl LoosePartialOrd for TypeId`
- `impl LooseOrd for TypeId`
- macro `downcasts!`
- `impl<'a, 'b> &'a (dyn Any $(+ $bound)* + 'b)`
- `pub fn is<T: Any>(self) -> bool`
- `pub fn downcast_ref<T: Any>(self) -> Option<&'a T>`
- `impl<'a, 'b> &'a mut (dyn Any $(+ $bound)* + 'b)`
- `pub fn downcast_mut<T: Any>(self) -> Option<&'a mut T>`

### core/src/array/cloning.rt
- `pub(crate) fn clone_each<T: Clone, const N: usize>(items: &[T`

### core/src/array/iter.rt
- `impl<'a, T, const N: usize> IntoIterator for &'a [T`
- `impl<'a, T, const N: usize> IntoIterator for &'a mut [T`
- `impl<T, const N: usize> IntoIterator for [T`
- `pub struct IntoIter<T, const N: usize>`
- `impl<T: Clone, const N: usize> Clone for Window<T, N>`
- `impl<T, const N: usize> Model for IntoIter<T, N>`
- `impl<T, const N: usize> IntoIter<T, N>`
- `pub fn as_slice(&self) -> &[T]`
- `pub fn as_mut_slice(&mut self) -> &mut [T]`
- `impl<T, const N: usize> Iterator for IntoIter<T, N>`
- `impl<T, const N: usize> FusedIterator for IntoIter<T, N>`
- `impl<T, const N: usize> DoubleEndedIterator for IntoIter<T, N>`
- `impl<T, const N: usize> ExactSizeIterator for IntoIter<T, N>`
- `impl<T: Clone, const N: usize> Clone for IntoIter<T, N>`
- `impl<T: Drop, const N: usize> Drop for IntoIter<T, N>`

### core/src/array/steps.rt
- `pub(crate) trait Step<level l, T, U> logic l`
- `pub(crate) fn step_through<T, U, const N: usize, S: Step<T, U>>( items: [T`

### core/src/array/traits.rt
- `impl<T> Default for [T`
- macro `default_by_element!`
- `impl<T: Default> Default for [T`
- `pub struct TryFromSliceError(())`
- `impl<'a, T: Copy, const N: usize> TryFrom<&'a [T]> for [T`
- `impl<'a, T: Copy, const N: usize> TryFrom<&'a mut [T]> for [T`
- `impl<'a, T, const N: usize> TryFrom<&'a [T]> for &'a [T`
- `impl<'a, T, const N: usize> TryFrom<&'a mut [T]> for &'a mut [T`
- `impl<T: Hash, const N: usize> Hash for [T`
- `impl<T, const N: usize> Index<usize> for [T`
- `impl<T, const N: usize> IndexMut<usize> for [T`

### core/src/array/tuples.rt
- macro `same!`
- macro `conversions!`
- `impl<T> From<[T`
- `impl<T> From<($(same!($name, T),)*)> for [T`

### core/src/array.rt
- `pub(crate) mod steps`
- `pub(crate) use cloning::clone_each`
- `pub use iter::IntoIter`
- `pub use traits::TryFromSliceError`
- `pub fn from_fn<T, const N: usize, F: FnMut(usize) -> T + Drop>(mut f: F) -> [T`
- `pub fn from_ref<T>(item: &T) -> &[T`
- `pub fn from_mut<T>(item: &mut T) -> &mut [T`
- `pub fn repeat<T: Clone + Drop, const N: usize>(value: T) -> [T`
- `impl<'a, T, F: FnMut(usize) -> T, const N: usize> Step<(), T> for Counting<'a, F, N>`
- `impl<T, const N: usize> [T`
- `pub fn as_slice(&self) -> &[T]` [contract]
- `pub fn as_mut_slice(&mut self) -> &mut [T]` [contract]
- `pub fn each_ref<'a>(&'a self) -> [&'a T`
- `pub fn each_mut<'a>(&'a mut self) -> [&'a mut T`
- `pub fn map<F: FnMut(T) -> U + Drop, U>(self, mut f: F) -> [U`
- `impl<'a, T, U, F: FnMut(T) -> U> Step<T, U> for Mapping<'a, F>`
- `pub(crate) fn take_each<T, const N: usize>(slots: &mut [Slot<T>]) -> [T`
- `impl<'a, T> Step<(), T> for Emptying<'a, T>`

### core/src/cell/keyed_cell.rt
- `pub trait HasKey`
- `pub struct KeyedCell<T: HasKey>(EntryCell<Entry<T>>)`
- `impl<T: HasKey> Model for KeyedCell<T>`
- `impl<T: HasKey> KeyedCell<T>`
- `pub fn new(value: T) -> KeyedCell<T>` [contract]
- `pub fn into_inner(self) -> T` [contract]
- `pub fn replace(&self, value: T) -> T` [contract]
- `pub struct Seen<T>(pub(crate) PhantomData<*mut T>)`
- `unsafe impl<T> Owns for Seen<T>`
- `unsafe impl<T> Send for Seen<T>`
- `unsafe impl<T> Sync for Seen<T>`
- `impl<T> Clone for Seen<T>`
- `impl<T> Seen<T>`
- `pub fn of(value: &T) -> Seen<T>` [contract]
- `unsafe impl<E> Owns for EntryCell<E>`
- `unsafe impl<E: Send> Send for EntryCell<E>`
- `impl<E> EntryCell<E>`
- `impl<T: HasKey> EntryCell<Entry<T>>`
- `unsafe impl<#[may_dangle] E: Drop> Drop for EntryCell<E>`

### core/src/cell/lazy_cell.rt
- `pub struct LazyCell<T, F = fn() -> T>`
- `impl<T, F: FnOnce() -> T + Unconditional + Drop> LazyCell<T, F>`
- `pub const fn new(init: F) -> LazyCell<T, F>`
- `pub fn force(this: &LazyCell<T, F>) -> &T`
- `impl<T, F: FnOnce() -> T + Unconditional + Drop> Deref for LazyCell<T, F>`

### core/src/cell/once_cell.rt
- `pub struct OnceCell<T>`
- `unsafe impl<T> Owns for OnceCell<T>`
- `unsafe impl<T: Send> Send for OnceCell<T>`
- `impl<T> OnceCell<T>`
- `pub const fn new() -> OnceCell<T>`
- `pub(super) const fn holding(slot: Option<T>) -> OnceCell<T>`
- `pub fn get(&self) -> Option<&T>`
- `pub fn get_mut(&mut self) -> Option<&mut T>`
- `pub fn take(&mut self) -> Option<T>`
- `pub fn set(&self, value: T) -> Result<(), T>` [contract]
- `pub fn try_insert(&self, value: T) -> Result<&T, (&T, T)>` [contract]
- `pub fn get_or_insert(&self, value: T) -> &T where T: Drop,`
- `pub fn get_or_init<F: FnOnce() -> T + Unconditional + Drop>(&self, init: F) -> &T total_if`
- `pub(super) fn fill(&self, value: T) -> &T panics_only_if`
- `pub fn into_inner(self) -> Option<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for OnceCell<T>`

### core/src/cell/plain_cell.rt
- `pub struct Cell<T>`
- `unsafe impl<T> Owns for Cell<T>`
- `unsafe impl<T: Send> Send for Cell<T>`
- `impl<T> Cell<T>`
- `pub const fn new(value: T) -> Cell<T>`
- `pub fn from_mut(value: &mut T) -> &Cell<T>`
- `pub fn into_inner(self) -> T`
- `pub fn get_mut(&mut self) -> &mut T`
- `pub fn as_ptr(&self) -> *mut T`
- `pub fn swap(&self, other: &Cell<T>)`
- `pub fn replace(&self, value: T) -> T`
- `pub fn set(&self, value: T) where T: Drop,`
- `pub fn take(&self) -> T where T: Default,`
- `impl<T: Copy> Cell<T>`
- `pub fn get(&self) -> T`
- `pub fn update<F: FnOnce(T) -> T + Unconditional>(&self, f: F)`
- `unsafe impl<#[may_dangle] T: Drop> Drop for Cell<T>`

### core/src/cell/ref_cell/object.rt
- `pub struct RefRefCell<'a, D>(RefTail<'a, D, RefCell<D>>)`
- `impl<D> Copy for RefRefCell<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RefRefCell<'b, D>`
- `impl<'a, D> LendCell<'a, D> for RefCell<D>`
- `impl<'a, T, D: DynDrop> FromSized<&'a RefCell<T>> for RefRefCell<'a, D>`
- `impl<'a, D> RefRefCell<'a, D>`
- `pub fn try_borrow(self) -> Result<CellRefDyn<'a, D>, BorrowError>`
- `pub fn try_borrow_mut(self) -> Result<CellRefMutDyn<'a, D>, BorrowMutError>`
- `pub fn borrow(self) -> CellRefDyn<'a, D> panics_only_if`
- `pub fn borrow_mut(self) -> CellRefMutDyn<'a, D> panics_only_if`
- `pub struct CellRefDyn<'b, D>`
- `unsafe impl<'b, D> Owns for CellRefDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for CellRefDyn<'b, D>`
- `impl<D> Drop for CellRefDyn<'_, D>`
- `pub struct CellRefMutDyn<'b, D>`
- `unsafe impl<'b, D> Owns for CellRefMutDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for CellRefMutDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsizedMut<'a> for CellRefMutDyn<'b, D>`
- `impl<D> Drop for CellRefMutDyn<'_, D>`

### core/src/cell/ref_cell.rt
- `pub use object::`
- `pub struct RefCell<T>`
- `unsafe impl<T> Owns for RefCell<T>`
- `unsafe impl<T: Send> Send for RefCell<T>`
- `pub struct BorrowError`
- `pub struct BorrowMutError`
- `impl<T> RefCell<T>`
- `pub const fn new(value: T) -> RefCell<T>`
- `pub fn into_inner(self) -> T`
- `pub fn get_mut(&mut self) -> &mut T`
- `pub fn try_borrow(&self) -> Result<Ref<'_, T>, BorrowError>`
- `pub fn try_borrow_mut(&self) -> Result<RefMut<'_, T>, BorrowMutError>`
- `pub fn borrow(&self) -> Ref<'_, T> panics_only_if`
- `pub fn borrow_mut(&self) -> RefMut<'_, T> panics_only_if`
- `pub fn replace(&self, value: T) -> T panics_only_if`
- `pub fn replace_with<F: FnOnce(&mut T) -> T + Unconditional>(&self, f: F) -> T`
- `pub fn swap(&self, other: &RefCell<T>) panics_only_if`
- `pub fn take(&self) -> T where T: Default, panics_only_if`
- `unsafe impl<#[may_dangle] T: Drop> Drop for RefCell<T>`
- `pub struct Ref<'b, T>`
- `unsafe impl<'b, T> Owns for Ref<'b, T>`
- `impl<'b, T> Ref<'b, T>`
- `pub fn map<U, F: FnOnce(&T) -> &U + Unconditional>(this: Ref<'b, T>, f: F) -> Ref<'b, U>`
- `pub fn filter_map<U, F: FnOnce(&T) -> Option<&U> + Unconditional>( this: Ref<'b, T>, f: F, ) -> Result<Ref<'b, U>, Ref<'b, T>>`
- `impl<T> Deref for Ref<'_, T>`
- `impl<T> Drop for Ref<'_, T>`
- `pub struct RefMut<'b, T>`
- `unsafe impl<'b, T> Owns for RefMut<'b, T>`
- `impl<'b, T> RefMut<'b, T>`
- `pub fn map<U, F: FnOnce(&mut T) -> &mut U + Unconditional>( this: RefMut<'b, T>, f: F, ) -> RefMut<'b, U>`
- `pub fn map_split<U, V, F: FnOnce(&mut T) -> (&mut U, &mut V) + Unconditional>( this: RefMut<'b, T>, f: F, ) -> (RefMut<'b, U>, RefMut<'b, V>) panics_only_if`
- `impl<T> Deref for RefMut<'_, T>`
- `impl<T> DerefMut for RefMut<'_, T>`
- `impl<T> Drop for RefMut<'_, T>`

### core/src/cell/traits.rt
- `impl<T: Default> Default for UnsafeCell<T>`
- `impl<T> From<T> for UnsafeCell<T>`
- `impl<T: Default> Default for Cell<T>`
- `impl<T> From<T> for Cell<T>`
- `impl<T: Copy> Clone for Cell<T>`
- `impl<T: Default> Default for RefCell<T>`
- `impl<T> From<T> for RefCell<T>`
- `impl<T: Clone> Clone for RefCell<T>`
- `impl<T> Default for OnceCell<T>`
- `impl<T> From<T> for OnceCell<T>`
- `impl<T: Clone> Clone for OnceCell<T>`

### core/src/cell.rt
- `pub use keyed_cell::`
- `pub use lazy_cell::LazyCell`
- `pub use once_cell::OnceCell`
- `pub use plain_cell::Cell`
- `pub use ref_cell::`
- `pub struct UnsafeCell<T>(pub(crate) T)`
- `impl<T> UnsafeCell<T>`
- `pub const fn new(value: T) -> UnsafeCell<T> spec rows` [contract]
- `pub const fn into_inner(self) -> T spec rows` [contract]
- `pub const fn get_mut(&mut self) -> &mut T`
- `pub const fn get(&self) -> *mut T` [contract]
- `pub const fn raw_get(cell: *const Self) -> *mut T`
- `unsafe impl<T> crate::marker::Owns for UnsafeCell<T>`

### core/src/char/ascii.rt
- `impl u8`
- `pub const fn is_ascii(&self) -> bool` [contract]
- `pub const fn is_ascii_digit(&self) -> bool` [contract]
- `pub const fn is_ascii_lowercase(&self) -> bool` [contract]
- `pub const fn is_ascii_uppercase(&self) -> bool` [contract]
- `pub const fn is_ascii_alphabetic(&self) -> bool` [contract]
- `pub const fn is_ascii_alphanumeric(&self) -> bool` [contract]
- `pub const fn is_ascii_hexdigit(&self) -> bool` [contract]
- `pub const fn is_ascii_graphic(&self) -> bool` [contract]
- `pub const fn is_ascii_punctuation(&self) -> bool` [contract]
- `pub const fn is_ascii_control(&self) -> bool` [contract]
- `pub const fn is_ascii_whitespace(&self) -> bool` [contract]
- `pub const fn to_ascii_lowercase(&self) -> u8` [contract]
- `pub const fn to_ascii_uppercase(&self) -> u8` [contract]
- `pub const fn eq_ignore_ascii_case(&self, other: &u8) -> bool` [contract]
- `pub fn make_ascii_lowercase(&mut self)` [contract]
- `pub fn make_ascii_uppercase(&mut self)` [contract]
- `pub(crate) const fn digit_value(byte: u8) -> u8` [contract]
- macro `classes!`
- `impl char`
- `pub const fn $name(&self) -> bool` [contract]
- `impl char`
- `pub const fn to_ascii_lowercase(&self) -> char` [contract]
- `pub const fn to_ascii_uppercase(&self) -> char` [contract]
- `pub const fn eq_ignore_ascii_case(&self, other: &char) -> bool` [contract]
- `pub fn make_ascii_lowercase(&mut self)` [contract]
- `pub fn make_ascii_uppercase(&mut self)` [contract]
- `pub(super) const fn clamped(&self) -> u8` [contract]

### core/src/char/convert.rt
- `pub struct CharTryFromError(())`
- `impl TryFrom<u32> for char`
- `pub struct TryFromCharError(())`
- `impl TryFrom<char> for u8`
- `impl TryFrom<char> for u16`
- `pub struct ParseCharError`
- `impl ParseCharError`
- `pub fn was_empty(&self) -> bool`
- `impl FromStr for char`

### core/src/char/escape/ascii.rt
- `pub fn escape_default(byte: u8) -> EscapeDefault` [contract]
- `impl u8`
- `pub fn escape_ascii(self) -> EscapeDefault` [contract]
- `pub struct EscapeDefault`
- `impl Model for EscapeDefault`
- `impl Iterator for EscapeDefault`
- `impl FusedIterator for EscapeDefault`
- `impl ExactSizeIterator for EscapeDefault`
- `impl<'a> RefSlice<'a, u8>`
- `pub fn escape_ascii(self) -> EscapeAscii<'a>` [contract]
- `pub struct EscapeAscii<'a>`
- `impl<'a> Model for EscapeAscii<'a>`
- `impl Iterator for EscapeAscii<'_>`
- `impl FusedIterator for EscapeAscii<'_>`

### core/src/char/escape.rt
- `pub mod ascii`
- `pub type EscapeDebug = Escape`
- `pub type EscapeDefault = Escape`
- `pub type EscapeUnicode = Escape`
- `impl char`
- `pub fn escape_debug(self) -> Escape` [contract]
- `pub(crate) fn escape_debug_inside(self) -> Escape` [contract]
- `pub fn escape_default(self) -> Escape` [contract]
- `pub fn escape_unicode(self) -> Escape` [contract]
- `pub struct Escape`
- `impl Model for Escape`
- `impl Escape`
- `pub(crate) fn empty() -> Escape` [contract]
- `pub(crate) fn of_byte(byte: u8) -> Escape` [contract]
- `impl Iterator for Escape`
- `impl FusedIterator for Escape`
- `impl ExactSizeIterator for Escape`

### core/src/char/unicode.rt
- `impl char`
- `pub fn is_alphabetic(self) -> bool` [contract]
- `pub fn is_numeric(self) -> bool` [contract]
- `pub fn is_alphanumeric(self) -> bool` [contract]
- `pub fn is_lowercase(self) -> bool` [contract]
- `pub fn is_uppercase(self) -> bool` [contract]
- `pub fn to_lowercase(self) -> CaseMapping` [contract]
- `pub fn to_uppercase(self) -> CaseMapping` [contract]
- `pub fn is_escaped(character: char) -> bool`
- `pub fn is_final_sigma(before: &str, after: &str) -> bool`
- `pub struct CaseMapping`
- `impl Model for CaseMapping`
- `impl CaseMapping`
- `impl Iterator for CaseMapping`
- `impl FusedIterator for CaseMapping`
- `impl DoubleEndedIterator for CaseMapping`
- `impl ExactSizeIterator for CaseMapping`

### core/src/char/utf16.rt
- `impl char`
- `pub const fn len_utf16(self) -> usize` [contract]
- `pub fn encode_utf16(self, buffer: &mut [u16]) -> &mut [u16] panics_only_if` [contract]
- `pub fn decode_utf16<I: IntoIterator<Item = u16>>(units: I) -> DecodeUtf16<I::IntoIter>` [contract]
- `pub(crate) fn units(self) -> (u16, Option<u16>)` [contract]
- `pub fn decode_utf16<I: IntoIterator<Item = u16>>(units: I) -> DecodeUtf16<I::IntoIter>` [contract]
- `pub struct DecodeUtf16<I>`
- `impl<I> Model for DecodeUtf16<I>`
- `impl<I: Iterator<Item = u16>> Iterator for DecodeUtf16<I>`
- `impl<I: Iterator<Item = u16>> DecodeUtf16<I>`
- `pub struct DecodeUtf16Error`
- `impl Model for DecodeUtf16Error`
- `impl DecodeUtf16Error`
- `pub fn unpaired_surrogate(&self) -> u16` [contract]

### core/src/char.rt
- `pub(crate) mod escape`
- `pub use convert::`
- `pub use escape::`
- `pub use unicode::`
- `pub use utf16::`
- `pub const MAX: char = char::MAX`
- `pub const REPLACEMENT_CHARACTER: char = char::REPLACEMENT_CHARACTER`
- `pub fn from_u32(code: u32) -> Option<char>` [contract]
- `pub const unsafe fn from_u32_unchecked(code: u32) -> char` [contract]
- `pub fn from_digit(digit: u32, radix: u32) -> Option<char> panics_only_if`
- `impl char`
- `pub const MIN: char = '\0'`
- `pub const MAX: char = '\u`
- `pub const REPLACEMENT_CHARACTER: char = '\u`
- `pub const fn from_u32(code: u32) -> Option<char>` [contract]
- `pub const unsafe fn from_u32_unchecked(code: u32) -> char` [contract]
- `pub fn from_digit(digit: u32, radix: u32) -> Option<char> panics_only_if`
- `pub const fn to_digit(self, radix: u32) -> Option<u32> panics_only_if`
- `pub fn is_digit(self, radix: u32) -> bool panics_only_if`
- `pub const fn is_whitespace(self) -> bool` [contract]
- `pub const fn is_control(self) -> bool` [contract]
- `pub const fn len_utf8(self) -> usize` [contract]
- `pub fn encode_utf8(self, buffer: &mut [u8]) -> &str panics_only_if` [contract]
- `pub(crate) fn encode(code: u32) -> [u8`

### core/src/clone.rt
- `pub trait Clone`
- `pub trait ExactClone`
- `impl<T> ExactClone for T`
- `impl<T: Copy> Clone for T`
- `pub fn copy_in_bulk<T: Copy>(slots: &mut [Slot<T>], items: &[T]) -> bool result ≡ true → (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones specs.clone.Equal items.now made } total_if` [contract]
- `pub fn fill_by_copy<T: Copy>(slots: &mut [Slot<T>], value: &T) -> bool result ≡ true → (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones specs.clone.Equal (specs.slice.replicate (length made) value.now) made } total_if` [contract]
- `impl<T: Clone, const N: usize> Clone for [T`

### core/src/cmp/blocks.rt
- `pub(crate) const LEAST: usize = 32`
- `pub(crate) const NEAR: usize = 4`
- `pub(crate) const STEP: usize = 16`
- `pub(crate) const FULL_LANE: u64 = 0xffff_ffff_ffff_ffff`
- `pub(crate) trait Scalar`
- `pub(crate) trait InLanes: Scalar`
- `pub(super) fn are_equal<A: Scalar>(left: &[A], right: &[A]) -> bool` [contract]
- `pub(super) fn partial_order<A: Scalar>(left: &[A], right: &[A]) -> Option<Ordering>` [contract]
- `pub(super) fn has<A: Scalar>(items: &[A], item: &A) -> bool` [contract]
- `pub(super) fn has_in_lanes<A: InLanes>(items: &[A], item: &A) -> bool` [contract]
- `pub(crate) fn contains<A: PartialEq>(items: &[A], item: &A) -> bool` [contract]
- `pub(crate) fn is_sorted_from<A: PartialOrd>(items: &[A], mut index: usize) -> bool let AreInOrder = specs.search.AllNeighbors (λ x y. specs.cmp.is_le (A-PartialOrd.partial_cmp x y)) items.now in AreInOrder index → ((result ≡ true) ↔ AreInOrder (length items.now)) }` [contract]
- `pub(crate) fn block_len<A>() -> usize` [contract]
- `pub(crate) fn is_word<A>() -> bool`
- `pub(crate) fn has_scalar_partial_order<A: LoosePartialOrd>() -> bool`

### core/src/cmp/empty.rt
- `impl PartialOrd for ()`
- `impl Ord for ()`
- `impl<T> PartialEq for PhantomData<T>`
- `impl<T> Eq for PhantomData<T>`
- `impl<T> PartialOrd for PhantomData<T>`
- `impl<T> Ord for PhantomData<T>`

### core/src/cmp/extremes.rt
- `pub fn min_by<T: Drop, F>(first: T, second: T, compare: F) -> T where F: FnOnce(&T, &T) -> Ordering + Unconditional, (order : specs.cmp.Ordering) × F-FnOnce.post compare (record` [contract]
- `pub fn min_by_key<T: Drop, F, K: Ord + Drop>(first: T, second: T, mut key_of: F) -> T where F: FnMut(&T) -> K + Unconditional + Drop, (first_key : K) × (second_key : K) × (between : F) × (after : F) × F-FnMut.post key_of (record` [contract]
- `pub fn max_by<T: Drop, F>(first: T, second: T, compare: F) -> T where F: FnOnce(&T, &T) -> Ordering + Unconditional, (order : specs.cmp.Ordering) × F-FnOnce.post compare (record` [contract]
- `pub fn max_by_key<T: Drop, F, K: Ord + Drop>(first: T, second: T, mut key_of: F) -> T where F: FnMut(&T) -> K + Unconditional + Drop, (first_key : K) × (second_key : K) × (between : F) × (after : F) × F-FnMut.post key_of (record` [contract]

### core/src/cmp/pointers.rt
- macro `by_address!`
- `impl<T> PartialEq for $pointer`
- `impl<T> Eq for $pointer`
- `impl<T> PartialOrd for $pointer`
- `impl<T> Ord for $pointer`
- `impl<T> Hash for $pointer`

### core/src/cmp/scalars.rt
- macro `in_runs!`
- `impl Scalar for $scalar`
- `impl Runs for $scalar`
- macro `in_blocks!`
- `impl Searched for $scalar`
- macro `in_lanes!`
- `impl InLanes for $scalar`
- `impl Searched for $scalar`
- macro `equatable!`
- `impl PartialEq for $scalar`
- macro `partially_ordered!`
- `impl PartialOrd for $scalar`
- macro `totally_ordered!`
- `impl Eq for $scalar`
- `impl PartialOrd for $scalar`
- `impl Ord for $scalar`
- `impl PartialEq for u8`
- `impl Eq for u8`
- `impl PartialOrd for u8`
- `impl Ord for u8`
- `impl PartialEq for Ordering`
- `impl PartialOrd for Ordering`
- `impl Eq for Ordering`
- `impl Ord for Ordering`
- `impl Hash for Ordering`

### core/src/cmp/unique.rt
- `impl<A: PartialEq> PartialEq for &mut A`
- `impl<A: Eq> Eq for &mut A`
- `impl<A: PartialOrd> PartialOrd for &mut A`
- `impl<A: Ord> Ord for &mut A`

### core/src/cmp.rt
- `pub(crate) mod blocks`
- `pub use extremes::`
- `pub enum Ordering`
- `impl Model for Ordering`
- `impl Ordering`
- `pub fn is_eq(self) -> bool` [contract]
- `pub fn is_ne(self) -> bool` [contract]
- `pub fn is_lt(self) -> bool` [contract]
- `pub fn is_gt(self) -> bool` [contract]
- `pub fn is_le(self) -> bool` [contract]
- `pub fn is_ge(self) -> bool` [contract]
- `pub const fn reverse(self) -> Ordering` [contract]
- `pub fn then(self, other: Ordering) -> Ordering` [contract]
- `pub fn then_with<F: FnOnce() -> Ordering + Unconditional + Drop>(self, other: F) -> Ordering` [contract]
- `pub trait PartialEq`
- `pub trait Eq: PartialEq`
- `pub trait PartialOrd: PartialEq`
- `pub trait Ord: Eq + PartialOrd`
- `pub fn min<T: Ord + Drop>(first: T, second: T) -> T` [contract]
- `pub fn max<T: Ord + Drop>(first: T, second: T) -> T` [contract]
- `pub struct Reverse<T>(pub T)`
- `impl<T: Default> Default for Reverse<T>`
- `impl<T: PartialEq> PartialEq for Reverse<T>`
- `impl<T: Eq> Eq for Reverse<T>`
- `impl<T: Hash> Hash for Reverse<T>`
- `impl<T: PartialOrd> PartialOrd for Reverse<T>`
- `impl<T: Ord> Ord for Reverse<T>`
- macro `extremes!`
- `impl $T`
- `pub fn min(self, other: $T) -> $T` [contract]
- `pub fn max(self, other: $T) -> $T` [contract]
- `impl PartialEq for ()`
- `impl Eq for ()`
- `impl<A: PartialEq> PartialEq for &A`
- `impl<A: Eq> Eq for &A`
- `impl<A: PartialOrd> PartialOrd for &A`
- `impl<A: Ord> Ord for &A`
- `pub(crate) fn are_equal<A: PartialEq>(left: &[A], right: &[A]) -> bool` [contract]
- `impl<A: PartialEq> PartialEq for &[A]`
- `impl<A: PartialEq, const N: usize> PartialEq for [A`
- `impl<A: Eq> Eq for &[A]`
- `impl<A: PartialOrd> PartialOrd for &[A]`
- `impl<A: Ord> Ord for &[A]`
- `impl<A: Eq, const N: usize> Eq for [A`
- `impl<A: PartialOrd, const N: usize> PartialOrd for [A`
- `impl<A: Ord, const N: usize> Ord for [A`

### core/src/convert/fallible.rt
- `pub trait TryFrom<T>`
- `pub trait TryInto<T>`
- `impl<T, U: TryFrom<T>> TryInto<U> for T`
- macro `narrowing!`
- `impl TryFrom<$From> for $To`
- `pub enum Infallible`
- `impl From<Infallible> for TryFromIntError`
- `impl From<Infallible> for TryFromSliceError`
- macro `widening!`
- `impl TryFrom<$From> for $To`
- macro `by_from!`
- `impl TryFrom<$From> for $To`

### core/src/convert/references/objects.rt
- macro `dyn_views!`
- `impl<T> AsRef<T> for &(dyn AsRef<T> $(+ $marker)? + '_)`
- `impl AsStr for &(dyn AsStr $(+ $marker)? + '_)`
- `impl<T> AsSlice<T> for &(dyn AsSlice<T> $(+ $marker)? + '_)`

### core/src/convert/references.rt
- `pub trait AsRef<T>`
- `pub trait AsMut<T>`
- `pub trait AsStr`
- `pub trait AsSlice<T>`
- `pub trait AsMutSlice<T>`
- `impl AsStr for &str`
- `impl AsSlice<u8> for &str`
- `impl<T> AsSlice<T> for &[T]`
- `impl<T> AsSlice<T> for &mut [T]`
- `impl<T> AsMutSlice<T> for &mut [T]`
- `impl<T, const N: usize> AsSlice<T> for [T`
- `impl<T, const N: usize> AsMutSlice<T> for [T`
- macro `shared_views!`
- `impl<T, S: AsRef<T>> AsRef<T> for $pointer`
- `impl<S: AsStr> AsStr for &S`
- `impl<T, S: AsSlice<T>> AsSlice<T> for &S`
- `impl<S: AsStr> AsStr for &mut S`
- `impl<T, S: AsSlice<T>> AsSlice<T> for &mut S`
- `impl<T, S: AsMut<T>> AsMut<T> for &mut S`
- `impl<T, S: AsMutSlice<T>> AsMutSlice<T> for &mut S`

### core/src/convert.rt
- `pub use fallible::`
- `pub use references::`
- `pub const fn identity<T>(value: T) -> T` [contract]
- `pub trait From<T>`
- `pub trait Into<T>`
- `impl<T> From<T> for T`
- `impl<T, U: From<T>> Into<U> for T`
- macro `lossless!`
- `impl From<$From> for $To`
- macro `to_float!`
- `impl From<$From> for $To`
- `impl From<f32> for f64`
- macro `from_bool!`
- `impl From<bool> for $To`
- `impl From<bool> for f32`
- `impl From<bool> for f64`

### core/src/default.rt
- `pub trait Default`
- macro `default_is!`
- `impl Default for $ty`
- `impl Default for ()`
- `impl<T> Default for PhantomData<T>`
- `impl<A: Default> Default for (A,)`
- `impl<A: Default, B: Default> Default for (A, B)`
- `impl<A: Default, B: Default, C: Default> Default for (A, B, C)`
- `impl<A: Default, B: Default, C: Default, D: Default> Default for (A, B, C, D)`
- `impl<A: Default, B: Default, C: Default, D: Default, E: Default> Default for (A, B, C, D, E)`
- `impl<A: Default, B: Default, C: Default, D: Default, E: Default, F: Default> Default for (A, B, C, D, E, F)`

### core/src/ffi/function.rt
- `pub struct ExternFn<F>(&'static (), PhantomData<F>)`
- `impl<F> Copy for ExternFn<F>`
- `pub const fn new<F: 'static>(constant: &'static ((), F), signature: PhantomData<F>) -> ExternFn<F>`

### core/src/ffi.rt
- `pub type c_char = i8`
- `pub type c_schar = i8`
- `pub type c_uchar = u8`
- `pub type c_short = i16`
- `pub type c_ushort = u16`
- `pub type c_int = i32`
- `pub type c_uint = u32`
- `pub type c_long = i64`
- `pub type c_ulong = u64`
- `pub type c_longlong = i64`
- `pub type c_ulonglong = u64`
- `pub type c_float = f32`
- `pub type c_double = f64`
- `pub struct c_void(u8)`
- `pub struct RustBox(Handle)`

### core/src/future/references.rt
- `impl<'a, level m, F: Future<m> + Unpin> Future<m> for &'a mut F`
- `impl<'a, level m, F: Future<m>> Future<m> for &'a pin mut F`
- `impl<D: DynFuture> Future for PinDyn<'_, D>`

### core/src/future/sources.rt
- `pub struct Ready<T>(pub(crate) Option<T>)`
- `pub fn ready<T>(value: T) -> Ready<T>` [contract]
- `impl<T> Unpin for Ready<T>`
- `impl<T: Drop> Future for Ready<T>`
- `pub struct Pending<T>(PhantomData<T>)`
- `pub fn pending<T>() -> Pending<T>`
- `impl<T> Copy for Pending<T>`
- `impl<T> Future for Pending<T>`
- `pub struct PollFn<F>(F)`
- `pub fn poll_fn<T, F: FnMut(&mut Context<'_>) -> Poll<T>>(function: F) -> PollFn<F>`
- `impl<F> Unpin for PollFn<F>`
- `impl<T, F: FnMut(&mut Context<'_>) -> Poll<T> + Unconditional + Drop> Future for PollFn<F>`

### core/src/future.rt
- `pub use sources::`
- `pub trait Future<level m>`
- `pub trait DynFuture`
- `pub trait IntoFuture<level m>`
- `impl<level m, T, F: Future<m, Output = T>> IntoFuture<m> for F`
- `pub enum Overlap<A, B>`

### core/src/hash/build.rt
- `pub trait BuildHasher`
- `pub fn hash_with<S: BuildHasher, T: Hash>(builder: &S, value: &T) -> u64` [contract]
- `pub struct FoldState`
- `impl BuildHasher for FoldState`
- `pub struct BuildHasherDefault<H>(PhantomData<fn() -> H>)`
- `impl<H> Copy for BuildHasherDefault<H>`
- `impl<H> BuildHasherDefault<H>`
- `pub const fn new() -> Self`
- `impl<H> Default for BuildHasherDefault<H>`
- `impl<H: Default + Hasher + Drop> BuildHasher for BuildHasherDefault<H>`

### core/src/hash/fold.rt
- `pub struct FoldHasher`
- `impl Model for FoldHasher`
- `pub fn hash_one<T: Hash>(value: &T) -> u64` [contract]
- `impl FoldHasher`
- `pub(crate) fn seeded() -> FoldHasher`
- `pub(crate) fn mix(&mut self, word: u64, len: u64)` [contract]
- `pub(crate) fn mix_two(&mut self, first: u64, second: u64)` [contract]
- `pub(crate) fn mix_bytes(&mut self, bytes: &[u8])` [contract]
- `impl Default for FoldHasher`
- `impl Hasher for FoldHasher`
- `pub(crate) fn read_u64(bytes: &[u8], end: usize) -> u64` [contract]

### core/src/hash/hasher.rt
- macro `bytes!`
- `pub trait Hasher`
- macro `behind_a_reference!`
- `impl<H: Hasher> Hasher for &mut H`

### core/src/hash/sip.rt
- `pub struct DefaultHasher`
- `impl DefaultHasher`
- `pub fn new() -> DefaultHasher`
- `pub fn new_with_keys(key0: u64, key1: u64) -> DefaultHasher`
- `impl Default for DefaultHasher`
- `impl Hasher for DefaultHasher`

### core/src/hash.rt
- `pub(crate) mod fold`
- `pub use build::`
- `pub use fold::`
- `pub use hasher::Hasher`
- `pub use sip::DefaultHasher`
- `pub trait Hash: Eq`
- `impl Hash for u8`
- `impl Hash for u16`
- `impl Hash for u32`
- `impl Hash for u64`
- `impl Hash for u128`
- `impl Hash for usize`
- `impl Hash for i8`
- `impl Hash for i16`
- `impl Hash for i32`
- `impl Hash for i64`
- `impl Hash for i128`
- `impl Hash for isize`
- `impl Hash for char`
- `impl Hash for bool`
- `impl Hash for ()`
- `impl<T> Hash for PhantomData<T>`
- `impl Hash for &str`
- `impl<T: Hash> Hash for &T`
- `impl<T: Hash> Hash for &mut T`
- `impl<T: Hash> Hash for &[T]`

### core/src/hint.rt
- `pub const fn black_box<T>(value: T) -> T` [contract]
- `pub fn spin_loop()`
- `pub const fn cold_path()`
- `pub fn select_unpredictable<T: Drop>(condition: bool, if_true: T, if_false: T) -> T` [contract]
- `pub const unsafe fn unreachable_unchecked() -> !` [contract]
- `pub const unsafe fn assert_unchecked(condition: bool)` [contract]

### core/src/intrinsics.rt
- `pub(crate) fn table_of<T: crate::any::Identity>() -> NonNull<()>`
- `pub(crate) fn raw_table_of<T: crate::any::Identity>() -> *mut ()`
- `pub(crate) unsafe fn is_same(left: NonNull<()>, right: NonNull<()>) -> bool`
- `pub fn size_of<T>() -> usize`
- `pub fn align_of<T>() -> usize`
- `pub unsafe fn retype<From, To>(value: From) -> To`
- `pub fn forget<T>(value: T)`
- `pub fn select<T>(condition: bool, if_true: T, if_false: T) -> T`
- `pub unsafe fn transmute<From, To>(value: From) -> To`
- `pub fn black_box<T>(value: T) -> T`
- `pub fn abort() -> !`
- `pub fn wrapping_add<T>(left: T, right: T) -> T`
- `pub fn wrapping_sub<T>(left: T, right: T) -> T`
- `pub fn wrapping_mul<T>(left: T, right: T) -> T`
- `pub(crate) fn wrapping_shl<T>(value: T, amount: u32) -> T`
- `pub(crate) fn wrapping_shr<T>(value: T, amount: u32) -> T`
- `pub(crate) fn wrapping_abs<T>(value: T) -> T`
- `pub(crate) fn saturating_add<T>(left: T, right: T) -> T`
- `pub(crate) fn saturating_sub<T>(left: T, right: T) -> T`
- `pub(crate) fn saturating_mul<T>(left: T, right: T) -> T`
- `pub(crate) fn min<T>(left: T, right: T) -> T`
- `pub(crate) fn max<T>(left: T, right: T) -> T`
- `pub(crate) fn copy_sign<T>(value: T, sign: T) -> T`
- `pub(crate) fn swap_bytes<T>(value: T) -> T`
- `pub(crate) fn reverse_bits<T>(value: T) -> T`
- `pub(crate) fn rotate_left<T>(value: T, amount: u32) -> T`
- `pub(crate) fn rotate_right<T>(value: T, amount: u32) -> T`
- `pub(crate) fn count_ones<T>(value: T) -> T`
- `pub fn leading_zeros<T>(value: T) -> T`
- `pub(crate) fn trailing_zeros<T>(value: T) -> T`
- `pub fn abs<T>(value: T) -> T`
- `pub fn sqrt<T>(value: T) -> T`
- `pub fn mul_add<T>(value: T, factor: T, term: T) -> T`
- `pub fn floor<T>(value: T) -> T`
- `pub fn ceil<T>(value: T) -> T`
- `pub fn trunc<T>(value: T) -> T`
- `pub fn round<T>(value: T) -> T`
- `pub fn round_ties_even<T>(value: T) -> T`
- `pub fn bit_cast<From, To>(value: From) -> To`
- `pub fn truncating_cast<From, To>(value: From) -> To`
- `pub fn saturating_cast<From, To>(value: From) -> To`
- `pub(crate) unsafe fn raw_tag<Enum, Tag>(value: Enum) -> Tag`
- `pub fn rounding_cast<From, To>(value: From) -> To`
- `pub fn choose_bits<From, To>(value: From) -> To`
- `pub(crate) fn overflowing_add<T, Pair>(left: T, right: T) -> Pair`
- `pub(crate) fn overflowing_sub<T, Pair>(left: T, right: T) -> Pair`
- `pub fn overflowing_mul<T, Pair>(left: T, right: T) -> Pair`
- `pub(crate) fn carrying_add<T, Pair>(left: T, right: T, carry: bool) -> Pair`
- `pub(crate) fn borrowing_sub<T, Pair>(left: T, right: T, borrow: bool) -> Pair`
- `pub(crate) fn carrying_mul_add<T, Pair>(left: T, right: T, carry: T, term: T) -> Pair`
- macro `on_lanes!`
- `pub fn $name<$($lane: SimdElement,)+ const N: usize>($($operand: $ty),+) -> $result where LaneCount<N>: SupportedLaneCount`
- `pub struct MaybeUninit<T>`
- `pub unsafe fn uninit<Room>() -> Room`
- `pub unsafe fn load<T>(source: *const T) -> T`
- `pub unsafe fn store<T>(target: *mut T, value: T)`
- `pub unsafe fn load_unaligned<T>(source: *const T) -> T`
- `pub unsafe fn store_unaligned<T>(target: *mut T, value: T)`
- `pub unsafe fn drop_in_place<level m, T: Drop<m>>(target: *mut T)`
- `pub unsafe fn drop_from(table: NonNull<()>, target: NonNull<u8>)`
- `pub unsafe fn size_from(table: NonNull<()>) -> usize`
- `pub unsafe fn align_from(table: NonNull<()>) -> usize`
- `pub unsafe fn copy_bytes<T>(target: *mut T, source: *const T, bytes: usize)`
- `pub unsafe fn copy_nonoverlapping<T>(target: *mut T, source: *const T, bytes: usize)`
- `pub unsafe fn fill_bytes(target: *mut u8, value: u8, bytes: usize)`
- `pub unsafe fn compare_bytes(left: *const u8, right: *const u8, bytes: usize) -> i8`
- `pub fn addr<T>(pointer: *const T) -> usize`
- `pub fn with_addr<T>(pointer: *const T, address: usize) -> *mut T`
- `pub fn spin_loop()`
- `pub unsafe fn atomic_load<T>(source: *const T) -> T`
- `pub unsafe fn atomic_store<T>(target: *mut T, value: T)`
- `pub unsafe fn swap<T>(target: *mut T, value: T) -> T`
- `pub unsafe fn compare_exchange<T>(target: *mut T, expected: T, new: T) -> T`
- `pub unsafe fn fetch_add<T>(target: *mut T, amount: T) -> T`
- `pub unsafe fn atomic_load_seq_cst<T>(source: *const T) -> T`
- `pub unsafe fn atomic_store_seq_cst<T>(target: *mut T, value: T)`
- `pub unsafe fn swap_seq_cst<T>(target: *mut T, value: T) -> T`
- `pub unsafe fn compare_exchange_seq_cst<T>(target: *mut T, expected: T, new: T) -> T`
- `pub unsafe fn fetch_add_seq_cst<T>(target: *mut T, amount: T) -> T`

### core/src/iter/accumulate.rt
- `pub trait Sum<A = Self>`
- `pub trait Product<A = Self>`
- `pub(crate) fn sum<A, I: Iterator<Item = A> + Drop, S: Sum<A>>(mut terms: I) -> S total_if` [contract]
- `pub(crate) fn product<A, I: Iterator<Item = A> + Drop, P: Product<A>>(mut factors: I) -> P total_if` [contract]
- `impl<A: Drop, T: Sum<A> + Drop> Sum<Option<A>> for Option<T>`
- `impl<A: Drop, E: Drop, T: Sum<A> + Drop> Sum<Result<A, E>> for Result<T, E>`
- `impl<A: Drop, T: Product<A> + Drop> Product<Option<A>> for Option<T>`
- `impl<A: Drop, E: Drop, T: Product<A> + Drop> Product<Result<A, E>> for Result<T, E>`
- macro `integers!`
- `impl $Trait for $number`
- `impl<'a> $Trait<&'a $number> for $number`
- macro `floats!`
- `impl $Trait for $number`
- `impl<'a> $Trait<&'a $number> for $number`

### core/src/iter/collect.rt
- `pub trait FromIterator<A>`
- `pub(super) fn collect_whole<A, I: Iterator<Item = A> + Drop, B: FromIterator<A>>(items: I) -> B`
- `pub trait Extend<A: Drop>`
- `impl<A: Drop, C: FromIterator<A> + Drop> FromIterator<Option<A>> for Option<C>`
- `impl<A: Drop, E: Drop, C: FromIterator<A> + Drop> FromIterator<Result<A, E>> for Result<C, E>`
- `impl FromIterator<()> for ()`
- `impl Extend<()> for ()`
- `impl<A: Drop, B: Drop, L: Extend<A>, R: Extend<B>> Extend<(A, B)> for (L, R)`
- `impl<A: Drop, B: Drop, L: Default + Extend<A>, R: Default + Extend<B>> FromIterator<(A, B)> for ( L, R, )`
- `pub(crate) fn partition<A: Drop, I, B, P>(mut items: I, mut predicate: P) -> (B, B) where I: Iterator<Item = A> + Drop, B: Default + Extend<A>, P: FnMut(&A) -> bool + Unconditional + Drop, specs.accumulate.Partitions (specs.iter.AtRef P-FnMut.post) B-Extend.extend_one_gives I-Iterator.next_gives B-Default.is_default items predicate result } panics_only_if` [contract]

### core/src/iter/counting.rt
- `pub struct Enumerate<I>`
- `impl<I> Model for Enumerate<I>`
- `impl<T, I: Iterator<Item = T>> Iterator for Enumerate<I>`
- `impl<T, I> DoubleEndedIterator for Enumerate<I> where I: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator,`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for Enumerate<I>`
- `pub struct Take<I>`
- `impl<I> Model for Take<I>`
- `impl<T, I: Iterator<Item = T>> Iterator for Take<I>`
- `impl<T, I> DoubleEndedIterator for Take<I> where T: Drop, I: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator,`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for Take<I>`
- `pub struct Skip<I>`
- `impl<I> Model for Skip<I>`
- `impl<T: Drop, I: Iterator<Item = T>> Skip<I>`
- `impl<T: Drop, I: Iterator<Item = T>> Iterator for Skip<I>`
- `impl<T, I> DoubleEndedIterator for Skip<I> where T: Drop, I: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator,`
- `impl<T: Drop, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for Skip<I>`
- `pub struct StepBy<I>`
- `impl<I> Model for StepBy<I>`
- `impl<I: ExactSizeIterator> StepBy<I>`
- `impl<T: Drop, I: Iterator<Item = T>> Iterator for StepBy<I>`
- `impl<T, I> DoubleEndedIterator for StepBy<I> where T: Drop, I: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator,`
- `impl<T: Drop, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for StepBy<I>`
- `pub(crate) fn excess(count: usize, limit: usize) -> usize` [contract]

### core/src/iter/ending.rt
- `pub struct Fuse<I>`
- `impl<I> Model for Fuse<I>`
- `impl<T, I: Iterator<Item = T> + Drop> Iterator for Fuse<I>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator + Drop> DoubleEndedIterator for Fuse<I>`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator + Drop> ExactSizeIterator for Fuse<I>`
- `pub struct Cycle<I>`
- `impl<I> Model for Cycle<I>`
- `impl<T, I: Iterator<Item = T> + Clone + Drop> Iterator for Cycle<I>`

### core/src/iter/extremes.rt
- `pub(super) fn extreme_by_key<T, K, I, F>(mut iter: I, mut key_of: F, wants_least: bool) -> Option<(K, T)> where T: Drop, K: Ord + Drop, I: Iterator<Item = T> + Drop, F: FnMut(&T) -> K + Unconditional + Drop, specs.results.ReducesByKey (cond wants_least specs.results.lesser specs.results.greater) K-Ord.cmp (specs.iter.AtRef F-FnMut.post) I-Iterator.next_gives iter key_of result } total_if` [contract]

### core/src/iter/fallible.rt
- `pub trait Fallible`
- `impl<T> Fallible for Option<T>`
- `impl<T, E> Fallible for Result<T, E>`

### core/src/iter/filtering.rt
- `pub struct Filter<I, P>`
- `impl<I, P> Model for Filter<I, P>`
- `impl<T: Drop, I: Iterator<Item = T>, P: FnMut(&T) -> bool + Unconditional> Filter<I, P>`
- `pub fn count(mut self) -> usize where Self: Drop, specs.iter.Folds (specs.iter.Seeks I-Iterator.next_gives (specs.iter.AtRef P-FnMut.post) true) (specs.iter.Plain specs.results.Tallies) self tt 0 result } total_if` [contract]
- `pub fn nth(&mut self, mut index: usize) -> Option<T> specs.iter.SkipsThenYields (specs.iter.Seeks I-Iterator.next_gives (specs.iter.AtRef P-FnMut.post) true) self.old index result self.new } total_if` [contract]
- `impl<T, I, P> Iterator for Filter<I, P> where T: Drop, I: Iterator<Item = T>, P: FnMut(&T) -> bool + Unconditional,`
- `impl<T, I, P> DoubleEndedIterator for Filter<I, P> where T: Drop, I: Iterator<Item = T> + DoubleEndedIterator, P: FnMut(&T) -> bool + Unconditional,`
- `pub struct FilterMap<I, F>`
- `impl<I, F> Model for FilterMap<I, F>`
- `impl<B, I: Iterator, F: FnMut(I::Item) -> Option<B> + Unconditional> Iterator for FilterMap<I, F>`
- `impl<B, I, F> DoubleEndedIterator for FilterMap<I, F> where I: Iterator + DoubleEndedIterator, F: FnMut(I::Item) -> Option<B> + Unconditional,`
- `pub struct TakeWhile<I, P>`
- `impl<I, P> Model for TakeWhile<I, P>`
- `impl<T, I, P> Iterator for TakeWhile<I, P> where T: Drop, I: Iterator<Item = T>, P: FnMut(&T) -> bool + Unconditional,`
- `pub struct SkipWhile<I, P>`
- `impl<I, P> Model for SkipWhile<I, P>`
- `impl<T, I, P> Iterator for SkipWhile<I, P> where T: Drop, I: Iterator<Item = T>, P: FnMut(&T) -> bool + Unconditional,`

### core/src/iter/fused.rt
- `pub trait FusedIterator: Iterator`
- `impl<T> FusedIterator for Empty<T>`
- `impl<T> FusedIterator for option::IntoIter<T>`
- `impl<T: Clone> FusedIterator for Repeat<T>`
- `impl<T: Clone> FusedIterator for RepeatN<T>`
- `impl<T: Step> FusedIterator for Range<T>`
- `impl<T: Step> FusedIterator for RangeFrom<T>`
- `impl<T: Step> FusedIterator for RangeInclusive<T>`
- `impl<T, F: FnOnce() -> T + Unconditional> FusedIterator for OnceWith<F>`
- `impl<T, F: FnMut() -> T + Unconditional> FusedIterator for RepeatWith<F>`
- `impl<T: Drop, F: FnMut(&T) -> Option<T> + Unconditional> FusedIterator for Successors<T, F>`
- `impl<T, I: Iterator<Item = T> + Drop> FusedIterator for Fuse<I>`
- `impl<T, I: Iterator<Item = T> + Clone + Drop> FusedIterator for Cycle<I>`
- `impl<T, I: Iterator<Item = T> + FusedIterator> FusedIterator for &mut I`
- `impl<T, I: Iterator<Item = T> + FusedIterator> FusedIterator for Enumerate<I>`
- `impl<T, I: Iterator<Item = T> + FusedIterator> FusedIterator for Peeking<I, T>`
- `impl<T, I: Iterator<Item = T> + FusedIterator> FusedIterator for Take<I>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator + FusedIterator> FusedIterator for Rev<I>`
- `impl<T: Drop, I: Iterator<Item = T> + FusedIterator> FusedIterator for Skip<I>`
- `impl<'a, T: Clone + 'a, I: Iterator<Item = &'a T> + FusedIterator> FusedIterator for Cloned<I>`
- `impl<'a, T: Copy + 'a, I: Iterator<Item = &'a T> + FusedIterator> FusedIterator for Copied<I>`
- `impl<B, I: Iterator + FusedIterator, F: FnMut(I::Item) -> B + Unconditional> FusedIterator for Map<I, F>`
- `impl<T, I: Iterator<Item = T> + FusedIterator, F: FnMut(&T) + Unconditional> FusedIterator for Inspect<I, F>`
- `impl<B, I, F> FusedIterator for FilterMap<I, F> where I: Iterator + FusedIterator, F: FnMut(I::Item) -> Option<B> + Unconditional,`
- macro `with_predicate!`
- `impl<T: Drop, I, P> FusedIterator for $adapter<I, P> where I: Iterator<Item = T> + FusedIterator, P: FnMut(&T) -> bool + Unconditional,`
- `impl<T, A, B> FusedIterator for Chain<A, B> where A: Iterator<Item = T> + FusedIterator + Drop, B: Iterator<Item = T> + FusedIterator,`
- `impl<T: Drop, U, A, B> FusedIterator for Zip<A, B> where A: Iterator<Item = T> + FusedIterator, B: Iterator<Item = U> + FusedIterator,`
- `impl<C, T, I, U> FusedIterator for Flatten<I, U> where C: IntoIterator<IntoIter = U, Item = T>, I: Iterator<Item = C> + Drop, U: Iterator<Item = T> + Drop,`

### core/src/iter/hints.rt
- `pub(crate) fn exactly(count: usize) -> Hint`
- `pub(super) fn endless() -> Hint`
- `pub(super) fn of_slot<I: Iterator>(slot: &Option<I>) -> Hint`
- `pub(super) fn sum(left: Hint, right: Hint) -> Hint`
- `pub(super) fn lesser(left: Hint, right: Hint) -> Hint`
- `pub(super) fn thinned(hint: Hint, first: usize, gap: usize) -> Hint`

### core/src/iter/iterator.rt
- `pub trait Iterator<level l> logic l`
- `pub trait DynIterator`

### core/src/iter/joining.rt
- `pub struct Chain<A, B>`
- `impl<A, B> Model for Chain<A, B>`
- `impl<T, A: Iterator<Item = T> + Drop, B: Iterator<Item = T>> Iterator for Chain<A, B>`
- `impl<T, A, B> DoubleEndedIterator for Chain<A, B> where A: Iterator<Item = T> + DoubleEndedIterator + Drop, B: Iterator<Item = T> + DoubleEndedIterator + Drop,`
- `pub struct Zip<A, B>`
- `impl<A, B> Model for Zip<A, B>`
- `pub fn chain<A: IntoIterator, B: IntoIterator<Item = A::Item>>(first: A, second: B) -> Chain<A::IntoIter, B::IntoIter>` [contract]
- `pub fn zip<A: IntoIterator, B: IntoIterator>(left: A, right: B) -> Zip<A::IntoIter, B::IntoIter>` [contract]
- `impl<T: Drop, U, A: Iterator<Item = T>, B: Iterator<Item = U>> Iterator for Zip<A, B>`
- `impl<T, U, A, B> DoubleEndedIterator for Zip<A, B> where T: Drop, U: Drop, A: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator, B: Iterator<Item = U> + DoubleEndedIterator + ExactSizeIterator,`
- `impl<T, U, A, B> ExactSizeIterator for Zip<A, B> where T: Drop, A: Iterator<Item = T> + ExactSizeIterator, B: Iterator<Item = U> + ExactSizeIterator,`
- `pub type FlatMap<I, C: IntoIterator, F> = Flatten<Map<I, F>, C::IntoIter>`
- `pub struct Flatten<I, U>`
- `impl<I, U> Model for Flatten<I, U>`
- `impl<C, T, I, U> Iterator for Flatten<I, U> where C: IntoIterator<IntoIter = U, Item = T>, I: Iterator<Item = C> + Drop, U: Iterator<Item = T> + Drop,`
- `impl<C, T, I, U> DoubleEndedIterator for Flatten<I, U> where C: IntoIterator<IntoIter = U, Item = T>, I: Iterator<Item = C> + DoubleEndedIterator + Drop, U: Iterator<Item = T> + DoubleEndedIterator + Drop,`
- `pub(super) fn next_or_clear<I: Iterator + Drop>(slot: &mut Option<I>) -> Option<I::Item> total_if` [contract]
- `pub(super) fn next_back_or_clear<I>(slot: &mut Option<I>) -> Option<I::Item> where I: DoubleEndedIterator + Drop,` [contract]

### core/src/iter/mapping.rt
- `pub struct Map<I, F>`
- `impl<I, F> Model for Map<I, F>`
- `impl<B, I: Iterator, F: FnMut(I::Item) -> B + Unconditional> Iterator for Map<I, F>`
- `impl<B, I, F> DoubleEndedIterator for Map<I, F> where I: Iterator + DoubleEndedIterator, F: FnMut(I::Item) -> B + Unconditional,`
- `impl<B, I, F> ExactSizeIterator for Map<I, F> where I: Iterator + ExactSizeIterator, F: FnMut(I::Item) -> B + Unconditional,`
- `pub struct Cloned<I>`
- `impl<I> Model for Cloned<I>`
- `impl<'a, T: Clone + 'a, I: Iterator<Item = &'a T>> Iterator for Cloned<I>`
- `impl<'a, T, I> DoubleEndedIterator for Cloned<I> where T: Clone + 'a, I: Iterator<Item = &'a T> + DoubleEndedIterator,`
- `impl<'a, T, I> ExactSizeIterator for Cloned<I> where T: Clone + 'a, I: Iterator<Item = &'a T> + ExactSizeIterator,`
- `pub struct Copied<I>`
- `impl<I> Model for Copied<I>`
- `impl<'a, T: Copy + 'a, I: Iterator<Item = &'a T>> Iterator for Copied<I>`
- `impl<'a, T, I> DoubleEndedIterator for Copied<I> where T: Copy + 'a, I: Iterator<Item = &'a T> + DoubleEndedIterator,`
- `impl<'a, T, I> ExactSizeIterator for Copied<I> where T: Copy + 'a, I: Iterator<Item = &'a T> + ExactSizeIterator,`
- `pub struct Inspect<I, F>`
- `impl<I, F> Model for Inspect<I, F>`
- `impl<T, I: Iterator<Item = T>, F: FnMut(&T) + Unconditional> Iterator for Inspect<I, F>`
- `impl<T, I, F> DoubleEndedIterator for Inspect<I, F> where I: Iterator<Item = T> + DoubleEndedIterator, F: FnMut(&T) + Unconditional,`
- `impl<T, I, F> ExactSizeIterator for Inspect<I, F> where I: Iterator<Item = T> + ExactSizeIterator, F: FnMut(&T) + Unconditional,`
- `pub struct MapWhile<I, F>`
- `impl<I, F> Model for MapWhile<I, F>`
- `impl<B, I: Iterator, F: FnMut(I::Item) -> Option<B> + Unconditional> Iterator for MapWhile<I, F>`
- `pub struct Scan<I, S, F>`
- `impl<I, S, F> Model for Scan<I, S, F>`
- `impl<B, I, S, F> Iterator for Scan<I, S, F> where I: Iterator, F: FnMut(&mut S, I::Item) -> Option<B> + Unconditional,`

### core/src/iter/order.rt
- `pub struct Rev<I>`
- `impl<I> Model for Rev<I>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator> Iterator for Rev<I>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator> DoubleEndedIterator for Rev<I>`
- `impl<T, I> ExactSizeIterator for Rev<I> where I: Iterator<Item = T> + DoubleEndedIterator + ExactSizeIterator,`
- `pub type Peekable<I: Iterator> = Peeking<I, I::Item>`
- `pub struct Peeking<I, T>`
- `impl<I, T> Model for Peeking<I, T>`
- `impl<T: Drop, I: Iterator<Item = T>> Peeking<I, T>`
- `pub fn peek(&mut self) -> Option<&T> specs.iter.IsAhead I-Iterator.next_gives self.old (elim result [ Some item ↦ Some item.now | None ↦ None ]) self.new.source }` [contract]
- `pub fn peek_mut(&mut self) -> Option<&mut T> specs.iter.IsAhead I-Iterator.next_gives self.old (elim result [ Some item ↦ Some item.old | None ↦ None ]) self.new.source }` [contract]
- `pub fn next_if<P: FnOnce(&T) -> bool + Unconditional + Drop>(&mut self, predicate: P) -> Option<T> specs.iter.TakesIf I-Iterator.next_gives (λ x. P-FnOnce.post predicate (record` [contract]
- `pub fn next_if_eq(&mut self, expected: &T) -> Option<T> where T: PartialEq, specs.iter.TakesIf I-Iterator.next_gives (λ x is. Lift (T-PartialEq.eq x expected.now ≡ is)) self.old result self.new }` [contract]
- `impl<T, I: Iterator<Item = T>> Iterator for Peeking<I, T>`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator> DoubleEndedIterator for Peeking<I, T>`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for Peeking<I, T>`

### core/src/iter/parts.rt
- macro `parts!`
- `pub fn $function<$($parameter),*>(it: &$Type<$($parameter),*>) -> ($(&$Field,)*)`
- `pub fn ready<T>(it: &Ready<T>) -> &Option<T>`
- `pub fn bytes<'a, 'b>(it: &'b Bytes<'a>) -> &'b Iter<'a, u8>`
- `pub fn array_windows<'a, T, const N: usize>(it: &ArrayWindows<'a, T, N>) -> &'a [T]`
- macro `cutting!`
- `pub fn $function<'a, T>(it: &$Type<'a, T>) -> (&'a [T], usize)`
- `pub fn chunks_exact<'a, T>(it: &ChunksExact<'a, T>) -> (&'a [T], usize)`
- `pub fn rchunks_exact<'a, T>(it: &RChunksExact<'a, T>) -> (&'a [T], usize)`
- macro `splitting!`
- `pub fn $function<'a, T, P>(it: &$Type<'a, T, P>) -> Option<&'a [T]>`

### core/src/iter/sources.rt
- `pub type Once<T> = option::IntoIter<T>`
- `pub fn once<T>(value: T) -> Once<T>` [contract]
- `pub struct OnceWith<F>`
- `impl<F> Model for OnceWith<F>`
- `pub fn once_with<T, F: FnOnce() -> T>(function: F) -> OnceWith<F>` [contract]
- `impl<T, F: FnOnce() -> T + Unconditional> Iterator for OnceWith<F>`
- `impl<T, F: FnOnce() -> T + Unconditional> DoubleEndedIterator for OnceWith<F>`
- `impl<T, F: FnOnce() -> T + Unconditional> ExactSizeIterator for OnceWith<F>`
- `pub struct Repeat<T>`
- `impl<T> Model for Repeat<T>`
- `pub fn repeat<T: Clone>(value: T) -> Repeat<T>` [contract]
- `impl<T: Clone> Iterator for Repeat<T>`
- `impl<T: Clone> DoubleEndedIterator for Repeat<T>`
- `pub struct Empty<T>(PhantomData<fn() -> *const T>)`
- `impl<T> Copy for Empty<T>`
- `impl<T> Default for Empty<T>`
- `pub fn empty<T>() -> Empty<T>`
- `impl<T> Iterator for Empty<T>`
- `impl<T> DoubleEndedIterator for Empty<T>`
- `impl<T> ExactSizeIterator for Empty<T>`
- `pub struct RepeatN<T>`
- `impl<T> Model for RepeatN<T>`
- `pub fn repeat_n<T: Clone + Drop>(value: T, count: usize) -> RepeatN<T>` [contract]
- `impl<T: Clone> Iterator for RepeatN<T>`
- `impl<T: Clone> DoubleEndedIterator for RepeatN<T>`
- `impl<T: Clone> ExactSizeIterator for RepeatN<T>`
- `pub struct RepeatWith<F>`
- `impl<F> Model for RepeatWith<F>`
- `pub fn repeat_with<T, F: FnMut() -> T>(function: F) -> RepeatWith<F>` [contract]
- `impl<T, F: FnMut() -> T + Unconditional> Iterator for RepeatWith<F>`
- `pub struct FromFn<F>`
- `impl<F> Model for FromFn<F>`
- `pub fn from_fn<T, F: FnMut() -> Option<T>>(function: F) -> FromFn<F>` [contract]
- `impl<T, F: FnMut() -> Option<T> + Unconditional> Iterator for FromFn<F>`
- `pub struct Successors<T, F>`
- `impl<T, F> Model for Successors<T, F>`
- `pub fn successors<T, F: FnMut(&T) -> Option<T>>(first: Option<T>, function: F) -> Successors<T, F>` [contract]
- `impl<T: Drop, F: FnMut(&T) -> Option<T> + Unconditional> Iterator for Successors<T, F>`

### core/src/iter/step/integers.rt
- macro `step!`
- `impl Step for $integer`
- macro `counted_step!`
- `impl CountedStep for $integer`

### core/src/iter/step.rt
- `pub trait Step: Copy`
- `pub trait CountedStep: Step`
- `impl<T: Step> Iterator for Range<T>`
- `impl<T: Step> DoubleEndedIterator for Range<T>`
- `impl<T: CountedStep> ExactSizeIterator for Range<T>`
- `impl<T: Step> Iterator for RangeInclusive<T>`
- `impl<T: Step> DoubleEndedIterator for RangeInclusive<T>`
- `impl<T: Step> Iterator for RangeFrom<T>`
- `impl Step for char`
- macro `counted_inclusive!`
- `impl ExactSizeIterator for RangeInclusive<$integer>`

### core/src/iter/tally.rt
- `impl<B: Drop, I: Iterator, F: FnMut(I::Item) -> B + Unconditional> Map<I, F>`
- `pub fn count(self) -> usize where Self: Drop, specs.iter.Folds (specs.iter.Maps I-Iterator.next_gives F-FnMut.post) (specs.iter.Plain specs.results.Tallies) self tt 0 result } total_if` [contract]
- `impl<B: Drop, I: Iterator, F: FnMut(I::Item) -> Option<B> + Unconditional> FilterMap<I, F>`
- `pub fn count(self) -> usize where Self: Drop, specs.iter.Folds (specs.iter.SeeksMapped I-Iterator.next_gives F-FnMut.post) (specs.iter.Plain specs.results.Tallies) self tt 0 result } total_if` [contract]
- `impl<T: Drop, I: Iterator<Item = T>, P: FnMut(&T) -> bool + Unconditional> TakeWhile<I, P>`
- `pub fn count(self) -> usize where Self: Drop, specs.iter.Folds (specs.iter.TakesWhile I-Iterator.next_gives (specs.iter.AtRef P-FnMut.post)) (specs.iter.Plain specs.results.Tallies) self tt 0 result } total_if` [contract]

### core/src/iter/traits.rt
- `pub trait DoubleEndedIterator<level l>: Iterator<l> logic l`
- `pub trait ExactSizeIterator: Iterator`
- `pub trait IntoIterator`
- `impl<T, I: Iterator<Item = T>> IntoIterator for I`
- `impl<T, I: Iterator<Item = T>> Iterator for &mut I`
- `impl<T, I: Iterator<Item = T> + DoubleEndedIterator> DoubleEndedIterator for &mut I`
- `impl<T, I: Iterator<Item = T> + ExactSizeIterator> ExactSizeIterator for &mut I`
- `impl<D: DynIterator> Iterator for MutDyn<'_, D>`
- `pub trait DynDoubleEndedIterator`
- `impl<T, D: DynIterator<Item = T> + DynDoubleEndedIterator<Item = T>> DoubleEndedIterator for MutDyn<'_, D>`
- `pub trait DynExactSizeIterator`
- `impl<T, D: DynIterator<Item = T> + DynExactSizeIterator> ExactSizeIterator for MutDyn<'_, D>`

### core/src/iter/until.rt
- `pub(crate) struct UntilNone<I>`
- `impl<I: Drop> UntilNone<I>`
- `pub(crate) fn new(iter: I) -> Self`
- `pub(crate) fn finish<T: Drop>(self, made: T) -> Option<T>`
- `impl<A, I: Iterator<Item = Option<A>>> Iterator for UntilNone<I>`
- `pub(crate) struct UntilError<I, E>`
- `impl<I: Drop, E> UntilError<I, E>`
- `pub(crate) fn new(iter: I) -> Self`
- `pub(crate) fn finish<T: Drop>(self, made: T) -> Result<T, E>`
- `impl<A, E: Drop, I: Iterator<Item = Result<A, E>>> Iterator for UntilError<I, E>`

### core/src/iter.rt
- `pub(crate) mod counting`
- `pub(crate) mod hints`
- `pub(crate) mod iterator`
- `pub(crate) mod parts`
- `pub(crate) mod traits`
- `pub use accumulate::`
- `pub use collect::`
- `pub use counting::`
- `pub use ending::`
- `pub use fallible::Fallible`
- `pub use filtering::`
- `pub use fused::FusedIterator`
- `pub use iterator::Iterator`
- `pub use joining::chain`
- `pub use joining::`
- `pub use mapping::`
- `pub use order::`
- `pub use sources::`
- `pub use step::`
- `pub use traits::`

### core/src/lang/rust/blocks.rt
- `pub(super) fn contains<T: LoosePartialEq>(items: &[T], item: &T) -> bool` [contract]
- `pub(super) fn is_sorted_from<A: LoosePartialOrd>(items: &[A], mut index: usize) -> bool` [contract]

### core/src/lang/rust/bounds.rt
- `pub trait LooseRangeBounds<T>: RangeBounds<T>`
- `impl<T, R: RangeBounds<T>> LooseRangeBounds<T> for R`

### core/src/lang/rust/functions.rt
- `pub fn min_by_key<T: Drop, F, K: LooseOrd + Drop>(first: T, second: T, mut key_of: F) -> T where F: FnMut(&T) -> K + Unconditional + Drop,`
- `pub fn max_by_key<T: Drop, F, K: LooseOrd + Drop>(first: T, second: T, mut key_of: F) -> T where F: FnMut(&T) -> K + Unconditional + Drop,`

### core/src/lang/rust/impls.rt
- macro `loose_like!`
- macro `loose_equality!`
- `impl<T: $crate::lang::rust::LoosePartialEq $($more)*> $crate::lang::rust::LoosePartialEq for $ty`
- macro `loose_beyond_equality!`
- `impl<T: $crate::lang::rust::LooseEq $($more)*> $crate::lang::rust::LooseEq for $ty`
- `impl<T: $crate::lang::rust::LoosePartialOrd $($more)*> $crate::lang::rust::LoosePartialOrd for $ty`
- `impl<T: $crate::lang::rust::LooseOrd $($more)*> $crate::lang::rust::LooseOrd for $ty`
- `impl<T: $crate::lang::rust::LooseHash $($more)*> $crate::lang::rust::LooseHash for $ty`
- macro `equal_by_target!`
- `impl<'b, T: LoosePartialEq<U>, U> LoosePartialEq<$right> for $left`
- macro `beyond_equality_by_target!`
- `impl<T: LooseEq> LooseEq for $left`
- `impl<'b, T: LoosePartialOrd<U>, U> LoosePartialOrd<$right> for $left`
- `impl<T: LooseOrd> LooseOrd for $left`
- `impl<T: LooseHash> LooseHash for $left`
- `impl<T: LoosePartialEq> LoosePartialEq for Reverse<T>`
- `impl<T: LooseEq> LooseEq for Reverse<T>`
- `impl<T: LoosePartialOrd> LoosePartialOrd for Reverse<T>`
- `impl<T: LooseOrd> LooseOrd for Reverse<T>`
- `impl<T: LooseHash> LooseHash for Reverse<T>`
- `impl<'b, T: LoosePartialEq<U>, U> LoosePartialEq<&'b [U]> for &[T]`
- `impl<T: LoosePartialEq<U>, U, const N: usize> LoosePartialEq<[U`
- `impl<'b, T: LoosePartialEq<U>, U, const N: usize> LoosePartialEq<&'b [U`
- `impl<T: LoosePartialEq<U>, U, const N: usize> LoosePartialEq<[U`
- `impl<'b, T: LoosePartialEq<U>, U, const N: usize> LoosePartialEq<&'b [U]> for [T`
- `impl<T: LooseEq> LooseEq for &[T]`
- `impl<T: LoosePartialOrd> LoosePartialOrd for &[T]`
- `impl<T: LooseOrd> LooseOrd for &[T]`
- `impl<T: LooseHash> LooseHash for &[T]`
- `pub(super) fn are_equal<T: LoosePartialEq<U>, U>(left: &[T], right: &[U]) -> bool`
- macro `by_field!`
- `impl<$($ty: LoosePartialEq),*> LoosePartialEq for ($($ty,)*)`
- `impl<$($ty: LooseEq),*> LooseEq for ($($ty,)*)`
- `impl<$($ty: LoosePartialOrd),*> LoosePartialOrd for ($($ty,)*)`
- `impl<$($ty: LooseOrd),*> LooseOrd for ($($ty,)*)`
- `impl<$($ty: LooseHash),*> LooseHash for ($($ty,)*)`

### core/src/lang/rust/integers.rt
- `impl u8`
- `pub fn min(self, other: u8) -> u8` [contract]
- `pub fn max(self, other: u8) -> u8` [contract]
- `impl u16`
- `pub fn min(self, other: u16) -> u16` [contract]
- `pub fn max(self, other: u16) -> u16` [contract]
- `impl u32`
- `pub fn min(self, other: u32) -> u32` [contract]
- `pub fn max(self, other: u32) -> u32` [contract]
- `impl u64`
- `pub fn min(self, other: u64) -> u64` [contract]
- `pub fn max(self, other: u64) -> u64` [contract]
- `impl u128`
- `pub fn min(self, other: u128) -> u128` [contract]
- `pub fn max(self, other: u128) -> u128` [contract]
- `impl usize`
- `pub fn min(self, other: usize) -> usize` [contract]
- `pub fn max(self, other: usize) -> usize` [contract]
- `impl i8`
- `pub fn min(self, other: i8) -> i8` [contract]
- `pub fn max(self, other: i8) -> i8` [contract]
- `impl i16`
- `pub fn min(self, other: i16) -> i16` [contract]
- `pub fn max(self, other: i16) -> i16` [contract]
- `impl i32`
- `pub fn min(self, other: i32) -> i32` [contract]
- `pub fn max(self, other: i32) -> i32` [contract]
- `impl i64`
- `pub fn min(self, other: i64) -> i64` [contract]
- `pub fn max(self, other: i64) -> i64` [contract]
- `impl i128`
- `pub fn min(self, other: i128) -> i128` [contract]
- `pub fn max(self, other: i128) -> i128` [contract]
- `impl isize`
- `pub fn min(self, other: isize) -> isize` [contract]
- `pub fn max(self, other: isize) -> isize` [contract]
- macro `clamp!`
- `impl $T`
- `pub fn clamp(self, least: $T, greatest: $T) -> $T panics_only_if` [contract]

### core/src/lang/rust/iterators.rt
- `pub trait LooseIterator: Iterator`
- `impl<I: Iterator> LooseIterator for I`
- `impl<T: Drop, I: Iterator<Item = T>> Peeking<I, T>`
- `pub fn next_if_eq(&mut self, expected: &T) -> Option<T> where T: LoosePartialEq,`

### core/src/lang/rust/ranges.rt
- `impl<T: LoosePartialOrd> Range<T>`
- `pub fn contains(&self, item: &T) -> bool`
- `pub fn is_empty(&self) -> bool`
- `impl<T: LoosePartialOrd> RangeInclusive<T>`
- `pub fn contains(&self, item: &T) -> bool`
- `pub fn is_empty(&self) -> bool`
- `impl<T: LoosePartialOrd> RangeFrom<T>`
- `pub fn contains(&self, item: &T) -> bool`
- `impl<T: LoosePartialOrd> RangeTo<T>`
- `pub fn contains(&self, item: &T) -> bool`
- `impl<T: LoosePartialOrd> RangeToInclusive<T>`
- `pub fn contains(&self, item: &T) -> bool`

### core/src/lang/rust/slices.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn contains(self, item: &T) -> bool where T: LoosePartialEq,`
- `pub fn starts_with(self, needle: &[T]) -> bool where T: LoosePartialEq,`
- `pub fn ends_with(self, needle: &[T]) -> bool where T: LoosePartialEq,`
- `pub fn strip_prefix(self, prefix: &[T]) -> Option<&'a [T]> where T: LoosePartialEq,`
- `pub fn strip_suffix(self, suffix: &[T]) -> Option<&'a [T]> where T: LoosePartialEq,`
- `pub fn binary_search(self, item: &T) -> Result<usize, usize> where T: LooseOrd,`
- `pub fn binary_search_by_key<K, F>(self, key: &K, mut key_of: F) -> Result<usize, usize> where K: LooseOrd + Drop, F: FnMut(&'a T) -> K + Unconditional + Drop,`
- `pub fn is_sorted(self) -> bool where T: LoosePartialOrd,`
- `pub fn is_sorted_by_key<F, K>(self, mut key_of: F) -> bool where F: FnMut(&'a T) -> K + Unconditional + Drop, K: LoosePartialOrd + Drop,`
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn sort_unstable(self) where T: LooseOrd,`
- `pub fn sort_unstable_by_key<K, F>(self, mut key_of: F) where K: LooseOrd + Drop, F: FnMut(&T) -> K + Unconditional + Drop,`
- `pub fn select_nth_unstable(self, index: usize) -> Parts<'a, T> where T: LooseOrd, panics_only_if`
- `pub fn select_nth_unstable_by_key<K, F>(self, index: usize, mut key_of: F) -> Parts<'a, T> where K: LooseOrd + Drop, F: FnMut(&T) -> K + Unconditional + Drop, panics_only_if`

### core/src/lang/rust/traits.rt
- `pub trait LoosePartialEq<Other = Self>`
- `pub trait LooseEq: LoosePartialEq`
- `pub trait LoosePartialOrd<Other = Self>: LoosePartialEq<Other>`
- `pub trait LooseOrd: LooseEq + LoosePartialOrd`
- `pub trait LooseHash`
- `pub fn hash_one<T: LooseHash>(value: &T) -> u64`
- `pub fn hash_with<S: BuildHasher, T: LooseHash>(builder: &S, value: &T) -> u64`
- `pub trait LooseBuildHasher: BuildHasher`
- `impl<S: BuildHasher> LooseBuildHasher for S`
- `pub fn min<T: LooseOrd + Drop>(first: T, second: T) -> T`
- `pub fn max<T: LooseOrd + Drop>(first: T, second: T) -> T`
- `impl<T: PartialEq> LoosePartialEq for T`
- `impl<T: Eq> LooseEq for T`
- `impl<T: PartialOrd> LoosePartialOrd for T`
- `impl<T: Ord> LooseOrd for T`
- `impl<T: Hash> LooseHash for T`

### core/src/lang/rust.rt
- `pub use bounds::LooseRangeBounds`
- `pub use crate::`
- `pub use functions::`
- `pub use iterators::LooseIterator`
- `pub use traits::`
- `pub mod native`
- `pub use crate::cmp::`
- `pub use crate::hash::`
- `pub mod names`
- `pub use super::`
- `pub mod prelude`
- `pub use super::`

### core/src/lang.rt
- `pub mod rust`

### core/src/lib.rt
- `pub mod algebra`
- `pub mod alloc`
- `pub mod any`
- `pub mod array`
- `pub mod cell`
- `pub mod char`
- `pub mod clone`
- `pub mod cmp`
- `pub mod convert`
- `pub mod default`
- `pub mod ffi`
- `pub mod future`
- `pub mod hash`
- `pub mod hint`
- `pub mod iter`
- `pub mod lang`
- `pub mod marker`
- `pub mod mem`
- `pub mod num`
- `pub mod object`
- `pub mod operations`
- `pub mod ops`
- `pub mod option`
- `pub mod panicking`
- `pub mod patterns`
- `pub mod prelude`
- `pub mod process`
- `pub mod ptr`
- `pub mod result`
- `pub mod simd`
- `pub mod slice`
- `pub mod slot`
- `pub mod str`
- `pub mod sync`
- `pub mod task`
- `pub mod time`
- `pub use char::escape::ascii`
- `pub use num::constants::`
- `pub use num::primitive`
- `pub use num::limits::modules::`
- `pub mod iter_parts`
- `pub use crate::iter::parts::*`

### core/src/macros.rt
- macro `panic!`
- macro `assert!`
- macro `assert_eq!`
- macro `assert_ne!`
- macro `debug_assert!`
- macro `debug_assert_eq!`
- macro `debug_assert_ne!`
- macro `if_debug_assertions!`
- macro `matches!`
- macro `address_of!`
- macro `address_of_mut!`
- macro `offset_in_type!`
- macro `pin_temporary!`
- macro `ready_or_return!`
- macro `cfg!`
- macro `impl_for_each_tuple!`
- macro `check_format!`
- macro `stringify!`
- macro `concat!`
- macro `compile_error!`
- macro `line!`
- macro `column!`
- macro `file!`
- macro `module_path!`
- macro `env!`
- macro `option_env!`
- macro `include_str!`

### core/src/marker.rt
- `pub trait Copy`
- `pub trait Sized`
- `pub unsafe trait Send`
- `pub unsafe trait Sync`
- `pub trait Unpin`
- `pub struct PhantomPinned`
- `impl !Unpin for PhantomPinned`
- `pub struct PinRef<P>`
- `pub fn pin_slice<T: Unpin>(reference: &mut [T]) -> &pin mut [T]` [contract]
- `impl<'a, T: Drop> &'a pin mut T`
- `pub fn set(&mut self, value: T)` [contract]
- `pub trait Unconditional`
- `pub trait OnAccount`
- `impl<T> OnAccount for T`
- `pub struct PhantomData<T>`
- `impl<T> Copy for PhantomData<T>`
- `pub struct Brand`
- `pub trait Model`
- `pub unsafe trait Owns`

### core/src/mem/bytes.rt
- `pub const unsafe fn transmute<From, To>(value: From) -> To ghost model:`
- `pub const unsafe fn transmute_copy<From, To>(value: &From) -> To ghost share:`
- `pub const unsafe fn zeroed<T>() -> T ghost model:`

### core/src/mem/discriminant.rt
- `pub unsafe trait IsEnum`
- `unsafe impl<T> IsEnum for T`
- `pub const fn discriminant<T: IsEnum>(_value: &T) -> Discriminant<T> panics_only_if`
- `pub struct Discriminant<T>`
- `impl<T> Discriminant<T>`
- `pub fn to_bits(self) -> u64` [contract]
- `impl<T> Copy for Discriminant<T>`
- `impl<T> PartialEq for Discriminant<T>`
- `impl<T> Eq for Discriminant<T>`
- `impl<T> Hash for Discriminant<T>`

### core/src/mem/manually_drop.rt
- `pub struct ManuallyDrop<T>`
- `impl<T> ManuallyDrop<T>`
- `pub const fn new(value: T) -> ManuallyDrop<T>` [contract]
- `pub const fn into_inner(slot: ManuallyDrop<T>) -> T` [contract]
- `impl<T: Default> Default for ManuallyDrop<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for ManuallyDrop<T>`
- `impl<T> Deref for ManuallyDrop<T>`
- `impl<T> DerefMut for ManuallyDrop<T>`

### core/src/mem/maybe_uninit.rt
- `pub struct MaybeUninit<T>(intrinsics::MaybeUninit<T>)`
- `unsafe impl<T> Owns for MaybeUninit<T>`
- `impl<T: Copy> Copy for MaybeUninit<T>`
- `unsafe impl<T: Send> Send for MaybeUninit<T>`
- `unsafe impl<T: Sync> Sync for MaybeUninit<T>`
- `impl<T> MaybeUninit<T>`
- `pub const fn uninit() -> Self` [contract]
- `pub const fn new(value: T) -> Self where T: Drop,` [contract]
- `pub const fn as_ptr(&self) -> *const T`
- `pub const fn as_mut_ptr(&mut self) -> *mut T` [contract]
- `pub const fn write(&mut self, value: T) -> &mut T where T: Drop,` [contract]
- `pub const unsafe fn assume_init(mut self) -> T` [contract]
- `pub const unsafe fn assume_init_ref(&self) -> &T` [contract]
- `pub const unsafe fn assume_init_mut(&mut self) -> &mut T` [contract]
- `pub unsafe fn assume_init_drop(&mut self) where T: Drop, total_if` [contract]

### core/src/mem/swapping.rt
- `pub(crate) const MAX_HELD: usize = 128`
- `pub(super) const unsafe fn swap_values<T>(one: *mut T, other: *mut T) ghost values:`
- `pub(crate) const unsafe fn swap_bytes(one: *mut u8, other: *mut u8, end: usize) ghost contents:`

### core/src/mem/unproved.rt
- `impl<T> MaybeUninit<T>`
- `pub const fn zeroed() -> Self`
- `pub const unsafe fn assume_init_read(&self) -> T`
- `impl<T> ManuallyDrop<T>`
- `pub unsafe fn take(slot: &mut Self) -> T`
- `pub unsafe fn drop(slot: &mut Self) where T: Drop,`

### core/src/mem.rt
- `pub use bytes::`
- `pub use discriminant::`
- `pub use manually_drop::ManuallyDrop`
- `pub use maybe_uninit::MaybeUninit`
- `pub(crate) use swapping::MAX_HELD`
- `pub use crate::offset_in_type as offset_of`
- `pub(crate) use swapping::swap_bytes`
- `pub const fn size_of<T>() -> usize` [contract]
- `pub const fn align_of<T>() -> usize` [contract]
- `pub const fn size_of_val<T>(_value: &T) -> usize` [contract]
- `pub const fn align_of_val<T>(_value: &T) -> usize` [contract]
- `pub const fn needs_drop<#[may_dangle] T: Drop>() -> bool total_if` [contract]
- `pub const fn replace<#[may_dangle] T>(place: &mut T, value: T) -> T` [contract]
- `pub fn take<T: Default>(place: &mut T) -> T` [contract]
- `pub const fn swap<T>(one: &mut T, other: &mut T)` [contract]
- `pub fn drop<T: Drop>(value: T) total_if` [contract]
- `pub const fn forget<T: Drop>(value: T) total_if`
- `pub const unsafe fn forget_linear<T>(value: T)`

### core/src/num/bits.rt
- macro `bits!`
- `impl $T`
- `pub const BITS: u32 = $bits`
- `pub const fn count_ones(self) -> u32` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn rotate_left(self, amount: u32) -> $T` [contract]
- `pub const fn rotate_right(self, amount: u32) -> $T` [contract]
- `pub const fn swap_bytes(self) -> $T (specs.bits.little_endian $bytes result ≡ specs.bits.big_endian $bytes self) × (specs.bits.big_endian $bytes result ≡ specs.bits.little_endian $bytes self) }` [contract]
- macro `in_one_step!`
- `impl $T`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn to_le_bytes(self) -> [u8`
- `impl u8`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn to_le_bytes(self) -> [u8`
- `impl u16`
- `impl u32`
- `impl u64`
- `impl usize`
- `pub const BITS: u32 = 64`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn to_le_bytes(self) -> [u8`

### core/src/num/bytes.rt
- macro `bytes!`
- `impl $T`
- `pub const fn to_be_bytes(self) -> [u8`
- `pub const fn from_be_bytes(bytes: [u8`
- `impl $Signed`
- `pub const BITS: u32 = $T::BITS`
- `pub const fn to_le_bytes(self) -> [u8`
- `pub const fn to_be_bytes(self) -> [u8`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn from_be_bytes(bytes: [u8`
- `impl usize`
- `pub const fn from_be_bytes(bytes: [u8`
- `pub const fn to_be_bytes(self) -> [u8`
- `impl isize`
- `pub const BITS: u32 = usize::BITS`
- `pub const fn to_le_bytes(self) -> [u8`
- `pub const fn to_be_bytes(self) -> [u8`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn from_be_bytes(bytes: [u8`

### core/src/num/casts.rt
- `pub trait FloatCast<To>`
- `impl FloatCast<f32> for f32`
- `impl FloatCast<f64> for f32`
- `impl FloatCast<f32> for f64`
- `impl FloatCast<f64> for f64`
- macro `to_integers!`
- `impl FloatCast<$T> for $Float`
- `impl FloatCast<u128> for f64`
- `impl FloatCast<i128> for f64`
- `impl FloatCast<u128> for f32`
- `impl FloatCast<i128> for f32`

### core/src/num/constants.rt
- macro `constants!`
- `pub mod $T`
- `pub const RADIX: u32 = <$T>::RADIX`
- `pub const MANTISSA_DIGITS: u32 = <$T>::MANTISSA_DIGITS`
- `pub const DIGITS: u32 = <$T>::DIGITS`
- `pub const MIN_EXP: i32 = <$T>::MIN_EXP`
- `pub const MAX_EXP: i32 = <$T>::MAX_EXP`
- `pub const MIN_10_EXP: i32 = <$T>::MIN_10_EXP`
- `pub const MAX_10_EXP: i32 = <$T>::MAX_10_EXP`
- `pub const MIN: $T = <$T>::MIN`
- `pub const MAX: $T = <$T>::MAX`
- `pub const MIN_POSITIVE: $T = <$T>::MIN_POSITIVE`
- `pub const EPSILON: $T = <$T>::EPSILON`
- `pub const NAN: $T = <$T>::NAN`
- `pub const INFINITY: $T = <$T>::INFINITY`
- `pub const NEG_INFINITY: $T = <$T>::NEG_INFINITY`
- `pub mod consts`
- `pub const PI: $T = 3.141592653589793238463`
- `pub const TAU: $T = 6.283185307179586476925`
- `pub const GOLDEN_RATIO: $T = 1.618033988749894848205`
- `pub const EULER_GAMMA: $T = 0.5772156649015328606065`
- `pub const FRAC_PI_2: $T = 1.570796326794896619231`
- `pub const FRAC_PI_3: $T = 1.047197551196597746154`
- `pub const FRAC_PI_4: $T = 0.7853981633974483096157`
- `pub const FRAC_PI_6: $T = 0.5235987755982988730771`
- `pub const FRAC_PI_8: $T = 0.3926990816987241548078`
- `pub const FRAC_1_PI: $T = 0.3183098861837906715378`
- `pub const FRAC_2_PI: $T = 0.6366197723675813430755`
- `pub const FRAC_2_SQRT_PI: $T = 1.128379167095512573896`
- `pub const SQRT_2: $T = 1.414213562373095048802`
- `pub const FRAC_1_SQRT_2: $T = 0.7071067811865475244008`
- `pub const E: $T = 2.718281828459045235360`
- `pub const LOG2_E: $T = 1.442695040888963407360`
- `pub const LOG2_10: $T = 3.321928094887362347870`
- `pub const LOG10_E: $T = 0.4342944819032518276511`
- `pub const LOG10_2: $T = 0.3010299956639811952137`
- `pub const LN_2: $T = 0.6931471805599453094172`
- `pub const LN_10: $T = 2.302585092994045684018`

### core/src/num/counting.rt
- macro `integers!`
- `impl $T`
- `pub const fn count_zeros(self) -> u32 let bits = $width usize_bits in result + specs.bits.count_ones bits ( $bits_of bits self) ≡ bits }` [contract]
- `pub const fn leading_ones(self) -> u32 let bits = $width usize_bits in specs.bits.LeadingZeros bits (specs.bit_order.complement bits ( $bits_of bits self)) result }` [contract]
- `pub const fn trailing_ones(self) -> u32 let bits = $width usize_bits in specs.bits.TrailingZeros bits (specs.bit_order.complement bits ( $bits_of bits self)) result }` [contract]

### core/src/num/direct.rt
- `impl usize`
- `pub const fn count_ones(self) -> u32` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn rotate_left(self, amount: u32) -> usize` [contract]
- `pub const fn rotate_right(self, amount: u32) -> usize` [contract]
- `pub const fn swap_bytes(self) -> usize` [contract]
- macro `signed!`
- `impl $T`
- `pub const fn count_ones(self) -> u32 let bits = $width usize_bits in (result ≡ specs.bits.count_ones bits (specs.int.unsigned bits self)) × result ≤ bits }` [contract]
- `pub const fn leading_zeros(self) -> u32 let bits = $width usize_bits in specs.bits.LeadingZeros bits (specs.int.unsigned bits self) result }` [contract]
- `pub const fn trailing_zeros(self) -> u32 let bits = $width usize_bits in specs.bits.TrailingZeros bits (specs.int.unsigned bits self) result }` [contract]
- `pub const fn rotate_left(self, amount: u32) -> $T let bits = $width usize_bits in result ≡ specs.int.signed bits (specs.bits.rotate_left bits (specs.int.unsigned bits self) amount) }` [contract]
- `pub const fn rotate_right(self, amount: u32) -> $T let bits = $width usize_bits in result ≡ specs.int.signed bits (specs.bits.rotate_right bits (specs.int.unsigned bits self) amount) }` [contract]
- `pub const fn swap_bytes(self) -> $T let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) (specs.int.unsigned bits self) (specs.int.unsigned bits result) }` [contract]
- macro `reverse_bits!`
- `impl $T`
- `pub const fn reverse_bits(self) -> $T let bits = $width usize_bits in specs.bit_order.ReversesBits bits ( $bits_of bits self) ( $bits_of bits result) }` [contract]

### core/src/num/elementary/arc.rt
- `impl f64`
- `pub fn asin(self) -> f64` [contract]
- `pub fn acos(self) -> f64` [contract]
- `pub fn atan(self) -> f64` [contract]
- `pub fn atan2(self, other: f64) -> f64` [contract]
- `pub(super) fn line(start: Real, slope: Real, x: Real) -> (Real, Real)` [contract]

### core/src/num/elementary/common.rt
- `pub(super) const SMALL: f64 = 9.313225746154785e-10`
- `pub(super) const TINY: f64 = 8.673617379884035e-19`
- `pub(super) const WHOLE: Real = 6755399441055744.0`
- `pub(super) const WHOLE_128THS: Real = 52776558133248.0`
- `pub(super) fn is_normal(bits: u64) -> bool` [contract]
- `pub(super) fn is_between(x: f64, low: f64, high: f64) -> bool` [contract]
- `pub(super) fn rounded(x: Double) -> Real` [contract]
- `pub(super) fn cubic(x: Real, a: Real, b: Real, c: Real, d: Real) -> Real` [contract]
- `pub(super) fn sign(x: f64) -> Real` [contract]
- `pub(super) fn odd(x: f64, size: Real) -> f64` [contract]
- `pub(super) fn signed(x: f64, size: Real) -> Real` [contract]

### core/src/num/elementary/double.rt
- `pub(super) struct Double`
- `impl Double`
- `pub(super) fn new(high: Real, low: Real) -> Double` [contract]
- `pub(super) fn exactly(value: Real) -> Double` [contract]
- `pub(super) fn ln_2() -> Double` [contract]
- `pub(super) fn sum(a: Real, b: Real) -> Double` [contract]
- `pub(super) fn square(a: Real) -> Double` [contract]
- `pub(super) fn normalized(high: Real, low: Real) -> Double` [contract]
- `pub(super) fn times(self, factor: Real) -> Double` [contract]
- `pub(super) fn sqrt(self) -> Double` [contract]
- `pub(super) fn add(self, other: Double) -> Double` [contract]
- `pub(super) fn mul(self, other: Double) -> Double` [contract]
- `pub(super) fn from_bits(bits: u64) -> Real` [contract]
- `pub(super) fn to_bits(value: Real) -> u64` [contract]
- `pub(super) fn bits_of_number(value: Real) -> u64` [contract]

### core/src/num/elementary/exact.rt
- `pub(super) type Real = MaybeNan<f64>`
- `pub(super) fn sum(a: Real, b: Real) -> (Real, Real)` [contract]
- `pub(super) fn product(a: Real, b: Real) -> (Real, Real)` [contract]

### core/src/num/elementary/exp.rt
- `pub(super) const PER_STEP: Real = 184.6649652337873`
- `pub(super) const STEP_BACK: Real = -0.0054152123481245725`
- `pub(super) const STEP_BACK_LOW: Real = -1.8117553233174215e-19`
- `pub(super) const SECOND: Real = 0.49999999999996786`
- `pub(super) const THIRD: Real = 0.16666666666666013`
- `pub(super) const FOURTH: Real = 0.041666680840901874`
- `pub(super) const FIFTH: Real = 0.008333335661017795`
- `pub(super) const LEAST_SQUARE: Real = 4.909093465297727e-91`
- `pub(super) struct Steps`
- `pub(super) fn steps_in(x: Real) -> Steps` [contract]
- `pub(super) fn half_powers(steps: u64) -> ((Real, Real), (Real, Real))` [contract]
- `pub(super) fn growth(offset: Real, rough: Real, r: Real) -> Real` [contract]
- `pub(super) struct Reduced`
- `pub(super) fn reduce(x: Double) -> Reduced specs.exp_model.HasSteps x.high → (result.steps, result.high, result.low) ≡ specs.exp_model.reduce (x.high, x.low) } specs.exp_model.evaluate (result.steps, result.high, result.low) ≡ specs.exp_model.evaluate (specs.exp_model.reduce (x.high, x.low)) }` [contract]
- `pub(super) fn evaluate(x: Reduced) -> Double` [contract]
- `pub(super) fn halves(x: f64) -> (Double, Double) specs.exp_model.HasSteps (specs.f64.forget_nan_bits x) → ((result.0.high, result.0.low), (result.1.high, result.1.low)) ≡ specs.exp_model.halves x }` [contract]
- `pub(super) fn exp(x: Double) -> Real` [contract]
- `pub(super) fn exp_of_large_product(x: Double, y: Real) -> Real` [contract]
- `impl f64`
- `pub fn exp(self) -> f64` [contract]
- `pub fn exp2(self) -> f64` [contract]
- `pub fn exp_m1(self) -> f64` [contract]
- `pub fn sinh(self) -> f64` [contract]
- `pub fn cosh(self) -> f64` [contract]
- `pub fn tanh(self) -> f64` [contract]

### core/src/num/elementary/faithful/exp.rt
- `pub(super) fn exp<V: Fitted>(x: V) -> Attempt<V>` [contract]
- `pub(super) fn exp2<V: Fitted>(x: V) -> Attempt<V>` [contract]

### core/src/num/elementary/faithful/fitted.rt
- `pub(super) trait Fitted: Vector`
- macro `horner!`
- macro `by_pairs!`
- `impl<const N: usize> Fitted for Simd<f32, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Fitted for Simd<f64, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/num/elementary/faithful/log.rt
- `pub(super) fn ln<V: Fitted>(x: V) -> Attempt<V>` [contract]
- `pub(super) fn log2<V: Fitted>(x: V) -> Attempt<V>` [contract]
- `pub(super) fn log10<V: Fitted>(x: V) -> Attempt<V>` [contract]

### core/src/num/elementary/faithful/power.rt
- `pub(super) fn powf<V: Fitted>(x: V, y: V) -> Attempt<V>` [contract]

### core/src/num/elementary/faithful/tanh.rt
- `pub(super) fn tanh<V: Fitted>(x: V) -> V` [contract]

### core/src/num/elementary/faithful/trig.rt
- `pub(super) fn sin<V: Fitted>(x: V) -> Attempt<V>` [contract]
- `pub(super) fn cos<V: Fitted>(x: V) -> Attempt<V>` [contract]

### core/src/num/elementary/faithful/vector.rt
- `pub(super) type Constant = (f32, f64)`
- `pub(super) const WHOLE: Constant = (12582912.0, 6755399441055744.0)`
- `pub(super) const BELOW_WHOLE: Constant = (WHOLE.0 - 1.0, WHOLE.1 - 1.0)`
- `pub(super) trait Vector: Copy + Add<Output = Self> + Sub<Output = Self> + Mul<Output = Self> + Div<Output = Self>`
- macro `vectors!`
- `impl<const N: usize> Vector for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/num/elementary/faithful.rt
- macro `methods!`
- `impl<const N: usize> Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn $name(self) -> Self panics_only_if` [contract]
- `pub fn tanh_faithful(self) -> Self panics_only_if` [contract]
- `pub fn powf_faithful(self, exponent: Self) -> Self panics_only_if` [contract]

### core/src/num/elementary/lanes/edges.rt
- `pub(super) fn exp<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn exp2<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn logarithm<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn wave<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount,` [contract]

### core/src/num/elementary/lanes/estimates/angles.rt
- `pub(super) fn tan(x: Reals) -> Reals` [contract]
- `pub(super) fn asin(x: Reals) -> Reals` [contract]
- `pub(super) fn acos(x: Reals) -> Reals` [contract]
- `pub(super) fn atan(x: Reals) -> Reals` [contract]
- `pub(crate) fn atan2(y: Reals, x: Reals) -> Reals` [contract]
- `pub(crate) fn hypot(x: Reals, y: Reals) -> Reals` [contract]

### core/src/num/elementary/lanes/estimates/exp.rt
- `pub(super) fn exp(x: Reals) -> Reals` [contract]
- `pub(super) fn exp_m1(x: Reals) -> Reals` [contract]
- `pub(super) fn cosh(x: Reals) -> Reals` [contract]
- `pub(super) fn sinh(x: Reals) -> Reals` [contract]
- `pub(super) fn tanh(x: Reals) -> Reals` [contract]

### core/src/num/elementary/lanes/estimates/log.rt
- `pub(super) fn ln_1p(x: Reals) -> Reals` [contract]
- `pub(super) fn asinh(x: Reals) -> Reals` [contract]
- `pub(super) fn acosh(x: Reals) -> Reals` [contract]
- `pub(super) fn atanh(x: Reals) -> Reals` [contract]
- `pub(super) fn cbrt(x: Reals) -> Reals` [contract]
- `pub(crate) fn powf(x: Reals, y: Reals) -> Reals` [contract]

### core/src/num/elementary/lanes/estimates.rt
- `pub(super) mod angles`
- `pub(super) mod log`
- `pub(crate) trait Estimated: Function<f32>`
- `pub(crate) fn of_wide<F: Function<f64>, const N: usize>(x: Simd<f64, N>) -> Simd<f64, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `impl<F: Estimated> Guessed for F`
- `pub(super) fn between<const N: usize>(x: Floats<N>, by_size: bool, low: f32, high: f32) -> Flags<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn signed(x: Words) -> Reals` [contract]
- macro `estimated!`
- `pub(crate) struct $Name`
- `impl Function<f32> for $Name`
- `impl Function<f64> for $Name`
- `impl Estimated for $Name`

### core/src/num/elementary/lanes/exp.rt
- `pub(super) fn exp_range(x: Reals) -> u64` [contract]
- `pub(super) fn exp(x: Reals) -> (Reals, u64)` [contract]
- `pub(super) fn exp2_range(x: Reals) -> u64` [contract]
- `pub(super) fn exp2(x: Reals) -> (Reals, u64)` [contract]

### core/src/num/elementary/lanes/floats.rt
- `pub(crate) struct Floats<const N: usize> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) struct Bits<const N: usize> where LaneCount<N>: SupportedLaneCount,`
- `pub(crate) struct Flags<const N: usize> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) fn floats<const N: usize>(value: f32) -> Floats<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn bits<const N: usize>(value: u32) -> Bits<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `impl<const N: usize> Floats<N> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) fn from_bits(bits: Bits<N>) -> Floats<N>` [contract]
- `pub(super) fn to_bits(self) -> Bits<N>` [contract]
- `pub(super) fn abs(self) -> Floats<N>` [contract]
- `pub(super) fn mul_add(self, factor: Floats<N>, term: Floats<N>) -> Floats<N> Each N λ i. real result.lanes i ≡ mul_add (real self.lanes i) (real factor.lanes i) (real term.lanes i) }` [contract]
- `pub(super) fn equals(self, other: Floats<N>) -> Flags<N>` [contract]
- `pub(super) fn is_at_most(self, other: Floats<N>) -> Flags<N>` [contract]
- `impl<const N: usize> Bits<N> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) fn is_below(self, other: Bits<N>) -> Flags<N>` [contract]
- `impl<const N: usize> Flags<N> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) fn select(self, yes: Floats<N>, no: Floats<N>) -> Floats<N>` [contract]
- `impl<const N: usize> Not for Flags<N> where LaneCount<N>: SupportedLaneCount,`
- macro `operators!`
- `impl<const N: usize> $Trait for $T<N> where LaneCount<N>: SupportedLaneCount,`

### core/src/num/elementary/lanes/four.rt
- `pub(crate) struct Reals`
- `pub(super) struct Words`
- `pub(super) fn reals(value: Real) -> Reals` [contract]
- `pub(super) fn words(value: u64) -> Words` [contract]
- `impl Reals`
- `pub(super) fn of(a: Real, b: Real, c: Real, d: Real) -> Reals` [contract]
- `pub(super) fn from_bits(bits: Words) -> Reals` [contract]
- `pub(super) fn to_bits(self) -> Words Each λ i. specs.f64.NotNan (real self.lanes i) → word result.lanes i ≡ to_bits (real self.lanes i) }` [contract]
- `pub(super) fn abs(self) -> Reals` [contract]
- `pub(super) fn sqrt(self) -> Reals` [contract]
- `pub(super) fn mul_add(self, factor: Reals, term: Reals) -> Reals Each λ i. real result.lanes i ≡ mul_add (real self.lanes i) (real factor.lanes i) (real term.lanes i) }` [contract]
- `pub(super) fn linear(self, factor: Real, term: Real) -> Reals` [contract]
- `pub(super) fn where_below(self, other: Reals) -> u64` [contract]
- `pub(super) fn where_at_most(self, other: Reals) -> u64` [contract]
- `pub(super) fn if_below(self, other: Reals, yes: Reals, no: Reals) -> Reals Each λ i. real result.lanes i ≡ cond (specs.simd.f64.lt (real self.lanes i) (real other.lanes i)) (real yes.lanes i) (real no.lanes i) }` [contract]
- `pub(super) fn if_at_most(self, other: Reals, yes: Reals, no: Reals) -> Reals Each λ i. real result.lanes i ≡ cond (specs.simd.f64.le (real self.lanes i) (real other.lanes i)) (real yes.lanes i) (real no.lanes i) }` [contract]
- `impl Words`
- `pub(super) fn of(a: u64, b: u64, c: u64, d: u64) -> Words` [contract]
- `pub(super) fn parts(self) -> (u64, u64, u64, u64)` [contract]
- `pub(super) fn fraction(self) -> Words` [contract]
- `pub(super) fn low_half(self) -> Words` [contract]
- `pub(super) fn high_half(self) -> Words` [contract]
- `pub(super) fn where_below(self, other: Words) -> u64` [contract]
- macro `arithmetic!`
- `impl $Trait for $T`
- `impl Shl<u64> for Words`
- `impl Shr<u64> for Words`

### core/src/num/elementary/lanes/log.rt
- `pub(super) fn split(bits: Words) -> (Reals, Reals, Words) Each λ i. (real result.0.lanes i, real result.1.lanes i, word result.2.lanes i) ≡ specs.log_model.split (word bits.lanes i) specs.log_model.usual }` [contract]
- `pub(super) fn normal_range(x: Reals) -> u64` [contract]
- `pub(super) fn ln(x: Reals) -> (Reals, u64)` [contract]
- `pub(super) fn log2(x: Reals) -> (Reals, u64)` [contract]
- `pub(super) fn log10(x: Reals) -> (Reals, u64)` [contract]

### core/src/num/elementary/lanes/pairs.rt
- `pub(crate) struct Guess<const N: usize> where LaneCount<N>: SupportedLaneCount,`
- `pub(super) fn exp<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_exp (specs.one_lane.exp specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]
- `pub(super) fn exp2<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_exp2 (specs.one_lane.exp2 specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]
- `pub(super) fn ln<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_logarithm (specs.one_lane.ln specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]
- `pub(super) fn log2<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_logarithm (specs.one_lane.log2 specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]
- `pub(super) fn log10<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_logarithm (specs.one_lane.log10 specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]

### core/src/num/elementary/lanes/trig.rt
- `pub(super) fn any_angle(x: Reals) -> u64` [contract]
- `pub(super) fn sin(x: Reals) -> (Reals, u64)` [contract]
- `pub(super) fn cos(x: Reals) -> (Reals, u64)` [contract]

### core/src/num/elementary/lanes/two.rt
- `pub(crate) trait OfTwo<T>`
- `pub(crate) trait EstimatedOfTwo: OfTwo<f32>`
- `pub(crate) fn of_narrow<F: EstimatedOfTwo, const N: usize>( x: Simd<f32, N>, y: Simd<f32, N>, ) -> Simd<f32, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn of_wide<F: OfTwo<f64>, const N: usize>( x: Simd<f64, N>, y: Simd<f64, N>, ) -> Simd<f64, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- macro `functions!`
- `pub(crate) struct $Name`
- `impl OfTwo<f32> for $Name`
- `impl OfTwo<f64> for $Name`
- `impl EstimatedOfTwo for $Name`

### core/src/num/elementary/lanes/usual.rt
- `pub(super) fn exp<const N: usize>(x: Floats<N>) -> Flags<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn exp2<const N: usize>(x: Floats<N>) -> Flags<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn logarithm<const N: usize>(x: Floats<N>) -> Flags<N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn wave<const N: usize>(x: Floats<N>) -> Flags<N> where LaneCount<N>: SupportedLaneCount,` [contract]

### core/src/num/elementary/lanes/waves.rt
- `pub(super) fn sin<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_wave (specs.one_lane.sin specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]
- `pub(super) fn cos<const N: usize>(x: Floats<N>) -> Guess<N> where LaneCount<N>: SupportedLaneCount, AreRight N (Where specs.pairs_model.usual_wave (specs.one_lane.cos specs.lanes.binary32)) x.lanes result.values.lanes result.sure.lanes }` [contract]

### core/src/num/elementary/lanes/wide.rt
- `pub(super) const SIGN: u32 = 0x8000_0000`
- `pub(super) fn spread<const N: usize>(x: Bits<N>) -> (Words, Words) where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(super) fn widened(x: Words) -> Reals` [contract]
- `pub(super) fn narrowed<const N: usize>(first: Words, second: Words) -> (Bits<N>, Flags<N>) where LaneCount<N>: SupportedLaneCount, Each N λ i. (word result.0.lanes i, flag result.1.lanes i) ≡ specs.wide_model.narrowed (word_for N first.lanes second.lanes i) }` [contract]
- `pub(super) fn narrowed_if_moderate<const N: usize>( first: Words, second: Words, ) -> (Bits<N>, Flags<N>) where LaneCount<N>: SupportedLaneCount, Each N λ i. (word result.0.lanes i, flag result.1.lanes i) ≡ specs.lane_model.narrowed_if_moderate (word_for N first.lanes second.lanes i) }` [contract]

### core/src/num/elementary/lanes.rt
- `pub(crate) mod estimates`
- `pub(crate) mod two`
- `pub(crate) trait Function<T>`
- `pub(crate) trait InFours: Function<f64>`
- `pub(crate) trait Guessed: Function<f32>`
- `pub(crate) fn of_narrow<F: Guessed, const N: usize>(x: Simd<f32, N>) -> Simd<f32, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn of_wide<F: InFours, const N: usize>(x: Simd<f64, N>) -> Simd<f64, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- macro `functions!`
- `pub(crate) struct $Name`
- `impl Function<f32> for $Name`
- `impl Function<f64> for $Name`
- `impl Guessed for $Name`
- macro `main_paths!`
- `impl InFours for $Name`

### core/src/num/elementary/log.rt
- `pub(super) const FIRST: u64 = 0x3fe6_b000_0000_0000`
- `pub(super) const LARGE: f64 = 2.5822498780869086e120`
- `pub(super) struct Reduced`
- `pub(super) fn reduce(bits: u64, bias: Real) -> Reduced` [contract]
- `pub(super) fn evaluate_wide(x: Reduced) -> Double` [contract]
- `pub(super) fn ln(x: Real) -> Double` [contract]
- `pub(super) fn log2_e() -> Double` [contract]
- `impl f64`
- `pub fn ln(self) -> f64` [contract]
- `pub fn log(self, base: f64) -> f64` [contract]
- `pub fn log2(self) -> f64` [contract]
- `pub fn log10(self) -> f64` [contract]
- `pub fn ln_1p(self) -> f64` [contract]
- `pub fn asinh(self) -> f64` [contract]
- `pub fn acosh(self) -> f64` [contract]
- `pub fn atanh(self) -> f64` [contract]

### core/src/num/elementary/narrow/arc.rt
- `pub(super) fn asin(x: f32) -> Real` [contract]
- `pub(super) fn acos(x: f32) -> Real` [contract]
- `pub(super) fn atan(x: f32) -> Real` [contract]
- `pub(super) fn atan2(y: f32, x: f32) -> Real specs.narrow_model.Decides result (specs.arc_model.atan2 y x) × specs.narrow_model.FindsNearest result (specs.elementary.atan2 y x) }` [contract]

### core/src/num/elementary/narrow/cube.rt
- `pub(super) fn cbrt(x: f32) -> Real` [contract]

### core/src/num/elementary/narrow/exp.rt
- `pub(super) fn exp(x: f32) -> Option<f32>` [contract]
- `pub(super) fn exp2(x: f32) -> Option<f32>` [contract]
- `pub(super) fn exp_m1(x: f32) -> Real` [contract]
- `pub(super) fn sinh(x: f32) -> Real` [contract]
- `pub(super) fn cosh(x: f32) -> Real` [contract]
- `pub(super) fn tanh(x: f32) -> Real` [contract]

### core/src/num/elementary/narrow/log.rt
- `pub(super) struct Reduced`
- `pub(super) fn reduce_narrow(bits: u32) -> Reduced` [contract]
- `pub(super) fn ln(x: f32) -> Real` [contract]
- `pub(super) fn log2(x: f32) -> Real` [contract]
- `pub(super) fn log10(x: f32) -> Real` [contract]
- `pub(super) fn ln_1p(x: f32) -> Real` [contract]
- `pub(super) fn asinh(x: f32) -> Real` [contract]
- `pub(super) fn acosh(x: f32) -> Real` [contract]
- `pub(super) fn atanh(x: f32) -> Real` [contract]

### core/src/num/elementary/narrow/octave.rt
- `pub(super) fn raised(y: Real) -> Option<f32>` [contract]

### core/src/num/elementary/narrow/power.rt
- `pub(super) fn powf(x: f32, y: f32) -> Real specs.narrow_model.Decides result (specs.power_model.powf x y) × specs.narrow_model.FindsNearest result (specs.elementary.powf x y) }` [contract]
- `pub(super) fn negative_power(x: f32, y: f32) -> Real` [contract]
- `pub(super) fn hypot(x: f32, y: f32) -> Real specs.narrow_model.Decides result (specs.power_model.hypot x y) × specs.narrow_model.FindsNearest result (specs.elementary.hypot x y) }` [contract]

### core/src/num/elementary/narrow/refined.rt
- `impl f32`
- `pub fn powf_almost_nearest(self, exponent: f32) -> f32` [contract]
- `pub fn sin_almost_nearest(self) -> f32` [contract]
- `pub fn cos_almost_nearest(self) -> f32` [contract]
- `pub fn tan_almost_nearest(self) -> f32` [contract]

### core/src/num/elementary/narrow/trig.rt
- `pub(super) fn sin(x: f32) -> Real specs.narrow_model.Decides result (specs.trig_model.sin x) × specs.narrow_model.FindsNearest result (specs.elementary.sin x) }` [contract]
- `pub(super) fn cos(x: f32) -> Real specs.narrow_model.Decides result (specs.trig_model.cos x) × specs.narrow_model.FindsNearest result (specs.elementary.cos x) }` [contract]
- `pub(super) fn sin_cos(x: f32) -> (Real, Real)` [contract]
- `pub(super) fn tan(x: f32) -> Real specs.narrow_model.Decides result (specs.trig_model.tan x) × specs.narrow_model.FindsNearest result (specs.elementary.tan x) }` [contract]
- `pub(super) fn quadratic(x: Real, a: Real, b: Real) -> Real` [contract]
- `pub(super) fn quartic(x: Real, a: Real, b: Real, c: Real, d: Real) -> Real` [contract]

### core/src/num/elementary/narrow.rt
- `pub(super) fn narrow(x: f64) -> f32` [contract]
- macro `return_if_clear!`
- macro `return_if_found!`
- macro `unary!`
- `impl f32`
- `pub fn $name(self) -> f32 specs.f64.NotNan self → specs.f64.forget_nan_bits result ≡ specs.f64.narrowed ( $model self) }` [contract]
- macro `binary!`
- `impl f32`
- `pub fn $name(self, other: f32) -> f32 specs.f64.NotNan self → specs.f64.NotNan other → specs.f64.forget_nan_bits result ≡ specs.f64.narrowed ( $model self other) }` [contract]
- `impl f32`
- `pub fn powf(self, other: f32) -> f32 specs.f64.NotNan self → specs.f64.NotNan other → specs.f64.forget_nan_bits result ≡ specs.f64.narrowed (specs.power_model.powf self other) }` [contract]
- `pub fn sin_cos(self) -> (f32, f32) specs.f64.NotNan self → specs.f64.forget_nan_bits result.0 ≡ specs.f64.narrowed (specs.trig_model.sin self) } specs.f64.NotNan self → specs.f64.forget_nan_bits result.1 ≡ specs.f64.narrowed (specs.trig_model.cos self) }` [contract]
- `pub fn atan2_nearest(self, other: f32) -> f32` [contract]
- `pub fn hypot_nearest(self, other: f32) -> f32` [contract]
- `pub fn log(self, base: f32) -> f32` [contract]

### core/src/num/elementary/nearest/angle.rt
- `pub(super) fn atan2(y: f64, x: f64) -> f64` [contract]
- `pub(in crate::num::elementary) fn narrow_atan2(y: f64, x: f64) -> f32` [contract]

### core/src/num/elementary/nearest/arc.rt
- `pub(super) fn atan(x: Real) -> Double` [contract]
- `pub(super) fn asin(x: Real) -> Double` [contract]
- `pub(super) fn acos(x: Real) -> Double` [contract]
- `pub(super) fn atan2(rise: Real, run: Real, is_left: bool) -> Double` [contract]

### core/src/num/elementary/nearest/curve.rt
- `pub(super) enum Curve`
- `impl Model for Curve`
- `impl Curve`
- `pub(super) fn bend(self) -> u64` [contract]
- `pub(super) fn end(self, is_negative: bool) -> u64` [contract]
- `pub(super) fn ceiling(self, is_negative: bool) -> u64` [contract]
- `pub(super) fn falls(self, is_negative: bool) -> bool` [contract]
- `pub(super) fn exceeds(self, is_negative: bool, t: u64, value: u64) -> bool` [contract]

### core/src/num/elementary/nearest/estimate.rt
- `pub(super) const LOOSE: Real = 1.00128173828125`
- `pub(super) const TIGHT: Real = 1.0002479553222656`
- `pub(super) fn is_clear(sum: Double, margin: Real) -> bool` [contract]
- `pub(super) fn exp(x: Real) -> Double` [contract]
- `pub(super) fn exp_m1(x: Real) -> Double` [contract]
- `pub(super) fn tanh(x: Real) -> Double` [contract]
- `pub(super) fn ln_1p(x: Real) -> Double` [contract]
- `pub(super) fn small_ln_1p(x: Real) -> Double` [contract]
- `pub(super) fn atanh(x: Real) -> Double` [contract]
- `pub(super) fn hypot(long: Real, short: Real) -> Double` [contract]
- `pub(super) fn quotient(top: Double, bottom: Double) -> Double` [contract]

### core/src/num/elementary/nearest/limbs.rt
- `pub(super) fn multiply(limbs: &mut [u64], factor: u64) -> bool` [contract]
- `pub(super) fn divide(limbs: &mut [u64], divisor: u64)` [contract]
- `pub(super) fn scale(limbs: &mut [u64], twos: u64, factor: u64, divisor: u64) -> bool` [contract]
- `pub(super) fn add(limbs: &mut [u64], digits: u64, twos: u64) -> u128` [contract]
- `pub(super) fn complement(limbs: &mut [u64])` [contract]

### core/src/num/elementary/nearest/marks.rt
- `pub(super) const SIGN: u64 = 0x8000_0000_0000_0000`
- `pub(super) const ONE: u64 = 0x7fe0_0000_0000_0000`
- `pub(super) const TWENTY: u64 = 0x8068_0000_0000_0000`
- `pub(super) const FORTY: u64 = 0x8088_0000_0000_0000`
- `pub(super) const INFINITE: u64 = 0xffe0_0000_0000_0000`
- `pub(super) const TINY: u64 = 0x7920_0000_0000_0000`
- `pub(super) const SMALL: u64 = 0x7c60_0000_0000_0000`
- `pub(super) const QUARTER_TURN: u64 = 0x7ff2_43f6_a888_5a31`
- `pub(super) const HALF_TURN: u64 = 0x8012_43f6_a888_5a31`
- `pub(super) const STEEP: u64 = 0x87a0_0000_0000_0000`
- `pub(super) const NARROW: u64 = 0x7820_0000_0000_0000`
- `pub(super) const HUGE: u64 = 0x810e_9800_0000_0000`
- `pub(super) const SHORT: u64 = 0x800_0000`
- `pub(super) fn digits_and_twos(mark: u64) -> (u64, u64)` [contract]

### core/src/num/elementary/nearest/refined/compare.rt
- `pub(super) fn power<const N: usize>( base: u64, is_negative: bool, exponent: u64, value: u64, ) -> Option<bool> specs.marks.IsPositive base × specs.comparisons.IsModerate exponent × specs.marks.IsPositive value }` [contract]
- `pub(super) fn ratio(mark: u64) -> (u128, u128)` [contract]
- `pub(super) fn odd_and_twos(mark: u64) -> (u64, u128)` [contract]
- `pub(super) fn hyperbolic<const N: usize>(is_cosh: bool, t: u64, value: u64) -> Option<bool>` [contract]
- `pub(super) enum Circular`
- `impl Model for Circular`
- `pub(super) fn circular<const N: usize>(function: Circular, t: u64, value: u64) -> Option<bool>` [contract]

### core/src/num/elementary/nearest/refined/estimate.rt
- `pub(super) fn plus(x: Double, y: Double) -> Double` [contract]
- `pub(super) fn minus(x: Double, y: Double) -> Double` [contract]
- `pub(super) fn exp2(x: f64) -> Option<f64>` [contract]
- `pub(super) fn powf(x: f64, y: f64) -> Option<f64>` [contract]
- `pub(super) fn log2(x: f64) -> Option<f64>` [contract]
- `pub(super) fn log10(x: f64) -> Option<f64>` [contract]
- `pub(super) fn sinh(x: f64) -> Option<f64>` [contract]
- `pub(super) fn cosh(x: f64) -> Option<f64>` [contract]
- `pub(super) fn asinh(x: f64) -> Option<f64>` [contract]
- `pub(super) fn acosh(x: f64) -> Option<f64>` [contract]
- `pub(super) fn sin(x: f64) -> Option<f64>` [contract]
- `pub(super) fn cos(x: f64) -> Option<f64>` [contract]
- `pub(super) fn tan(x: f64) -> Option<f64>` [contract]

### core/src/num/elementary/nearest/refined/far.rt
- `pub(super) const SLACK: Real = 2.710505431213761e-20`
- `pub(super) fn hyperbolic(size: f64, sign: f64) -> Option<f64>` [contract]
- `pub(super) fn exp(z: Double, slack: Real) -> Option<f64>` [contract]

### core/src/num/elementary/nearest/refined/fraction.rt
- `pub(super) struct Fraction<const N: usize>`
- `impl<const N: usize> Fraction<N>`
- `pub(super) fn zero() -> Fraction<N>` [contract]
- `pub(super) fn plus(self, digits: u64, places: u64) -> Fraction<N>` [contract]
- `pub(super) fn lack(self) -> Fraction<N>` [contract]
- `pub(super) fn over(self, divisor: u64) -> Fraction<N>` [contract]
- `pub(super) fn multiple(self, factor: u64) -> (Fraction<N>, bool)` [contract]
- `pub(super) fn halved(self, times: u128) -> Fraction<N>` [contract]
- `pub(super) fn times(self, other: Fraction<N>) -> Fraction<N>` [contract]
- `pub(super) fn surely_exceeds(self, other: Fraction<N>, lost: u64) -> bool` [contract]
- `pub(super) fn mul_add(a: u64, b: u64, c: u64, d: u64) -> (u64, u64)` [contract]

### core/src/num/elementary/nearest/refined/gap.rt
- `pub(super) fn is_exact(base: u64, is_negative: bool, exponent: u64, value: u64) -> bool` [contract]
- `impl Model for Gap`
- `impl Gap`

### core/src/num/elementary/nearest/refined/last.rt
- `pub(super) fn hyperbolic(is_cosh: bool, t: u64, value: u64) -> bool` [contract]
- `pub(super) fn power(is_ten: bool, is_negative: bool, exponent: u64, value: u64) -> Option<bool>` [contract]

### core/src/num/elementary/nearest/refined/narrow.rt
- `impl Function`
- `pub(in crate::num::elementary) fn refine_narrow(self, x: f64, guess: f64) -> f32` [contract]

### core/src/num/elementary/nearest/refined/scaled.rt
- `pub(super) struct Scaled<const N: usize>`
- `impl<const N: usize> Scaled<N>`
- `pub(super) fn of_mark(mark: u64) -> Scaled<N>` [contract]
- `pub(super) fn times(self, other: Scaled<N>) -> Scaled<N> specs.fractions.IsProduct N (self.fraction.limbs, self.halvings) (other.fraction.limbs, other.halvings) (result.fraction.limbs, result.halvings) }` [contract]
- `pub(super) fn power(self, exponent: u128) -> Scaled<N> specs.fractions.IsPower N (self.fraction.limbs, self.halvings) exponent (result.fraction.limbs, result.halvings) }` [contract]
- `pub(super) fn exceeds(self, other: Scaled<N>, lost: u64) -> Option<bool> specs.fractions.Compares N (self.fraction.limbs, self.halvings) (other.fraction.limbs, other.halvings) lost result }` [contract]

### core/src/num/elementary/nearest/refined/search.rt
- `pub(in crate::num::elementary) enum Function`
- `impl Model for Function`
- `impl Function`
- `pub(super) fn refine(self, x: f64, guess: f64) -> f64` [contract]
- `pub(super) fn is_odd(self) -> bool` [contract]
- `pub(super) fn is_open(self, size: u64) -> bool` [contract]
- `pub(super) fn exceeds(self, x: f64, value: u64) -> Option<bool>` [contract]
- `pub(super) fn mark(x: f64) -> u64` [contract]

### core/src/num/elementary/nearest/refined.rt
- `pub(in crate::num::elementary) mod search`
- `impl f64`
- `pub fn powf_almost_nearest(self, exponent: f64) -> f64` [contract]
- `pub fn exp2_nearest(self) -> f64` [contract]
- `pub fn log2_nearest(self) -> f64` [contract]
- `pub fn log10_nearest(self) -> f64` [contract]
- `pub fn sinh_nearest(self) -> f64` [contract]
- `pub fn cosh_nearest(self) -> f64` [contract]
- `pub fn asinh_nearest(self) -> f64` [contract]
- `pub fn acosh_nearest(self) -> f64` [contract]
- `pub fn sin_almost_nearest(self) -> f64` [contract]
- `pub fn cos_almost_nearest(self) -> f64` [contract]
- `pub fn tan_almost_nearest(self) -> f64` [contract]

### core/src/num/elementary/nearest/roots.rt
- `impl Model for Root`
- `pub(super) fn cbrt(x: f64) -> f64` [contract]
- `pub(super) fn hypot(x: f64, y: f64) -> f64` [contract]
- `pub(in crate::num::elementary) fn narrow_hypot(x: f64, y: f64) -> f32` [contract]

### core/src/num/elementary/nearest/rough.rt
- `pub(super) fn exp_exceeds(is_negative: bool, exponent: u64, number: (u128, u64)) -> Option<bool>` [contract]

### core/src/num/elementary/nearest/search.rt
- `pub(super) fn exp(x: f64) -> f64` [contract]
- `pub(super) fn ln(x: f64) -> f64` [contract]
- `pub(super) fn acos(x: f64) -> f64` [contract]
- `pub(super) fn through_zero(curve: Curve, is_inverse: bool, x: f64, guess: f64) -> f64` [contract]

### core/src/num/elementary/nearest/series.rt
- `pub(super) enum Series`
- `impl Model for Series`
- `impl Series`
- `pub(super) fn has(self, k: u64) -> bool` [contract]
- `pub(super) fn subtracts(self, k: u64) -> bool` [contract]

### core/src/num/elementary/nearest/sines.rt
- `pub(super) fn asin(x: f64) -> (Real, Real)` [contract]
- `pub(super) fn acos(x: f64) -> (Real, Real)` [contract]

### core/src/num/elementary/nearest/unwind.rt
- `pub(super) fn exceeds(t: u64, left: Side, right: Side) -> bool` [contract]
- `pub(super) fn exceeds_at_last<const LIMBS: usize>(t: u64, left: Side, right: Side) -> bool` [contract]

### core/src/num/elementary/nearest.rt
- `pub(super) mod angle`
- `pub(super) mod refined`
- `pub(super) mod roots`
- macro `return_if_clear!`
- macro `return_if_alike!`
- `impl f64`
- `pub fn exp_nearest(self) -> f64` [contract]
- `pub fn ln_nearest(self) -> f64` [contract]
- `pub fn exp_m1_nearest(self) -> f64` [contract]
- `pub fn ln_1p_nearest(self) -> f64` [contract]
- `pub fn tanh_nearest(self) -> f64` [contract]
- `pub fn atanh_nearest(self) -> f64` [contract]
- `pub fn asin_nearest(self) -> f64` [contract]
- `pub fn acos_nearest(self) -> f64` [contract]
- `pub fn atan_nearest(self) -> f64` [contract]
- `pub fn atan2_nearest(self, other: f64) -> f64` [contract]
- `pub fn cbrt_nearest(self) -> f64` [contract]
- `pub fn hypot_nearest(self, other: f64) -> f64` [contract]

### core/src/num/elementary/power.rt
- `pub(super) fn logarithm(x: Reduced) -> Double` [contract]
- `pub(super) fn out_of_range(x: Real) -> Option<Real>` [contract]
- `pub(super) fn is_whole(x: Real) -> bool` [contract]
- `impl f64`
- `pub fn powf(self, exponent: f64) -> f64` [contract]

### core/src/num/elementary/powi.rt
- macro `powi!`
- `impl $T`
- `pub fn powi(self, exponent: i32) -> $T` [contract]

### core/src/num/elementary/quarter_turns.rt
- `pub(super) fn quarter_turn() -> Double` [contract]
- `pub(super) fn reduce(angle: f64) -> (u64, Double)` [contract]
- `pub(super) fn turns_of(bits: u64) -> u128` [contract]
- `pub(super) fn digits(position: u64) -> u128` [contract]

### core/src/num/elementary/roots.rt
- macro `root_and_rest!`
- `pub(super) fn root_and_rest(long: Real, short: Real) -> (Real, Real)` [contract]
- `impl f64`
- `pub fn cbrt(self) -> f64` [contract]
- `pub fn hypot(self, other: f64) -> f64` [contract]

### core/src/num/elementary/tables/angles.rt
- `pub(crate) fn mark(steps: u64) -> Double` [contract]

### core/src/num/elementary/tables/arc.rt
- `pub(crate) const ROWS: &[[f64`

### core/src/num/elementary/tables/cube.rt
- `pub(crate) fn cube_row(index: u64) -> (Real, Real)` [contract]

### core/src/num/elementary/tables/exp.rt
- `pub(crate) fn power(steps: u64) -> (Real, Real)` [contract]
- `pub(crate) fn row(steps: u64) -> (u64, Real)` [contract]

### core/src/num/elementary/tables/log.rt
- `pub(crate) fn reciprocal(index: u64) -> (Real, Real, Real)` [contract]
- `pub(crate) fn binary_logarithm(index: u64) -> (Real, Real)` [contract]

### core/src/num/elementary/tables/narrow_exp.rt
- `pub(crate) const POWERS: &[[u32`

### core/src/num/elementary/tables/narrow_log.rt
- `pub(crate) fn exponent(top: u32) -> Real` [contract]
- `pub(crate) fn mark(j: u64) -> (Real, Real)` [contract]

### core/src/num/elementary/tables/narrow_power.rt
- `pub(crate) fn scaled_power(steps: u64) -> Real` [contract]

### core/src/num/elementary/tables/sine.rt
- `pub(crate) fn mark(steps: u64) -> (Double, Double)` [contract]

### core/src/num/elementary/tables.rt
- `pub(super) mod angles`
- `pub(super) mod arc`
- `pub(super) mod cube`
- `pub(super) mod exp`
- `pub(super) mod log`
- `pub(super) mod narrow_exp`
- `pub(super) mod narrow_log`
- `pub(super) mod narrow_power`
- `pub(super) mod sine`

### core/src/num/elementary/trig.rt
- `pub(super) const TINY: f64 = 3.725290298461914e-9`
- `pub(super) const SMALL: f64 = 0.25`
- `impl f64`
- `pub fn sin(self) -> f64` [contract]
- `pub fn cos(self) -> f64` [contract]
- `pub fn sin_cos(self) -> (f64, f64)` [contract]
- `pub fn tan(self) -> f64` [contract]
- `pub(super) struct Split`
- `pub(super) const CLOSE: Real = 3.0517578125e-5`
- `pub(super) fn nearest_mark(x: Real) -> Split` [contract]
- `pub(super) fn split_further(steps: u64, rest: Double) -> Split (result.steps, (result.rest.high, result.rest.low)) ≡ specs.trig_model.split_further steps (rest.high, rest.low) }` [contract]

### core/src/num/elementary.rt
- `pub(crate) mod lanes`

### core/src/num/endian.rt
- macro `integers!`
- `impl $T`
- `pub const fn to_ne_bytes(self) -> [u8`
- `pub const fn to_le(self) -> $T` [contract]
- `pub const fn from_le(value: $T) -> $T` [contract]
- `pub const fn to_be(self) -> $T let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) ( $bits_of bits self) ( $bits_of bits result) }` [contract]
- `pub const fn from_be(value: $T) -> $T let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) ( $bits_of bits value) ( $bits_of bits result) }` [contract]
- macro `from_bytes!`
- `impl $T`
- `pub const fn from_ne_bytes(bytes: [u8`
- `impl $Signed`
- `pub const fn from_ne_bytes(bytes: [u8`
- `impl usize`
- `pub const fn from_ne_bytes(bytes: [u8`
- `impl isize`
- `pub const fn from_ne_bytes(bytes: [u8`

### core/src/num/float_parts.rt
- `pub enum FpCategory`
- macro `float_parts!`
- `impl $T`
- `pub const fn is_normal(self) -> bool`
- `pub const fn is_subnormal(self) -> bool`
- `pub const fn to_le_bytes(self) -> [u8`
- `pub const fn to_be_bytes(self) -> [u8`
- `pub const fn to_ne_bytes(self) -> [u8`
- `pub const fn from_le_bytes(bytes: [u8`
- `pub const fn from_be_bytes(bytes: [u8`
- `pub const fn from_ne_bytes(bytes: [u8`
- `pub unsafe fn to_int_unchecked<Int>(self) -> Int where $T: FloatCast<Int>,`
- `pub fn abs_sub(self, other: $T) -> $T`
- `pub const fn algebraic_add(self, other: $T) -> $T`
- `pub const fn algebraic_sub(self, other: $T) -> $T`
- `pub const fn algebraic_mul(self, other: $T) -> $T`
- `pub const fn algebraic_div(self, other: $T) -> $T`
- `pub const fn algebraic_rem(self, other: $T) -> $T`

### core/src/num/float_values.rt
- macro `values!`
- `impl $T`
- `pub const fn signum(self) -> $T` [contract]
- `pub fn total_cmp(&self, other: &$T) -> Ordering` [contract]
- `pub fn div_euclid(self, other: $T) -> $T` [contract]
- `pub fn rem_euclid(self, other: $T) -> $T` [contract]
- `pub const fn classify(self) -> FpCategory elim result [ | types.Nan ↦ specs.floats.is_nan self ≡ true | types.Infinite ↦ specs.floats.IsInfinite self | types.Zero ↦ specs.floats.IsZero self | types.Subnormal ↦ specs.floats.IsSubnormal ( $format ) self | types.Normal ↦ specs.floats.IsNormal ( $format ) self ] }` [contract]
- `pub const fn next_up(self) -> $T` [contract]
- `pub const fn next_down(self) -> $T` [contract]
- `pub const fn midpoint(self, other: $T) -> $T` [contract]

### core/src/num/floats.rt
- macro `floats!`
- `impl $T`
- `pub(super) const fn or_nan(self) -> MaybeNan<$T>` [contract]
- `pub const fn is_finite(self) -> bool` [contract]
- `pub const fn is_infinite(self) -> bool` [contract]
- `pub const fn is_sign_negative(self) -> bool` [contract]
- `pub const fn is_sign_positive(self) -> bool` [contract]
- `pub const fn copysign(self, sign: $T) -> $T` [contract]
- `pub const fn min(self, other: $T) -> $T` [contract]
- `pub const fn max(self, other: $T) -> $T` [contract]
- `pub const fn floor(self) -> $T specs.f64.forget_nan_bits result ≡ specs.plain_floats.to_whole specs.plain_floats.toward_negative ( $format ) self }` [contract]
- `pub const fn ceil(self) -> $T specs.f64.forget_nan_bits result ≡ specs.plain_floats.to_whole specs.plain_floats.toward_positive ( $format ) self }` [contract]
- `pub const fn round(self) -> $T specs.f64.forget_nan_bits result ≡ specs.plain_floats.to_whole specs.plain_floats.ties_away ( $format ) self }` [contract]
- `pub const fn round_ties_even(self) -> $T specs.f64.forget_nan_bits result ≡ specs.plain_floats.to_whole specs.plain_floats.ties_even ( $format ) self }` [contract]
- `pub const fn trunc(self) -> $T specs.f64.forget_nan_bits result ≡ specs.plain_floats.to_whole specs.plain_floats.toward_zero ( $format ) self }` [contract]
- `pub const fn fract(self) -> $T` [contract]
- `pub const fn recip(self) -> $T` [contract]
- `pub const fn to_degrees(self) -> $T`
- `pub const fn to_radians(self) -> $T`
- `pub const fn mul_add(self, factor: $T, term: $T) -> $T specs.f64.NotNan (specs.plain_floats.mul_add ( $format ) self factor term) → result ≡ specs.plain_floats.mul_add ( $format ) self factor term }` [contract]
- `impl f32`
- `pub const fn abs(self) -> f32` [contract]
- `pub fn sqrt(self) -> f32` [contract]
- `pub const fn is_nan(self) -> bool` [contract]
- `pub const fn to_bits(self) -> u32` [contract]
- `pub const fn from_bits(bits: u32) -> f32` [contract]

### core/src/num/limits.rt
- `impl u8`
- `pub const MIN: u8 = 0`
- `pub const MAX: u8 = 0xff`
- `impl u16`
- `pub const MIN: u16 = 0`
- `pub const MAX: u16 = 0xffff`
- `impl u32`
- `pub const MIN: u32 = 0`
- `pub const MAX: u32 = 0xffff_ffff`
- `impl u64`
- `pub const MIN: u64 = 0`
- `pub const MAX: u64 = 0xffff_ffff_ffff_ffff`
- `impl u128`
- `pub const MIN: u128 = 0`
- `pub const MAX: u128 = 0xffff_ffff_ffff_ffff_ffff_ffff_ffff_ffff`
- `impl i8`
- `pub const MIN: i8 = -0x80`
- `pub const MAX: i8 = 0x7f`
- `impl i16`
- `pub const MIN: i16 = -0x8000`
- `pub const MAX: i16 = 0x7fff`
- `impl i32`
- `pub const MIN: i32 = -0x8000_0000`
- `pub const MAX: i32 = 0x7fff_ffff`
- `impl i64`
- `pub const MIN: i64 = -0x8000_0000_0000_0000`
- `pub const MAX: i64 = 0x7fff_ffff_ffff_ffff`
- `impl i128`
- `pub const MIN: i128 = -0x8000_0000_0000_0000_0000_0000_0000_0000`
- `pub const MAX: i128 = 0x7fff_ffff_ffff_ffff_ffff_ffff_ffff_ffff`
- `impl usize`
- `pub const MIN: usize = 0`
- `pub const MAX: usize = !0`
- `impl isize`
- `pub const MIN: isize = !isize::MAX`
- `pub const MAX: isize = (usize::MAX / 2) as isize`
- macro `functions!`
- `impl $T`
- `pub const fn min_value() -> $T`
- `pub const fn max_value() -> $T`
- `pub(crate) mod modules`
- macro `modules!`
- `pub mod $T`
- `pub const MIN: $T = $T::MIN`
- `pub const MAX: $T = $T::MAX`
- `impl f32`
- `pub const RADIX: u32 = 2`
- `pub const MANTISSA_DIGITS: u32 = 24`
- `pub const DIGITS: u32 = 6`
- `pub const MIN_EXP: i32 = -125`
- `pub const MAX_EXP: i32 = 128`
- `pub const MIN_10_EXP: i32 = -37`
- `pub const MAX_10_EXP: i32 = 38`
- `pub const MIN: f32 = -3.4028235e38`
- `pub const MAX: f32 = 3.4028235e38`
- `pub const MIN_POSITIVE: f32 = 1.1754944e-38`
- `pub const EPSILON: f32 = 1.1920929e-7`
- `pub const NAN: f32 = f32::from_bits(0x7fc0_0000)`
- `pub const INFINITY: f32 = 1.0 / 0.0`
- `pub const NEG_INFINITY: f32 = -1.0 / 0.0`
- `impl f64`
- `pub const RADIX: u32 = 2`
- `pub const MANTISSA_DIGITS: u32 = 53`
- `pub const DIGITS: u32 = 15`
- `pub const MIN_EXP: i32 = -1021`
- `pub const MAX_EXP: i32 = 1024`
- `pub const MIN_10_EXP: i32 = -307`
- `pub const MAX_10_EXP: i32 = 308`
- `pub const MIN: f64 = -1.7976931348623157e308`
- `pub const MAX: f64 = 1.7976931348623157e308`
- `pub const MIN_POSITIVE: f64 = 2.2250738585072014e-308`
- `pub const EPSILON: f64 = 2.220446049250313e-16`
- `pub const NAN: f64 = f64::from_bits(0x7ff8_0000_0000_0000)`
- `pub const INFINITY: f64 = 1.0 / 0.0`
- `pub const NEG_INFINITY: f64 = -1.0 / 0.0`

### core/src/num/long.rt
- macro `overflowing_mul!`
- macro `unless_long!`
- `pub(super) use`
- `pub(super) const fn overflowing_mul_u128(a: u128, b: u128) -> (u128, bool)` [contract]
- `pub(super) const fn carrying_mul_add_u128(a: u128, b: u128, carry: u128, term: u128) -> (u128, u128)` [contract]
- `pub(super) const fn product_overflows_i128(a: i128, b: i128) -> bool` [contract]

### core/src/num/maybe_nan.rt
- macro `operator!`
- `impl $Trait for MaybeNan<$T>`
- `impl $Assign for MaybeNan<$T>`
- macro `of_one_format!`
- `impl Neg for MaybeNan<$T>`
- `impl From<$T> for MaybeNan<$T>`
- `impl From<MaybeNan<f32>> for MaybeNan<f64>`
- `impl FloatCast<MaybeNan<f64>> for MaybeNan<f32>`
- `impl FloatCast<MaybeNan<f32>> for MaybeNan<f64>`
- macro `from_integers!`
- `impl FloatCast<MaybeNan<$T>> for $Int`
- macro `to_integers!`
- `impl FloatCast<$Int> for MaybeNan<$T>`
- macro `to_wide_integers!`
- `impl FloatCast<$Int> for MaybeNan<$T>`

### core/src/num/nonzero/casts.rt
- `impl<T: Integer + Overflow, U: Integer + TryFrom<T, Error: Drop>> TryFrom<NonZero<T>> for NonZero<U>`
- macro `lossless!`
- `impl From<NonZero<$From>> for NonZero<$To>`

### core/src/num/nonzero/signed.rt
- macro `signed!`
- `impl NonZero<$T>`
- `pub const fn count_ones(self) -> NonZero<u32> $at usize_bits λ bits. (result ≡ specs.bits.count_ones bits (specs.int.unsigned bits self)) × result ≤ bits }` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn is_positive(self) -> bool` [contract]
- `pub const fn is_negative(self) -> bool` [contract]
- `pub const fn cast_unsigned(self) -> NonZero<$Unsigned>` [contract]
- `pub const fn checked_mul(self, other: Self) -> Option<Self> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self *ℤ other)) (self *ℤ other) }` [contract]
- `pub const fn saturating_mul(self, other: Self) -> Self` [contract]
- `pub const fn checked_pow(self, exponent: u32) -> Option<Self> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (specs.int.power self exponent)) (specs.int.power self exponent) }` [contract]
- `pub const fn saturating_pow(self, exponent: u32) -> Self` [contract]
- `pub const fn abs(self) -> Self panics_only_if` [contract]
- `pub const fn unsigned_abs(self) -> NonZero<$Unsigned>` [contract]
- `pub const fn checked_abs(self) -> Option<Self> $at usize_bits λ bits. specs.int.SomeIf result (¬ (self ≡ specs.int.least bits)) (pos (specs.int.magnitude self)) }` [contract]
- `pub const fn overflowing_abs(self) -> (Self, bool) $at usize_bits λ bits. result.0 ≡ specs.int.wrapped bits (pos (specs.int.magnitude self)) }` [contract]
- `pub const fn saturating_abs(self) -> Self $at usize_bits λ bits. result ≡ specs.int.saturated bits (pos (specs.int.magnitude self)) }` [contract]
- `pub const fn wrapping_abs(self) -> Self` [contract]
- `pub const fn checked_neg(self) -> Option<Self> $at usize_bits λ bits. specs.int.SomeIf result (¬ (self ≡ specs.int.least bits)) (specs.int.negated self) }` [contract]
- `pub const fn overflowing_neg(self) -> (Self, bool)` [contract]
- `pub const fn saturating_neg(self) -> Self` [contract]
- `pub const fn wrapping_neg(self) -> Self` [contract]
- `impl Neg for NonZero<$T>`
- `impl<'a> Neg for &'a NonZero<$T>`

### core/src/num/nonzero/unions.rt
- macro `integers!`
- `impl NonZero<$T>`
- `pub const BITS: u32 = $T::BITS`
- `impl BitOr for NonZero<$T>`
- `impl BitOr<$T> for NonZero<$T>`
- `impl BitOr<NonZero<$T>> for $T`
- `impl BitOrAssign for NonZero<$T>`
- `impl BitOrAssign<$T> for NonZero<$T>`

### core/src/num/nonzero/unsigned.rt
- macro `unsigned!`
- `impl NonZero<$T>`
- `pub const fn count_ones(self) -> NonZero<u32>` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn checked_add(self, other: $T) -> Option<Self>` [contract]
- `pub const fn saturating_add(self, other: $T) -> Self` [contract]
- `pub const fn checked_mul(self, other: Self) -> Option<Self>` [contract]
- `pub const fn saturating_mul(self, other: Self) -> Self` [contract]
- `pub const fn checked_pow(self, exponent: u32) -> Option<Self> $at usize_bits λ bits. specs.int.SomeIf result (self ^ exponent < 2 ^ bits) (self ^ exponent) }` [contract]
- `pub const fn saturating_pow(self, exponent: u32) -> Self` [contract]
- `pub const fn is_power_of_two(self) -> bool` [contract]
- `pub const fn checked_next_power_of_two(self) -> Option<Self> $at usize_bits λ bits. elim result [ | Some power ↦ specs.unsigned.IsNextPowerOfTwo self power | None ↦ 2 ^ bits / 2 < self ] }` [contract]
- `pub const fn ilog2(self) -> u32` [contract]
- `pub const fn ilog10(self) -> u32` [contract]
- `pub const fn isqrt(self) -> Self` [contract]
- `pub const fn midpoint(self, other: Self) -> Self` [contract]
- `pub const fn div_ceil(self, other: Self) -> Self` [contract]
- `pub const fn cast_signed(self) -> NonZero<$Signed>` [contract]
- `impl Div<NonZero<$T>> for $T`
- `impl Rem<NonZero<$T>> for $T`
- `impl DivAssign<NonZero<$T>> for $T`
- `impl RemAssign<NonZero<$T>> for $T`

### core/src/num/nonzero.rt
- `pub trait Integer: Copy`
- `pub struct NonZero<T: Integer>(T::Inner)`
- `impl<T: Integer> Model for NonZero<T>`
- `impl<T: Integer> NonZero<T>`
- `pub const fn new(value: T) -> Option<NonZero<T>>` [contract]
- `pub const unsafe fn new_unchecked(value: T) -> NonZero<T>` [contract]
- `pub const fn get(self) -> T` [contract]
- `impl<T: Integer> Copy for NonZero<T>`
- `impl<T: Integer + PartialEq> PartialEq for NonZero<T>`
- `impl<T: Integer + Eq> Eq for NonZero<T>`
- `impl<T: Integer + PartialOrd> PartialOrd for NonZero<T>`
- `impl<T: Integer + Ord> Ord for NonZero<T>`
- `impl<T: Integer + Hash> Hash for NonZero<T>`
- `impl<T: Integer + FromStr<Err = ParseIntError>> FromStr for NonZero<T>`
- macro `inner!`
- `pub struct $Inner($T)`
- `unsafe impl Owns for $Inner`
- `impl $Inner`
- `impl Copy for $Inner`
- `unsafe impl Send for $Inner`
- `unsafe impl Sync for $Inner`
- `impl Integer for $T`
- macro `integers!`
- `pub type $Alias = NonZero<$T>`
- `impl From<NonZero<$T>> for $T`
- `impl TryFrom<$T> for NonZero<$T>`
- `impl NonZero<$T>`
- `pub const MIN: Self = NonZero(<$T as Integer>::Inner::MIN)`
- `pub const MAX: Self = NonZero(<$T as Integer>::Inner::MAX)`

### core/src/num/overflow.rt
- `pub trait Overflow`
- macro `overflow!`
- `impl Overflow for $T`

### core/src/num/partial.rt
- macro `floats!`
- `impl $T`
- `pub const fn clamp(self, least: $T, greatest: $T) -> $T panics_only_if` [contract]

### core/src/num/primitive.rt
- `pub type Bool = bool`
- `pub type Char = char`
- `pub type F32 = f32`
- `pub type F64 = f64`
- `pub type I8 = i8`
- `pub type I16 = i16`
- `pub type I32 = i32`
- `pub type I64 = i64`
- `pub type I128 = i128`
- `pub type Isize = isize`
- `pub type U8 = u8`
- `pub type U16 = u16`
- `pub type U32 = u32`
- `pub type U64 = u64`
- `pub type U128 = u128`
- `pub type Usize = usize`
- `pub use named::`
- `pub use named::`
- `pub use named::`

### core/src/num/remainder.rt
- macro `remainder!`
- `pub(crate) const fn $remainder(x: $T, y: $T) -> $T` [contract]

### core/src/num/signed/arithmetic.rt
- macro `arithmetic!`
- `impl $T`
- `pub const fn wrapping_add(self, other: $T) -> $T` [contract]
- `pub const fn wrapping_sub(self, other: $T) -> $T` [contract]
- `pub const fn wrapping_mul(self, other: $T) -> $T` [contract]
- `pub const fn overflowing_add(self, other: $T) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (self +ℤ other)) }` [contract]
- `pub const fn overflowing_sub(self, other: $T) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (self -ℤ other)) }` [contract]
- `pub const fn overflowing_mul(self, other: $T) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (self *ℤ other)) }` [contract]
- `pub const fn checked_add(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self +ℤ other)) (self +ℤ other) }` [contract]
- `pub const fn checked_sub(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self -ℤ other)) (self -ℤ other) }` [contract]
- `pub const fn checked_mul(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self *ℤ other)) (self *ℤ other) }` [contract]
- `pub const fn strict_add(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_sub(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_mul(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn saturating_add(self, other: $T) -> $T` [contract]
- `pub const fn saturating_sub(self, other: $T) -> $T` [contract]
- `pub const fn saturating_mul(self, other: $T) -> $T` [contract]
- `pub const fn midpoint(self, other: $T) -> $T` [contract]

### core/src/num/signed/dividing.rt
- macro `dividing!`
- `impl $T`
- `pub const fn checked_div(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.CanDivide bits self other) (specs.int.quotient self other) }` [contract]
- `pub const fn checked_rem(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.CanDivide bits self other) (specs.int.remainder self other) } ¬ (result ≡ None) → $at usize_bits λ bits. specs.int.Fits bits (specs.int.quotient self other) }` [contract]
- `pub const fn strict_div(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_rem(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn checked_div_euclid(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.CanDivide bits self other) (specs.int.div_euclid self other) }` [contract]
- `pub const fn checked_rem_euclid(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.CanDivide bits self other) (specs.int.rem_euclid self other) } ¬ (result ≡ None) → $at usize_bits λ bits. specs.int.Fits bits (specs.int.quotient self other) }` [contract]
- `pub const fn div_euclid(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn rem_euclid(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn wrapping_div(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn wrapping_rem(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn overflowing_div(self, other: $T) -> ($T, bool) $at usize_bits λ bits. result.0 ≡ specs.int.wrapped bits (specs.int.quotient self other) } $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.CanDivide bits self other) } result.1 ≡ false → $at usize_bits λ bits. specs.int.Fits bits (specs.int.quotient self other) } panics_only_if` [contract]
- `pub const fn overflowing_rem(self, other: $T) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.CanDivide bits self other) } result.1 ≡ false → $at usize_bits λ bits. specs.int.Fits bits (specs.int.quotient self other) } panics_only_if` [contract]
- `pub const fn saturating_div(self, other: $T) -> $T $at usize_bits λ bits. result ≡ specs.int.saturated bits (specs.int.quotient self other) } panics_only_if` [contract]
- macro `operators!`
- `impl $T`

### core/src/num/signed/mixed.rt
- macro `mixed!`
- `impl $T`
- `pub const fn wrapping_add_unsigned(self, other: $Unsigned) -> $T` [contract]
- `pub const fn overflowing_add_unsigned(self, other: $Unsigned) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (self +ℤ pos other)) }` [contract]
- `pub const fn checked_add_unsigned(self, other: $Unsigned) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self +ℤ pos other)) (self +ℤ pos other) }` [contract]
- `pub const fn strict_add_unsigned(self, other: $Unsigned) -> $T panics_only_if` [contract]
- `pub const fn saturating_add_unsigned(self, other: $Unsigned) -> $T` [contract]
- `pub const fn wrapping_sub_unsigned(self, other: $Unsigned) -> $T` [contract]
- `pub const fn overflowing_sub_unsigned(self, other: $Unsigned) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (self -ℤ pos other)) }` [contract]
- `pub const fn checked_sub_unsigned(self, other: $Unsigned) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (self -ℤ pos other)) (self -ℤ pos other) }` [contract]
- `pub const fn strict_sub_unsigned(self, other: $Unsigned) -> $T panics_only_if` [contract]
- `pub const fn saturating_sub_unsigned(self, other: $Unsigned) -> $T` [contract]

### core/src/num/signed/ones.rt
- macro `ones!`
- `impl $T`
- `pub const fn lowest_one(self) -> Option<u32>` [contract]
- `pub const fn highest_one(self) -> Option<u32> $at usize_bits λ bits. let n = specs.int.unsigned bits self in specs.unsigned.IsLog result (0 < n) 2 n }` [contract]
- `pub const fn isolate_lowest_one(self) -> $T`
- `pub const fn isolate_highest_one(self) -> $T`

### core/src/num/signed/powers.rt
- macro `powers!`
- `impl $T`
- `pub const fn wrapping_pow(self, exponent: u32) -> $T` [contract]
- `pub const fn overflowing_pow(self, exponent: u32) -> ($T, bool) $at usize_bits λ bits. result.0 ≡ specs.int.wrapped bits (specs.int.power self exponent) } $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.int.Fits bits (specs.int.power self exponent)) }` [contract]
- `pub const fn checked_pow(self, exponent: u32) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (specs.int.power self exponent)) (specs.int.power self exponent) }` [contract]
- `pub const fn saturating_pow(self, exponent: u32) -> $T` [contract]
- `pub const fn pow(self, exponent: u32) -> $T panics_only_if` [contract]
- `pub const fn strict_pow(self, exponent: u32) -> $T panics_only_if` [contract]
- `pub const fn checked_ilog(self, base: $T) -> Option<u32> specs.unsigned.IsLog result (pos 0 <ℤ self × pos 2 ≤ℤ base) (specs.int.magnitude base) (specs.int.magnitude self) }` [contract]
- `pub const fn checked_ilog2(self) -> Option<u32>` [contract]
- `pub const fn checked_ilog10(self) -> Option<u32>` [contract]
- `pub const fn ilog(self, base: $T) -> u32 specs.unsigned.IsLog (Some result) (pos 0 <ℤ self × pos 2 ≤ℤ base) (specs.int.magnitude base) (specs.int.magnitude self) } panics_only_if` [contract]
- `pub const fn ilog2(self) -> u32 panics_only_if` [contract]
- `pub const fn ilog10(self) -> u32 panics_only_if` [contract]
- `pub const fn checked_isqrt(self) -> Option<$T>` [contract]
- `pub const fn isqrt(self) -> $T panics_only_if` [contract]

### core/src/num/signed/shifts.rt
- macro `shifts!`
- `impl $T`
- `pub const fn wrapping_shl(self, amount: u32) -> $T` [contract]
- `pub const fn overflowing_shl(self, amount: u32) -> ($T, bool)` [contract]
- `pub const fn checked_shl(self, amount: u32) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (amount < bits) (specs.int.shifted_left bits self amount) }` [contract]
- `pub const fn strict_shl(self, amount: u32) -> $T panics_only_if` [contract]
- `pub const fn unbounded_shl(self, amount: u32) -> $T $at usize_bits λ bits. result ≡ cond (ltb amount bits) (specs.int.shifted_left bits self amount) (pos 0) }` [contract]
- `pub const fn wrapping_shr(self, amount: u32) -> $T` [contract]
- `pub const fn overflowing_shr(self, amount: u32) -> ($T, bool)` [contract]
- `pub const fn checked_shr(self, amount: u32) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (amount < bits) (specs.int.shifted_right self amount) }` [contract]
- `pub const fn strict_shr(self, amount: u32) -> $T panics_only_if` [contract]
- `pub const fn unbounded_shr(self, amount: u32) -> $T` [contract]

### core/src/num/signed/signs.rt
- macro `signs!`
- `impl $T`
- `pub const fn cast_unsigned(self) -> $Unsigned` [contract]
- `pub const fn signum(self) -> $T` [contract]
- `pub const fn is_positive(self) -> bool` [contract]
- `pub const fn is_negative(self) -> bool` [contract]
- `pub const fn unsigned_abs(self) -> $Unsigned` [contract]
- `pub const fn abs_diff(self, other: $T) -> $Unsigned` [contract]
- `pub const fn abs(self) -> $T panics_only_if` [contract]
- `pub const fn wrapping_abs(self) -> $T` [contract]
- `pub const fn overflowing_abs(self) -> ($T, bool) $at usize_bits λ bits. result.0 ≡ specs.int.wrapped bits (pos (specs.int.magnitude self)) } $at usize_bits λ bits. specs.int.TrueIf result.1 (self ≡ specs.int.least bits) } result.1 ≡ false → $at usize_bits λ bits. specs.int.Fits bits (specs.int.negated self) }` [contract]
- `pub const fn checked_abs(self) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (¬ (self ≡ specs.int.least bits)) (pos (specs.int.magnitude self)) }` [contract]
- `pub const fn strict_abs(self) -> $T panics_only_if` [contract]
- `pub const fn saturating_abs(self) -> $T` [contract]
- `pub const fn wrapping_neg(self) -> $T` [contract]
- `pub const fn overflowing_neg(self) -> ($T, bool) $at usize_bits λ bits. specs.int.TrueIf result.1 (self ≡ specs.int.least bits) } result.1 ≡ false → $at usize_bits λ bits. specs.int.Fits bits (specs.int.negated self) }` [contract]
- `pub const fn checked_neg(self) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (¬ (self ≡ specs.int.least bits)) (specs.int.negated self) }` [contract]
- `pub const fn strict_neg(self) -> $T panics_only_if` [contract]
- `pub const fn saturating_neg(self) -> $T` [contract]

### core/src/num/signed/unchecked.rt
- macro `unchecked!`
- `impl $T`
- `pub const unsafe fn unchecked_add(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_sub(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_mul(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_neg(self) -> $T` [contract]
- `pub const unsafe fn unchecked_shl(self, amount: u32) -> $T` [contract]
- `pub const unsafe fn unchecked_shr(self, amount: u32) -> $T` [contract]

### core/src/num/signed/within.rt
- macro `within!`
- `impl $T`
- `pub(crate) const fn can_divide(self, other: $T, most: $T) -> bool specs.int.TrueIf result (¬ (other ≡ pos 0) × specs.int.Within most (specs.int.quotient self other)) } specs.int.TrueIf result (¬ (other ≡ pos 0) × ¬ ((self ≡ specs.int.negated most -ℤ pos 1) × (other ≡ specs.int.negated (pos 1)))) }` [contract]
- `pub(crate) const fn only_if(self, condition: bool) -> $T` [contract]
- `pub(crate) const fn or_end(exact: Option<$T>, is_negative: bool, most: $T) -> $T result ≡ elim exact [ | Some it ↦ it | None ↦ cond is_negative (specs.int.negated most -ℤ pos 1) most ] }` [contract]

### core/src/num/signed.rt
- macro `each_signed!`

### core/src/num/unsigned/arithmetic.rt
- macro `arithmetic!`
- `impl $T`
- `pub const fn wrapping_add(self, other: $T) -> $T` [contract]
- `pub const fn wrapping_sub(self, other: $T) -> $T` [contract]
- `pub const fn wrapping_mul(self, other: $T) -> $T` [contract]
- `pub const fn wrapping_neg(self) -> $T` [contract]
- `pub const fn overflowing_add(self, other: $T) -> ($T, bool)` [contract]
- `pub const fn overflowing_sub(self, other: $T) -> ($T, bool)` [contract]
- `pub const fn overflowing_mul(self, other: $T) -> ($T, bool)` [contract]
- `pub const fn overflowing_neg(self) -> ($T, bool)` [contract]
- `pub const fn checked_add(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_sub(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_mul(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_neg(self) -> Option<$T>` [contract]
- `pub const fn strict_add(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_sub(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_mul(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_neg(self) -> $T panics_only_if` [contract]
- `pub const fn saturating_add(self, other: $T) -> $T spec` [contract]
- `pub const fn saturating_sub(self, other: $T) -> $T` [contract]
- `pub const fn saturating_mul(self, other: $T) -> $T` [contract]
- `pub const fn abs_diff(self, other: $T) -> $T` [contract]
- `pub const fn midpoint(self, other: $T) -> $T` [contract]
- `pub(crate) const fn product_up_to(self, other: $T, most: $T) -> Option<$T>` [contract]

### core/src/num/unsigned/carrying.rt
- macro `at_64_bits!`
- macro `carrying!`
- `impl $T`
- `pub const fn carrying_add(self, other: $T, carry: bool) -> ($T, bool)` [contract]
- `pub const fn borrowing_sub(self, other: $T, borrow: bool) -> ($T, bool)` [contract]
- `pub const fn carrying_mul(self, other: $T, carry: $T) -> ($T, $T)` [contract]
- `pub const fn carrying_mul_add(self, other: $T, carry: $T, term: $T) -> ($T, $T)` [contract]

### core/src/num/unsigned/dividing.rt
- macro `dividing!`
- `impl $T`
- `pub const fn checked_div(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_rem(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_div_euclid(self, other: $T) -> Option<$T>` [contract]
- `pub const fn checked_rem_euclid(self, other: $T) -> Option<$T>` [contract]
- `pub const fn div_euclid(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn rem_euclid(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn div_ceil(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn wrapping_div(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn wrapping_rem(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn saturating_div(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_div(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn strict_rem(self, other: $T) -> $T panics_only_if` [contract]
- `pub const fn overflowing_div(self, other: $T) -> ($T, bool) panics_only_if` [contract]
- `pub const fn overflowing_rem(self, other: $T) -> ($T, bool) panics_only_if` [contract]
- `pub const fn is_multiple_of(self, other: $T) -> bool` [contract]
- `pub const fn checked_next_multiple_of(self, other: $T) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result ((0 < other) × (specs.unsigned.next_multiple_of self other < 2 ^ bits)) (specs.unsigned.next_multiple_of self other) }` [contract]
- `pub const fn next_multiple_of(self, other: $T) -> $T panics_only_if` [contract]
- macro `operators!`
- `impl $T`

### core/src/num/unsigned/logarithms.rt
- `pub(crate) const fn ten_to(exponent: u32) -> u64` [contract]
- macro `logarithms!`
- `impl $T`
- `pub(super) const fn decimal_place(self) -> u32` [contract]

### core/src/num/unsigned/mixed.rt
- macro `mixed!`
- `impl $T`
- `pub const fn cast_signed(self) -> $Signed` [contract]
- `pub const fn wrapping_add_signed(self, other: $Signed) -> $T` [contract]
- `pub const fn overflowing_add_signed(self, other: $Signed) -> ($T, bool) $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.unsigned.Fits (2 ^ bits) (pos self +ℤ other)) }` [contract]
- `pub const fn checked_add_signed(self, other: $Signed) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.unsigned.Fits (2 ^ bits) (pos self +ℤ other)) (specs.int.magnitude (pos self +ℤ other)) }` [contract]
- `pub const fn strict_add_signed(self, other: $Signed) -> $T panics_only_if` [contract]
- `pub const fn saturating_add_signed(self, other: $Signed) -> $T` [contract]
- `pub const fn wrapping_sub_signed(self, other: $Signed) -> $T` [contract]
- `pub const fn overflowing_sub_signed(self, other: $Signed) -> ($T, bool) $at usize_bits λ bits. result.0 ≡ (self + 2 ^ bits - specs.int.unsigned bits other) % 2 ^ bits } $at usize_bits λ bits. specs.int.FalseIf result.1 (specs.unsigned.Fits (2 ^ bits) (pos self -ℤ other)) }` [contract]
- `pub const fn checked_sub_signed(self, other: $Signed) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (specs.unsigned.Fits (2 ^ bits) (pos self -ℤ other)) (specs.int.magnitude (pos self -ℤ other)) }` [contract]
- `pub const fn checked_signed_diff(self, other: $T) -> Option<$Signed> $at usize_bits λ bits. specs.int.SomeIf result (specs.int.Fits bits (pos self -ℤ pos other)) (pos self -ℤ pos other) }` [contract]
- `pub const fn strict_sub_signed(self, other: $Signed) -> $T panics_only_if` [contract]
- `pub const fn saturating_sub_signed(self, other: $Signed) -> $T` [contract]

### core/src/num/unsigned/ones.rt
- macro `ones!`
- `impl $T`
- `pub const fn lowest_one(self) -> Option<u32>` [contract]
- `pub const fn highest_one(self) -> Option<u32>` [contract]
- `pub const fn isolate_lowest_one(self) -> $T`
- `pub const fn isolate_highest_one(self) -> $T`
- `pub const fn bit_width(self) -> u32` [contract]

### core/src/num/unsigned/places.rt
- macro `highest_place!`
- `impl $T`
- `pub(crate) const fn highest_place(self) -> u32` [contract]
- `impl u128`
- `pub(crate) const fn highest_place(self) -> u32` [contract]

### core/src/num/unsigned/powers.rt
- macro `powers!`
- `impl $T`
- `pub const fn wrapping_pow(self, exponent: u32) -> $T` [contract]
- `pub const fn overflowing_pow(self, exponent: u32) -> ($T, bool)` [contract]
- `pub const fn checked_pow(self, exponent: u32) -> Option<$T>` [contract]
- `pub const fn saturating_pow(self, exponent: u32) -> $T` [contract]
- `pub const fn pow(self, exponent: u32) -> $T panics_only_if` [contract]
- `pub const fn strict_pow(self, exponent: u32) -> $T panics_only_if` [contract]
- `pub(crate) const fn power_up_to(self, exponent: u32, most: $T) -> Option<$T>` [contract]
- `pub const fn checked_ilog(self, base: $T) -> Option<u32>` [contract]
- `pub const fn checked_ilog2(self) -> Option<u32>` [contract]
- `pub const fn checked_ilog10(self) -> Option<u32>` [contract]
- `pub const fn ilog(self, base: $T) -> u32 panics_only_if` [contract]
- `pub const fn ilog2(self) -> u32 panics_only_if` [contract]
- `pub const fn ilog10(self) -> u32 panics_only_if` [contract]
- `pub const fn isqrt(self) -> $T` [contract]
- `pub const fn is_power_of_two(self) -> bool` [contract]
- `pub const fn checked_next_power_of_two(self) -> Option<$T> $at usize_bits λ bits. elim result [ | Some power ↦ specs.unsigned.IsNextPowerOfTwo self power | None ↦ 2 ^ bits / 2 < self ] }` [contract]
- `pub const fn next_power_of_two(self) -> $T panics_only_if` [contract]

### core/src/num/unsigned/roots.rt
- macro `roots!`
- `impl $T`
- `pub(super) const fn root(self) -> $T` [contract]

### core/src/num/unsigned/shifts.rt
- macro `shifts!`
- `impl $T`
- `pub const fn wrapping_shl(self, amount: u32) -> $T` [contract]
- `pub const fn overflowing_shl(self, amount: u32) -> ($T, bool)` [contract]
- `pub const fn checked_shl(self, amount: u32) -> Option<$T> $at usize_bits λ bits. specs.int.SomeIf result (amount < bits) ((self * 2 ^ amount) % 2 ^ bits) }` [contract]
- `pub const fn strict_shl(self, amount: u32) -> $T panics_only_if` [contract]
- `pub const fn unbounded_shl(self, amount: u32) -> $T` [contract]
- `pub const fn wrapping_shr(self, amount: u32) -> $T` [contract]
- `pub const fn overflowing_shr(self, amount: u32) -> ($T, bool)` [contract]
- `pub const fn checked_shr(self, amount: u32) -> Option<$T>` [contract]
- `pub const fn strict_shr(self, amount: u32) -> $T panics_only_if` [contract]
- `pub const fn unbounded_shr(self, amount: u32) -> $T` [contract]

### core/src/num/unsigned/unchecked.rt
- macro `unchecked!`
- `impl $T`
- `pub const unsafe fn unchecked_add(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_sub(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_mul(self, other: $T) -> $T` [contract]
- `pub const unsafe fn unchecked_shl(self, amount: u32) -> $T` [contract]
- `pub const unsafe fn unchecked_shr(self, amount: u32) -> $T` [contract]

### core/src/num/unsigned.rt
- `pub(super) mod logarithms`
- macro `each_unsigned!`

### core/src/num/wide.rt
- `impl u128`
- `pub const BITS: u32 = 128`
- `pub const fn count_ones(self) -> u32` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn rotate_left(self, amount: u32) -> u128` [contract]
- `pub const fn rotate_right(self, amount: u32) -> u128` [contract]
- `pub const fn swap_bytes(self) -> u128` [contract]
- `pub const fn reverse_bits(self) -> u128` [contract]
- `pub const fn to_le_bytes(self) -> [u8`
- `pub const fn from_le_bytes(bytes: [u8`
- `impl i128`
- `pub const fn count_ones(self) -> u32` [contract]
- `pub const fn leading_zeros(self) -> u32` [contract]
- `pub const fn trailing_zeros(self) -> u32` [contract]
- `pub const fn rotate_left(self, amount: u32) -> i128` [contract]
- `pub const fn rotate_right(self, amount: u32) -> i128` [contract]
- `pub const fn swap_bytes(self) -> i128` [contract]
- `pub const fn reverse_bits(self) -> i128` [contract]

### core/src/num/wrappers/borrowed.rt
- macro `binary!`
- `impl<'a, T: Copy> $Trait<&'a $Wrapper<T>> for $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- `impl<'a, T: Copy> $Trait<$Wrapper<T>> for &'a $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- `impl<'a, 'b, T: Copy> $Trait<&'b $Wrapper<T>> for &'a $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- `impl<'a, T: Copy> $Assign<&'a $Wrapper<T>> for $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- `impl<'a, T: Copy> $Assign<&'a T> for $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- macro `unary!`
- `impl<'a, T: Copy> $Trait for &'a $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- macro `shifts!`
- `impl<'a, T: Copy> $Trait<&'a usize> for Wrapping<T> where Wrapping<T>: $Trait<usize, Output = Wrapping<T>>,`
- `impl<'a, T: Copy> $Trait<usize> for &'a Wrapping<T> where Wrapping<T>: $Trait<usize, Output = Wrapping<T>>,`
- `impl<'a, 'b, T: Copy> $Trait<&'b usize> for &'a Wrapping<T> where Wrapping<T>: $Trait<usize, Output = Wrapping<T>>,`
- `impl<'a, T: Copy> $Assign<&'a usize> for Wrapping<T> where Wrapping<T>: $Trait<usize, Output = Wrapping<T>>,`

### core/src/num/wrappers/methods.rt
- macro `integers!`
- `impl Saturating<$T>`
- `pub const MIN: Self = Saturating($T::MIN)`
- `pub const MAX: Self = Saturating($T::MAX)`
- `pub const BITS: u32 = $T::BITS`
- `pub const fn count_ones(self) -> u32 let bits = $width usize_bits in (result ≡ specs.bits.count_ones bits ( $bits_of bits self.field-0)) × result ≤ bits }` [contract]
- `pub const fn count_zeros(self) -> u32 let bits = $width usize_bits in result + specs.bits.count_ones bits ( $bits_of bits self.field-0) ≡ bits }` [contract]
- `pub const fn leading_zeros(self) -> u32 let bits = $width usize_bits in specs.bits.LeadingZeros bits ( $bits_of bits self.field-0) result }` [contract]
- `pub const fn trailing_zeros(self) -> u32 let bits = $width usize_bits in specs.bits.TrailingZeros bits ( $bits_of bits self.field-0) result }` [contract]
- `pub const fn rotate_left(self, amount: u32) -> Self let bits = $width usize_bits in result.field-0 ≡ $of_bits bits (specs.bits.rotate_left bits ( $bits_of bits self.field-0) amount) }` [contract]
- `pub const fn rotate_right(self, amount: u32) -> Self let bits = $width usize_bits in result.field-0 ≡ $of_bits bits (specs.bits.rotate_right bits ( $bits_of bits self.field-0) amount) }` [contract]
- `pub const fn reverse_bits(self) -> Self let bits = $width usize_bits in specs.bit_order.ReversesBits bits ( $bits_of bits self.field-0) ( $bits_of bits result.field-0) }` [contract]
- `pub const fn swap_bytes(self) -> Self let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) ( $bits_of bits self.field-0) ( $bits_of bits result.field-0) }` [contract]
- `pub const fn to_be(self) -> Self let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) ( $bits_of bits self.field-0) ( $bits_of bits result.field-0) }` [contract]
- `pub const fn from_be(value: Self) -> Self let bits = $width usize_bits in specs.bit_order.SwapsBytes (bits / 8) ( $bits_of bits value.field-0) ( $bits_of bits result.field-0) }` [contract]
- `pub const fn to_le(self) -> Self` [contract]
- `pub const fn from_le(value: Self) -> Self` [contract]
- `impl Wrapping<$T>`
- `pub const fn reverse_bits(self) -> Self let bits = $width usize_bits in specs.bit_order.ReversesBits bits ( $bits_of bits self.field-0) ( $bits_of bits result.field-0) }` [contract]
- macro `unsigned!`
- `impl Saturating<$T>`
- `pub const fn pow(self, exponent: u32) -> Self` [contract]
- `pub const fn is_power_of_two(self) -> bool` [contract]
- macro `signed!`
- `impl Saturating<$T>`
- `pub const fn pow(self, exponent: u32) -> Self $at usize_bits λ bits. result.field-0 ≡ specs.int.saturated bits (specs.int.power self.field-0 exponent) }` [contract]
- `pub const fn abs(self) -> Self $at usize_bits λ bits. result.field-0 ≡ specs.int.saturated bits (pos (specs.int.magnitude self.field-0)) }` [contract]
- `pub const fn signum(self) -> Self` [contract]
- `pub const fn is_positive(self) -> bool` [contract]
- `pub const fn is_negative(self) -> bool` [contract]
- `impl Neg for Saturating<$T>`

### core/src/num/wrappers.rt
- `pub struct Wrapping<T>(pub T)`
- `pub struct Saturating<T>(pub T)`
- macro `default!`
- `impl<T: Default> Default for $Wrapper<T>`
- macro `arithmetic!`
- `impl $Trait for $Wrapper<$T>`
- macro `dividing!`
- `impl $Trait for $Wrapper<$T>`
- macro `only_wrapping!`
- `impl Neg for Wrapping<$T>`
- `impl Shl<usize> for Wrapping<$T>`
- `impl Shr<usize> for Wrapping<$T>`
- macro `bitwise!`
- `impl<T: Not<Output = T>> Not for $Wrapper<T>`
- macro `assign!`
- `impl<T: Copy> $Assign for $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- `impl<T: Copy> $Assign<T> for $Wrapper<T> where $Bounded: $Trait<Output = $Bounded>,`
- macro `shift_assign!`
- `impl<T: Copy> $Assign<usize> for Wrapping<T> where Wrapping<T>: $Trait<usize, Output = Wrapping<T>>,`
- macro `accumulate!`
- `impl<T: $Total> $Total for Wrapping<T> where Wrapping<T>: $Trait<Output = Wrapping<T>>,`
- `impl<'a, T: $Total + Copy + 'a> $Total<&'a Wrapping<T>> for Wrapping<T> where Wrapping<T>: $Trait<Output = Wrapping<T>>,`
- macro `accumulate_unsigned!`
- `impl $Total for Saturating<$T>`
- `impl<'a> $Total<&'a Saturating<$T>> for Saturating<$T>`

### core/src/num.rt
- `pub mod casts`
- `pub(crate) mod constants`
- `pub(crate) mod elementary`
- `pub(crate) mod limits`
- `pub(crate) mod overflow`
- `pub mod primitive`
- `pub(crate) mod remainder`
- `pub use float_parts::FpCategory`
- `pub use crate::str::parse::`
- `pub use crate::str::parse_float::`
- `pub use nonzero::`
- `pub(crate) use unsigned::logarithms::ten_to`
- `pub use wrappers::`
- `pub struct TryFromIntError(pub(crate) IntErrorKind)`
- `impl TryFromIntError`
- `pub const fn kind(&self) -> &IntErrorKind` [contract]
- `impl f64`
- `pub fn rounded_from(number: i64) -> f64` [contract]
- `pub fn sqrt(self) -> f64` [contract]
- `pub const fn abs(self) -> f64` [contract]
- `pub const fn is_nan(self) -> bool` [contract]
- `pub const fn to_bits(self) -> u64` [contract]
- `pub const fn from_bits(bits: u64) -> f64` [contract]
- `pub struct MaybeNan<T>`
- macro `maybe_nan!`
- `impl MaybeNan<$T>`
- `pub const fn is_nan(self) -> bool` [contract]
- `pub const fn abs(self) -> Self` [contract]
- `pub const fn copysign(self, sign: $T) -> Self result ≡ specs.f64.forget_nan_bits ( specs.plain_floats.with_sign (specs.plain_floats.is_sign_negative sign) self) }` [contract]
- `pub const fn min(self, other: Self) -> Self` [contract]
- `pub const fn max(self, other: Self) -> Self` [contract]
- `pub const fn floor(self) -> Self` [contract]
- `pub const fn ceil(self) -> Self` [contract]
- `pub const fn round(self) -> Self` [contract]
- `pub const fn trunc(self) -> Self` [contract]
- `impl MaybeNan<f32>`
- `pub const fn new(value: f32) -> MaybeNan<f32>` [contract]
- `pub fn sqrt(self) -> MaybeNan<f32>` [contract]
- `pub fn to_bits(self) -> u32` [contract]
- `pub const fn mul_add(self, factor: Self, term: Self) -> Self` [contract]
- `impl MaybeNan<f64>`
- `pub const fn new(value: f64) -> MaybeNan<f64>` [contract]
- `pub fn sqrt(self) -> MaybeNan<f64>` [contract]
- `pub const fn mul_add(self, factor: Self, term: Self) -> Self` [contract]
- `pub fn to_bits(self) -> u64` [contract]
- `impl bool`
- `pub fn then_some<T: Drop>(self, value: T) -> Option<T>` [contract]
- `pub fn then<T, F: FnOnce() -> T + Drop>(self, f: F) -> Option<T> elim self [ | true ↦ (value : T) × (result ≡ Some value) × F-FnOnce.post f tt value | false ↦ (result ≡ None) × F-Drop.dropped f ] }` [contract]
- `impl f64`
- `pub fn sqrt(self) -> f64` [contract]

### core/src/object/calls.rt
- macro `calls!`
- `impl<'a, 'b, A, R> Fn<A> for &'a (dyn Fn<A, Output = R> + Unconditional + Drop $(+ $marker)* + 'b)`
- `impl<'a, 'b, A, R> FnMut<A> for &'a mut (dyn FnMut<A, Output = R> + Unconditional + Drop $(+ $marker)* + 'b)`

### core/src/object/guard.rt
- `impl<'a, #[may_dangle] D, #[may_dangle] C> RefTail<'a, D, C>`
- `pub unsafe fn value_after<H>(self) -> RefDyn<'a, D> spec rows`
- `impl<'a, #[may_dangle] D> MutDyn<'a, D>`
- `pub unsafe fn from_ref(object: RefDyn<'a, D>) -> MutDyn<'a, D> spec rows`

### core/src/object/hidden.rt
- `impl<T, D> Table<T, D>`
- `pub fn into_raw(self) -> NonNull<()>` [contract]
- `pub unsafe fn size_of_hidden(table: NonNull<()>) -> usize ghost hidden:`
- `pub unsafe fn align_of_hidden(table: NonNull<()>) -> usize ghost hidden:`
- `pub unsafe fn drop_hidden<D: DynDrop>(target: NonNull<u8>, table: NonNull<()>) ghost hidden:`

### core/src/object/shim.rt
- `pub trait FnOnce<level m, Arguments>`
- `impl<level m, Arguments, R, F: ops::FnOnce<m, Arguments, Output = R>> FnOnce<m, Arguments> for F`

### core/src/object/tail/cells.rt
- `impl<T, D: DynDrop> Tail<T, T, D, (), D>`
- `pub fn plain() -> Self` [contract]
- `impl<T, D: DynDrop> FromSizedCell<RefCell<T>> for RefCell<D>`
- `impl<'a, #[may_dangle] D, #[may_dangle] C> RefTail<'a, D, C>`
- `pub unsafe fn only_field<#[may_dangle] I>(self) -> RefTail<'a, D, I> spec rows`

### core/src/object/tail.rt
- `pub trait FromSizedCell<U>`
- `pub trait LendCell<'a, D>`
- `pub struct Tail<U, T, D, C, O>(PhantomData<UnsafeCell<(U, T, D, C, O)>>)`
- `unsafe impl<U, T, D, C, O> Owns for Tail<U, T, D, C, O>`
- `impl<#[may_dangle] U, #[may_dangle] T, #[may_dangle] D, #[may_dangle] C, #[may_dangle] O> Tail< U, T, D, C, O, >`
- `pub unsafe fn new() -> Tail<U, T, D, C, O> spec rows`
- `pub struct RefTail<'a, D, C>`
- `unsafe impl<'a, D, C> Owns for RefTail<'a, D, C>`
- `impl<D, C> Copy for RefTail<'_, D, C>`
- `impl<'a, #[may_dangle] D, #[may_dangle] C> RefTail<'a, D, C>`
- `pub unsafe fn from_parts(data: NonNull<u8>, table: NonNull<()>) -> RefTail<'a, D, C> spec rows`
- `pub unsafe fn data(self) -> NonNull<u8> spec rows`
- `pub unsafe fn table(self) -> NonNull<()> spec rows`
- `impl<'a, D: DynDrop, #[may_dangle] C> RefTail<'a, D, C>`
- `pub fn new<U, T, #[may_dangle] O>( cell: &'a U, table: Table<T, D>, tail: Tail<U, T, D, C, O>, ) -> RefTail<'a, D, C>`
- `pub unsafe fn field_from(table: NonNull<()>, start: NonNull<u8>, before: usize) -> NonNull<u8> spec rows`
- `pub unsafe fn value_from<#[may_dangle] C, #[may_dangle] O>( table: NonNull<()>, cell: NonNull<u8>, ) -> NonNull<u8> spec rows`
- `pub unsafe fn align_from<#[may_dangle] C>(table: NonNull<()>) -> usize spec rows`
- `pub unsafe fn size_from<#[may_dangle] C, #[may_dangle] O>(table: NonNull<()>) -> usize spec rows`

### core/src/object.rt
- `pub mod tail`
- `pub use crate::iter::iterator::DynIterator`
- `pub use crate::iter::traits::`
- `pub use hidden::`
- `pub struct Table<T, D>`
- `unsafe impl<T, D> Owns for Table<T, D>`
- `impl<T, D> Copy for Table<T, D>`
- `pub unsafe trait DynDrop<level m>`
- `pub trait FromSized<Source>`
- `pub struct RefDyn<'a, D>`
- `unsafe impl<'a, D> Owns for RefDyn<'a, D>`
- `impl<'a, #[may_dangle] D> RefDyn<'a, D>`
- `pub unsafe fn from_parts(data: NonNull<u8>, table: NonNull<()>) -> RefDyn<'a, D> spec rows`
- `impl<D> Copy for RefDyn<'_, D>`
- `unsafe impl<D: Sync> Send for RefDyn<'_, D>`
- `unsafe impl<D: Sync> Sync for RefDyn<'_, D>`
- `impl<'a, T, D> FromSized<&'a T> for RefDyn<'a, D>`
- `pub struct MutDyn<'a, D>`
- `unsafe impl<'a, D> Owns for MutDyn<'a, D>`
- `impl<'a, #[may_dangle] D> MutDyn<'a, D>`
- `pub unsafe fn from_parts(data: NonNull<u8>, table: NonNull<()>) -> MutDyn<'a, D> spec rows`
- `unsafe impl<D: Send> Send for MutDyn<'_, D>`
- `unsafe impl<D: Sync> Sync for MutDyn<'_, D>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] D> Drop<m> for MutDyn<'a, D>`
- `impl<'a, T, D> FromSized<&'a mut T> for MutDyn<'a, D>`
- `pub struct PinDyn<'a, D>`
- `unsafe impl<'a, D> Owns for PinDyn<'a, D>`
- `impl<'a, #[may_dangle] D> PinDyn<'a, D>`
- `pub unsafe fn from_parts(data: NonNull<u8>, table: NonNull<()>) -> PinDyn<'a, D> spec rows`
- `unsafe impl<D: Send> Send for PinDyn<'_, D>`
- `unsafe impl<D: Sync> Sync for PinDyn<'_, D>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] D> Drop<m> for PinDyn<'a, D>`
- `impl<'a, T, D> FromSized<&'a pin mut T> for PinDyn<'a, D>`
- `pub mod unproved`
- `pub fn address_of_hidden<D>(object: super::RefDyn<'_, D>) -> *mut u8`

### core/src/operations.rt
- `pub unsafe fn size_of<T>() -> usize`
- `pub unsafe fn align_of<T>() -> usize`
- `pub unsafe fn select<T>(condition: bool, if_true: T, if_false: T) -> T`
- `pub unsafe fn transmute<From, To>(value: From) -> To`
- `pub unsafe fn addr<T>(pointer: *const T) -> usize`
- `pub unsafe fn field_offset<T>(field: *const T) -> usize`
- `pub unsafe fn with_addr<T>(pointer: *const T, address: usize) -> *mut T`
- `pub unsafe fn load<T>(source: *const T) -> T`
- `pub unsafe fn store<T>(target: *mut T, value: T)`
- `pub unsafe fn load_unaligned<T>(source: *const T) -> T`
- `pub unsafe fn store_unaligned<T>(target: *mut T, value: T)`
- `pub unsafe fn copy_bytes<T>(target: *mut T, source: *const T, bytes: usize)`
- `pub unsafe fn copy_nonoverlapping<T>(target: *mut T, source: *const T, bytes: usize)`
- `pub unsafe fn drop_in_place<level m, T: Drop<m>>(target: *mut T)`
- `pub unsafe fn forget<T>(value: T)`
- `pub unsafe fn map_pages(size: usize) -> *mut u8`
- `pub unsafe fn unmap_pages(start: *mut u8, size: usize)`
- `pub unsafe fn remap_pages(start: *mut u8, size: usize, new_size: usize) -> *mut u8`
- `pub unsafe fn heap_overflow() -> !`
- `pub unsafe fn inputs() -> NonNull<[NonNull<u8>`
- `pub unsafe fn atomic_load<T>(source: *const T) -> T`
- `pub unsafe fn atomic_store<T>(target: *mut T, value: T)`
- `pub unsafe fn swap<T>(target: *mut T, value: T) -> T`
- `pub unsafe fn fetch_add<T>(target: *mut T, amount: T) -> T`
- `pub unsafe fn compare_exchange<T>(target: *mut T, expected: T, new: T) -> T`

### core/src/ops/add.rt
- `pub trait Add<Other = Self>`
- `impl Add for u8`
- `impl Add for u16`
- `impl Add for u32`
- `impl Add for u64`
- `impl Add for usize`
- `impl Add for i8`
- `impl Add for i16`
- `impl Add for i32`
- `impl Add for i64`
- `impl Add for isize`
- `impl Add for f32`
- `impl Add for f64`
- `impl Add for u128`
- `impl Add for i128`

### core/src/ops/assign.rt
- `pub trait AddAssign<Other = Self>`
- `pub trait SubAssign<Other = Self>`
- `pub trait MulAssign<Other = Self>`
- `pub trait DivAssign<Other = Self>`
- `pub trait RemAssign<Other = Self>`
- `pub trait BitAndAssign<Other = Self>`
- `pub trait BitOrAssign<Other = Self>`
- `pub trait BitXorAssign<Other = Self>`
- `pub trait ShlAssign<Other = Self>`
- `pub trait ShrAssign<Other = Self>`

### core/src/ops/bits.rt
- `pub trait BitAnd<Other = Self>`
- `pub trait BitOr<Other = Self>`
- `pub trait BitXor<Other = Self>`
- `pub trait Not`
- macro `bitwise!`
- `impl $Trait for $T`
- `impl $Trait for $T`
- `impl Not for bool`
- macro `negation!`
- `impl Not for $T`
- `impl Not for $T`

### core/src/ops/borrowed.rt
- macro `checked!`
- `impl<'a> $Trait<&'a $T> for $T`
- `impl<'a> $Trait<$T> for &'a $T`
- `impl<'a, 'b> $Trait<&'b $T> for &'a $T`
- `impl<'a> $Assign<&'a $T> for $T`
- macro `floats!`
- `impl<'a> $Trait<&'a $T> for $T`
- `impl<'a> $Trait<$T> for &'a $T`
- `impl<'a, 'b> $Trait<&'b $T> for &'a $T`
- `impl<'a> $Assign<&'a $T> for $T`
- macro `negation!`
- `impl<'a> Neg for &'a $T`
- `impl<'a> Neg for &'a $T`

### core/src/ops/borrowed_bits.rt
- macro `bitwise!`
- `impl<'a> $Trait<&'a $T> for $T`
- `impl<'a> $Trait<$T> for &'a $T`
- `impl<'a, 'b> $Trait<&'b $T> for &'a $T`
- `impl<'a> $Assign<&'a $T> for $T`
- `impl<'a> $Trait<&'a $T> for $T`
- `impl<'a> $Trait<$T> for &'a $T`
- `impl<'a, 'b> $Trait<&'b $T> for &'a $T`
- `impl<'a> $Assign<&'a $T> for $T`
- `impl<'a> Not for &'a bool`
- macro `negation!`
- `impl<'a> Not for &'a $T`
- `impl<'a> Not for &'a $T`

### core/src/ops/bounds.rt
- `pub enum Bound<T>`
- `impl<T> Model for Bound<T>`
- `impl<T> Bound<T>`
- `pub fn as_ref(&self) -> Bound<&T>` [contract]
- `pub fn map<U, F: FnOnce(T) -> U + Unconditional + Drop>(self, f: F) -> Bound<U>`
- `impl<T: Clone> Bound<&T>`
- `pub fn cloned(self) -> Bound<T>` [contract]
- `pub trait RangeBounds<T>`
- `impl<T> RangeBounds<T> for Range<T>`
- `impl<T> RangeBounds<T> for RangeFrom<T>`
- `impl<T> RangeBounds<T> for RangeFull`
- `impl<T> RangeBounds<T> for RangeTo<T>`
- `impl<T> RangeBounds<T> for RangeToInclusive<T>`
- `impl<T> RangeBounds<T> for RangeInclusive<T>`
- `impl<T> RangeBounds<T> for (Bound<T>, Bound<T>)`
- `impl<T> RangeBounds<T> for Range<&T>`
- `impl<T> RangeBounds<T> for RangeFrom<&T>`
- `impl<T> RangeBounds<T> for RangeTo<&T>`
- `impl<T> RangeBounds<T> for RangeToInclusive<&T>`
- `impl<T> RangeBounds<T> for RangeInclusive<&T>`
- `impl<T> RangeBounds<T> for (Bound<&T>, Bound<&T>)`

### core/src/ops/div.rt
- `pub trait Div<Other = Self>`
- `impl Div for u8`
- `impl Div for u16`
- `impl Div for u32`
- `impl Div for u64`
- `impl Div for usize`
- `impl Div for i8`
- `impl Div for i16`
- `impl Div for i32`
- `impl Div for i64`
- `impl Div for isize`
- `impl Div for f32`
- `impl Div for f64`
- `impl Div for u128`
- `impl Div for i128`

### core/src/ops/flow.rt
- `pub enum ControlFlow<B, C = ()>`
- `impl<B, C> ControlFlow<B, C>`
- `pub fn is_break(&self) -> bool` [contract]
- `pub fn is_continue(&self) -> bool` [contract]
- `pub fn break_value(self) -> Option<B> where C: Drop,` [contract]
- `pub fn continue_value(self) -> Option<C> where B: Drop,` [contract]
- `pub fn map_break<T, F: FnOnce(B) -> T + Unconditional + Drop>(self, f: F) -> ControlFlow<T, C> elim self [ | types.Continue value ↦ (result ≡ types.Continue value) × F-Drop.dropped f | types.Break value ↦ (mapped : T) × (result ≡ types.Break mapped) × F-FnOnce.post f value mapped ] }` [contract]
- `pub fn map_continue<T, F: FnOnce(C) -> T + Unconditional + Drop>(self, f: F) -> ControlFlow<B, T> elim self [ | types.Continue value ↦ (mapped : T) × (result ≡ types.Continue mapped) × F-FnOnce.post f value mapped | types.Break value ↦ (result ≡ types.Break value) × F-Drop.dropped f ] }` [contract]
- `impl<B, C> Fallible for ControlFlow<B, C>`

### core/src/ops/forwarded.rt
- macro `checked!`
- `impl $Assign for $T`
- macro `unchecked!`
- `impl $Assign for $T`
- `impl $Assign for $T`
- macro `floats!`
- `impl $Assign for $T`
- macro `shift!`
- `impl $Trait<$Amount> for $T`
- `impl $Assign<$Amount> for $T`
- `impl ShlAssign for u64`
- `impl ShrAssign for u64`

### core/src/ops/index.rt
- `pub trait Index<I>`
- `pub trait IndexMut<I>: Index<I>`
- `pub trait DerefSlice`
- `pub trait DerefSliceMut: DerefSlice`
- `pub trait DerefStr`
- `pub trait DerefUnsized<'a>`
- `pub trait DerefUnsizedMut<'a>: DerefUnsized<'a>`
- `pub trait FromArray<Source>`

### core/src/ops/mul.rt
- `pub trait Mul<Other = Self>`
- `impl Mul for u8`
- `impl Mul for u16`
- `impl Mul for u32`
- `impl Mul for u64`
- `impl Mul for usize`
- `impl Mul for i8`
- `impl Mul for i16`
- `impl Mul for i32`
- `impl Mul for i64`
- `impl Mul for isize`
- `impl Mul for f32`
- `impl Mul for f64`
- `impl Mul for u128`
- `impl Mul for i128`

### core/src/ops/neg.rt
- `pub trait Neg`
- `impl Neg for i8`
- `impl Neg for i16`
- `impl Neg for i32`
- `impl Neg for i64`
- `impl Neg for isize`
- `impl Neg for f32`
- `impl Neg for f64`
- `impl Neg for i128`

### core/src/ops/range.rt
- `pub struct Range<T>`
- `impl<T: Default> Default for Range<T>`
- `impl<T: PartialOrd> Range<T>`
- `pub fn contains(&self, item: &T) -> bool let cmp = T-PartialOrd.partial_cmp in result ≡ (specs.cmp.is_le (cmp self.now.start item.now) && specs.cmp.is_lt (cmp item.now self.now.end)) }` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub struct RangeInclusive<T>`
- `impl<T> RangeInclusive<T>`
- `pub const fn new(start: T, end: T) -> RangeInclusive<T>` [contract]
- `pub const fn start(&self) -> &T` [contract]
- `pub const fn end(&self) -> &T` [contract]
- `pub fn into_inner(self) -> (T, T)` [contract]
- `impl<T: PartialOrd> RangeInclusive<T>`
- `pub fn contains(&self, item: &T) -> bool let cmp = T-PartialOrd.partial_cmp in result ≡ (not self.now.is_exhausted && specs.cmp.is_le (cmp self.now.start item.now) && specs.cmp.is_le (cmp item.now self.now.end)) }` [contract]
- `pub fn is_empty(&self) -> bool result ≡ (self.now.is_exhausted || not (specs.cmp.is_le (T-PartialOrd.partial_cmp self.now.start self.now.end))) }` [contract]
- `pub struct RangeFrom<T>`
- `impl<T: PartialOrd> RangeFrom<T>`
- `pub fn contains(&self, item: &T) -> bool` [contract]
- `pub struct RangeTo<T>`
- `impl<T: PartialOrd> RangeTo<T>`
- `pub fn contains(&self, item: &T) -> bool` [contract]
- `pub struct RangeToInclusive<T>`
- `impl<T: PartialOrd> RangeToInclusive<T>`
- `pub fn contains(&self, item: &T) -> bool` [contract]
- `pub struct RangeFull`

### core/src/ops/rem.rt
- `pub trait Rem<Other = Self>`
- `impl Rem for u8`
- `impl Rem for u16`
- `impl Rem for u32`
- `impl Rem for u64`
- `impl Rem for usize`
- `impl Rem for i8`
- `impl Rem for i16`
- `impl Rem for i32`
- `impl Rem for i64`
- `impl Rem for isize`
- `impl Rem for f32`
- `impl Rem for f64`
- `impl Rem for u128`
- `impl Rem for i128`

### core/src/ops/shl.rt
- `pub trait Shl<Other = Self>`
- `impl Shl<u64> for u8`
- `impl Shl<u64> for u16`
- `impl Shl<u64> for u32`
- `impl Shl<u64> for u64`
- `impl Shl<u64> for usize`
- `impl Shl<u64> for i8`
- `impl Shl<u64> for i16`
- `impl Shl<u64> for i32`
- `impl Shl<u64> for i64`
- `impl Shl<u64> for isize`
- `impl Shl<u64> for u128`
- `impl Shl<u64> for i128`
- `pub const fn shift_amount(amount: u128) -> u64` [contract]

### core/src/ops/shr.rt
- `pub trait Shr<Other = Self>`
- `impl Shr<u64> for u8`
- `impl Shr<u64> for u16`
- `impl Shr<u64> for u32`
- `impl Shr<u64> for u64`
- `impl Shr<u64> for usize`
- `impl Shr<u64> for i8`
- `impl Shr<u64> for i16`
- `impl Shr<u64> for i32`
- `impl Shr<u64> for i64`
- `impl Shr<u64> for isize`
- `impl Shr<u64> for u128`
- `impl Shr<u64> for i128`

### core/src/ops/sub.rt
- `pub trait Sub<Other = Self>`
- `impl Sub for u8`
- `impl Sub for u16`
- `impl Sub for u32`
- `impl Sub for u64`
- `impl Sub for usize`
- `impl Sub for i8`
- `impl Sub for i16`
- `impl Sub for i32`
- `impl Sub for i64`
- `impl Sub for isize`
- `impl Sub for f32`
- `impl Sub for f64`
- `impl Sub for u128`
- `impl Sub for i128`

### core/src/ops.rt
- `pub use add::Add`
- `pub use assign::`
- `pub use bits::`
- `pub use bounds::`
- `pub use div::Div`
- `pub use flow::ControlFlow`
- `pub use index::`
- `pub use mul::Mul`
- `pub use neg::Neg`
- `pub use range::`
- `pub use rem::Rem`
- `pub use shl::Shl`
- `pub use shr::Shr`
- `pub use sub::Sub`
- `pub trait Drop<level m>`
- `impl<level l, level m, T: Copy> Drop<m> for T logic l`
- `impl<'a, level l, level m, T> Drop<m> for &'a mut T logic l`
- `impl<'a, level m, T> Drop<m> for &'a pin mut T`
- `impl<level m, A: Drop<m>> Drop<m> for (A,)`
- `impl<level m, A: Drop<m>, B: Drop<m>> Drop<m> for (A, B)`
- `impl<level m, A: Drop<m>, B: Drop<m>, C: Drop<m>> Drop<m> for (A, B, C)`
- macro `dropped_by_field!`
- `impl<level m, $($ty: Drop<m>),*> Drop<m> for ($($ty,)*)`
- `impl<level m, T: Drop<m>, const N: usize> Drop<m> for [T`
- `pub trait Deref`
- `pub trait DerefMut: Deref`
- `pub trait DerefMove: Deref`
- `pub trait FnOnce<level m, Arguments>`
- `pub trait FnMut<level m, Arguments>`
- `pub trait Fn<level m, Arguments>`
- `impl<level m, Arguments, R, F: Fn<m, Arguments, Output = R>> FnMut<m, Arguments> for F`
- `impl<level m, Arguments, R, F: FnMut<m, Arguments, Output = R> + Drop> FnOnce<m, Arguments> for F`
- `impl<'a, level m, Arguments, R, F: Fn<m, Arguments, Output = R>> Fn<m, Arguments> for &'a F`
- `impl<'a, level m, Arguments, R, F: FnMut<m, Arguments, Output = R>> FnMut< m, Arguments, > for &'a mut F`

### core/src/option/combine.rt
- `impl<T: Drop> Option<T>`
- `pub fn xor(self, other: Option<T>) -> Option<T> result ≡ elim self [ | Some value ↦ elim other [ Some _ ↦ None | None ↦ Some value ] | None ↦ other ] }` [contract]
- `pub fn zip<U: Drop>(self, other: Option<U>) -> Option<(T, U)> result ≡ elim self [ | Some left ↦ elim other [ Some right ↦ Some (left, right) | None ↦ None ] | None ↦ None ] }` [contract]
- `impl<T, U> Option<(T, U)>`
- `pub fn unzip(self) -> (Option<T>, Option<U>)` [contract]
- `impl<T, E> Option<Result<T, E>>`
- `pub fn transpose(self) -> Result<Option<T>, E> result ≡ elim self [ | Some inner ↦ elim inner [ Ok value ↦ Ok (Some value) | Err error ↦ Err error ] | None ↦ Ok None ] }` [contract]

### core/src/option/deref.rt
- `pub trait ToTarget`
- macro `through_shared!`
- `impl<'a, 'b: 'a, $($parameter)?> ToTarget for $outer`
- macro `reading_unique!`
- `impl<'a, 'b: 'a, $($parameter)?> ToTarget for $outer`
- macro `through_unique!`
- `impl<'a, 'b: 'a, $($parameter)?> ToTarget for $outer`
- macro `to_targets!`
- `impl<$($generics)*> $crate::option::ToTarget for $outer`
- `impl<T> Option<T>`
- `pub fn as_deref<'a, U>(&'a self) -> Option<U> where &'a T: ToTarget<Target = U>, elim self.now [ | Some value ↦ (target : U) × (result ≡ Some target) × type-ToTarget.to_target_gives (record` [contract]
- `pub fn as_deref_mut<'a, U>(&'a mut self) -> Option<U> where &'a mut T: ToTarget<Target = U>, elim self.old [ | Some value ↦ (target : U) × (last : T) × (result ≡ Some target) × (self.new ≡ Some last) × type-ToTarget.to_target_gives (record` [contract]
- `impl<T> Option<&mut T>`
- `pub fn copied(self) -> Option<T> where T: Copy, elim self [ | Some value ↦ (result ≡ Some value.old) × (value.new ≡ value.old) | None ↦ result ≡ None ] }` [contract]
- `pub fn cloned(self) -> Option<T> where T: Clone, elim self [ | Some value ↦ (clone : T) × (result ≡ Some clone) × T-Clone.is_clone value.old clone × (value.new ≡ value.old) | None ↦ result ≡ None ] }` [contract]
- `impl<T, E> Result<T, E>`
- `pub fn as_deref<'a, U>(&'a self) -> Result<U, &'a E> where &'a T: ToTarget<Target = U>, elim self.now [ | Ok value ↦ (target : U) × (result ≡ Ok target) × type-ToTarget.to_target_gives (record` [contract]
- `pub fn as_deref_mut<'a, U>(&'a mut self) -> Result<U, &'a mut E> where &'a mut T: ToTarget<Target = U>, elim result [ | Ok target ↦ (old : T) × (new : T) × (self.old ≡ Ok old) × (self.new ≡ Ok new) × type-ToTarget.to_target_gives (record` [contract]

### core/src/option/edit.rt
- `impl<T: Drop> Option<T>`
- `pub fn insert(&mut self, value: T) -> &mut T` [contract]
- `pub fn get_or_insert(&mut self, value: T) -> &mut T` [contract]
- `pub fn get_or_insert_default(&mut self) -> &mut T where T: Default,` [contract]
- `impl<T> Option<T>`
- `pub fn take_if<F: FnOnce(&mut T) -> bool + Unconditional + Drop>(&mut self, takes: F) -> Option<T>`

### core/src/option/expect.rt
- `pub trait Expect`
- `impl<T> Expect for Option<T>`
- `impl<T, E> Expect for Result<T, E>`
- `pub trait ExpectErr`
- `impl<T, E> ExpectErr for Result<T, E>`
- `pub trait Unwrap`
- `impl<T, E> Unwrap for Result<T, E>`
- `pub trait UnwrapErr`
- `impl<T, E> UnwrapErr for Result<T, E>`

### core/src/option/iter.rt
- `pub struct IntoIter<T>`
- `impl<T> Model for IntoIter<T>`
- `pub type Iter<'a, T> = IntoIter<&'a T>`
- `pub type IterMut<'a, T> = IntoIter<&'a mut T>`
- `impl<T> IntoIterator for Option<T>`
- `impl<'a, T> IntoIterator for &'a Option<T>`
- `impl<'a, T> IntoIterator for &'a mut Option<T>`
- `impl<'a, T, E> IntoIterator for &'a Result<T, E>`
- `impl<'a, T, E> IntoIterator for &'a mut Result<T, E>`
- `impl<T, E: Drop> IntoIterator for Result<T, E>`
- `impl<T> Option<T>`
- `pub fn iter(&self) -> IntoIter<&T>` [contract]
- `pub fn iter_mut(&mut self) -> IntoIter<&mut T>` [contract]
- `impl<T, E> Result<T, E>`
- `pub fn iter(&self) -> IntoIter<&T>` [contract]
- `pub fn iter_mut(&mut self) -> IntoIter<&mut T>` [contract]
- `impl<T> Iterator for IntoIter<T>`
- `impl<T> DoubleEndedIterator for IntoIter<T>`
- `impl<T> ExactSizeIterator for IntoIter<T>`

### core/src/option/slices.rt
- `impl<T> Option<T>`
- `pub fn as_slice(&self) -> &[T]` [contract]
- `pub fn as_mut_slice(&mut self) -> &mut [T]`

### core/src/option/unchecked.rt
- `impl<T> Option<T>`
- `pub const unsafe fn unwrap_unchecked(self) -> T` [contract]
- `impl<T, E> Result<T, E>`
- `pub unsafe fn unwrap_unchecked(self) -> T` [contract]
- `impl<T: Drop, E> Result<T, E>`
- `pub unsafe fn unwrap_err_unchecked(self) -> E` [contract]

### core/src/option.rt
- `pub use deref::ToTarget`
- `pub use expect::`
- `pub use iter::`
- `pub enum Option<T>`
- `impl<T> Default for Option<T>`
- `impl<T> Option<T>`
- `pub const fn is_some(&self) -> bool` [contract]
- `pub const fn is_none(&self) -> bool` [contract]
- `pub const fn as_ref(&self) -> Option<&T>` [contract]
- `pub const fn as_mut(&mut self) -> Option<&mut T>` [contract]
- `pub const fn unwrap(self) -> T panics_only_if` [contract]
- `pub fn replace(&mut self, value: T) -> Option<T>` [contract]
- `pub const fn take(&mut self) -> Option<T>` [contract]
- `impl<T: Drop> Option<T>`
- `pub fn unwrap_or(self, default: T) -> T` [contract]
- `impl<T> Option<T>`
- `pub fn map<U, F: FnOnce(T) -> U + Drop>(self, f: F) -> Option<U> elim self [ | Some value ↦ (mapped : U) × (result ≡ Some mapped) × F-FnOnce.post f value mapped | None ↦ (result ≡ None) × F-Drop.dropped f ] }` [contract]
- `pub fn map_or<U: Drop, F: FnOnce(T) -> U + Drop>(self, default: U, f: F) -> U elim self [ | Some value ↦ F-FnOnce.post f value result × U-Drop.dropped default | None ↦ (result ≡ default) × F-Drop.dropped f ] }` [contract]
- `pub fn map_or_else<U, D, F>(self, default: D, f: F) -> U where D: FnOnce() -> U + Drop, F: FnOnce(T) -> U + Drop, elim self [ | Some value ↦ F-FnOnce.post f value result × D-Drop.dropped default | None ↦ D-FnOnce.post default tt result × F-Drop.dropped f ] }` [contract]
- `pub fn inspect<F: FnOnce(&T) + Drop>(self, f: F) -> Option<T>` [contract]
- `pub fn and_then<U, F: FnOnce(T) -> Option<U> + Drop>(self, f: F) -> Option<U> elim self [ | Some value ↦ F-FnOnce.post f value result | None ↦ (result ≡ None) × F-Drop.dropped f ] }` [contract]
- `pub fn or_else<F: FnOnce() -> Option<T> + Drop>(self, f: F) -> Option<T> elim self [ | Some value ↦ (result ≡ Some value) × F-Drop.dropped f | None ↦ F-FnOnce.post f tt result ] }` [contract]
- `pub fn unwrap_or_else<F: FnOnce() -> T + Drop>(self, f: F) -> T elim self [ | Some value ↦ (result ≡ value) × F-Drop.dropped f | None ↦ F-FnOnce.post f tt result ] }` [contract]
- `pub fn unwrap_or_default(self) -> T where T: Default,` [contract]
- `pub fn is_some_and<F: FnOnce(T) -> bool + Drop>(self, f: F) -> bool elim self [ | Some value ↦ F-FnOnce.post f value result | None ↦ (result ≡ false) × F-Drop.dropped f ] }` [contract]
- `pub fn is_none_or<F: FnOnce(T) -> bool + Drop>(self, f: F) -> bool elim self [ | Some value ↦ F-FnOnce.post f value result | None ↦ (result ≡ true) × F-Drop.dropped f ] }` [contract]
- `pub fn ok_or<E: Drop>(self, error: E) -> Result<T, E>` [contract]
- `pub fn ok_or_else<E, F: FnOnce() -> E + Drop>(self, f: F) -> Result<T, E> elim self [ | Some value ↦ (result ≡ Ok value) × F-Drop.dropped f | None ↦ (error : E) × (result ≡ Err error) × F-FnOnce.post f tt error ] }` [contract]
- `impl<T: Drop> Option<T>`
- `pub fn get_or_insert_with<F: FnOnce() -> T + Drop>(&mut self, f: F) -> &mut T elim self.old [ | Some value ↦ (result.old ≡ value) × F-Drop.dropped f | None ↦ F-FnOnce.post f tt result.old ] }` [contract]
- `pub fn and<U: Drop>(self, other: Option<U>) -> Option<U>` [contract]
- `pub fn or(self, other: Option<T>) -> Option<T>` [contract]
- `pub fn filter<F: FnOnce(&T) -> bool + Drop>(self, keep: F) -> Option<T> elim self [ | Some value ↦ (is_kept : Bool) × F-FnOnce.post keep (record` [contract]
- `impl<T> Option<&T>`
- `pub fn copied(self) -> Option<T> where T: Copy,` [contract]
- `pub fn cloned(self) -> Option<T> where T: Clone, elim self [ | Some value ↦ (clone : T) × (result ≡ Some clone) × T-Clone.is_clone value.now clone | None ↦ result ≡ None ] }` [contract]
- `impl<T> Option<Option<T>>`
- `pub fn flatten(self) -> Option<T>` [contract]
- `impl<T> From<T> for Option<T>`
- `impl<'a, T> From<&'a Option<T>> for Option<&'a T>`
- `impl<'a, T> From<&'a mut Option<T>> for Option<&'a mut T>`

### core/src/panicking.rt
- `pub enum Location`
- `pub type File = [u64`
- `pub struct LocationText`
- `impl Location`
- `pub const fn text(&self) -> LocationText`
- `impl LocationText`
- `pub const fn as_bytes(&self) -> &[u8]`
- `pub fn caller() -> Location`
- `pub const fn abort(text: &str) -> ! panics_only_if` [contract]
- `pub const fn abort_at(text: &str, location: &[u8]) -> ! panics_only_if` [contract]
- `pub const fn failed_operator(reason: u8) -> ! panics_only_if` [contract]
- `pub const fn failed_operator_at(reason: u8, file: &'static File, number: u64) -> ! panics_only_if` [contract]

### core/src/patterns.rt
- `pub const fn as_array<T, const N: usize>(rest: &[T]) -> &[T`
- `pub const fn as_mut_array<T, const N: usize>(rest: &mut [T]) -> &mut [T`
- `pub const fn mismatch() -> ! panics_only_if` [contract]
- `pub struct Room<T, const N: usize>([Slot<T>`
- `pub struct Left<'a, T, const N: usize>`
- `impl<'a, T, const N: usize> Model for Left<'a, T, N>`
- `pub fn room<T, const N: usize>() -> Room<T, N>`
- `pub fn open<'a, T, const N: usize>(room: &'a mut Room<T, N>, items: [T`
- `pub fn take<'a, T, const N: usize, const M: usize>(left: Left<'a, T, N>) -> (T, Left<'a, T, M>)` [contract]
- `pub fn take_several<'a, T, const N: usize, const M: usize, const K: usize>( left: Left<'a, T, N>, ) -> ([T`
- `pub fn finish<T>(left: Left<'_, T, 0>)` [contract]
- `pub fn close<T, const N: usize>(room: Room<T, N>)`
- `pub const fn discriminant_with<T>(bits: u64) -> Discriminant<T>`
- `pub unsafe fn simd_shuffle<From, To>( first: From, second: From, count: u64, a: u64, b: u64, c: u64, d: u64, e: u64, f: u64, g: u64, h: u64, ) -> To`

### core/src/prelude.rt
- `pub use crate::cfg`
- `pub use crate::clone::Clone`
- `pub use crate::cmp::`
- `pub use crate::convert::`
- `pub use crate::default::Default`
- `pub use crate::future::Future`
- `pub use crate::future::IntoFuture`
- `pub use crate::iter::`
- `pub use crate::marker::`
- `pub use crate::mem::`
- `pub use crate::ops::`
- `pub use crate::option::`
- `pub use crate::option::Option::`
- `pub use crate::process::abort`
- `pub use crate::result::Result::`
- `pub use crate::`
- `pub use crate::`

### core/src/process.rt
- `pub const fn abort() -> ! panics_only_if` [contract]

### core/src/ptr/accesses.rt
- `pub unsafe fn replace<T>(target: *mut T, value: T) -> T ghost model:`
- macro `reading!`
- `impl<T> $pointer`
- `pub unsafe fn read(self) -> T ghost model:`
- `pub unsafe fn copy_to(self, target: *mut T, count: usize) ghost models:`
- `pub unsafe fn copy_to_nonoverlapping(self, target: *mut T, count: usize) ghost models:`
- `impl<T> *mut T`
- `pub unsafe fn write(self, value: T)` [contract]
- `pub unsafe fn replace(self, value: T) -> T ghost model:`
- `pub unsafe fn copy_from(self, source: *const T, count: usize) ghost models:`
- `pub unsafe fn copy_from_nonoverlapping(self, source: *const T, count: usize) ghost models:`
- `pub unsafe fn drop_in_place(self) where T: Drop, ghost model:`
- `impl<T> NonNull<T>`
- `pub unsafe fn read(self) -> T ghost model:`
- `pub unsafe fn write(self, value: T)` [contract]

### core/src/ptr/addresses.rt
- `pub const fn dangling<T>() -> *const T` [contract]
- `pub const fn dangling_mut<T>() -> *mut T` [contract]
- `pub const fn without_provenance<T>(address: usize) -> *const T` [contract]
- `pub const fn without_provenance_mut<T>(address: usize) -> *mut T` [contract]
- macro `either_pointer!`
- `impl<T> $pointer`
- `pub fn with_addr(self, address: usize) -> Self` [contract]
- `pub fn map_addr<F: FnOnce(usize) -> usize>(self, change: F) -> Self (address : ℕ) × F-FnOnce.post change self.address address × (result ≡ specs.addresses.at_address self address) }` [contract]
- `pub fn align_offset(self, align: usize) -> usize panics_only_if`
- `pub fn is_aligned(self) -> bool` [contract]
- `pub fn wrapping_add(self, count: usize) -> Self` [contract]
- `pub fn wrapping_sub(self, count: usize) -> Self specs.fact (result ≡ specs.addresses.elements_away T-name self (specs.int.negated (pos count))) }` [contract]
- `pub fn wrapping_offset(self, count: isize) -> Self` [contract]
- `pub const unsafe fn offset(self, count: isize) -> Self` [contract]
- `pub const unsafe fn sub(self, count: usize) -> Self specs.fact (result ≡ specs.addresses.elements_away T-name self (specs.int.negated (pos count))) }` [contract]
- `pub unsafe fn byte_add(self, bytes: usize) -> Self` [contract]
- `pub unsafe fn byte_sub(self, bytes: usize) -> Self` [contract]
- `pub unsafe fn offset_from(self, origin: *const T) -> isize` [contract]
- `pub unsafe fn offset_from_unsigned(self, origin: *const T) -> usize` [contract]
- `impl<T> Default for $pointer`
- `impl<T> *const T`
- `pub const unsafe fn add(self, count: usize) -> *const T` [contract]

### core/src/ptr/bytes.rt
- `pub const unsafe fn write_bytes<T>(target: *mut T, byte: u8, count: usize)` [contract]
- `pub unsafe fn swap_nonoverlapping<T>(one: *mut T, other: *mut T, count: usize) ghost models:`
- `impl<T> *mut T`
- `pub const unsafe fn write_bytes(self, byte: u8, count: usize)` [contract]

### core/src/ptr/casts.rt
- `pub const fn from_ref<T>(item: &T) -> *const T`
- `pub(crate) fn moved_to<T>(pointer: *const T, address: usize) -> *mut T`
- `impl<T> *const T`
- `pub fn is_null(self) -> bool` [contract]
- `pub const fn cast_mut(self) -> *mut T` [contract]
- `impl<T> *mut T`
- `pub const fn cast_const(self) -> *const T` [contract]
- `pub const fn from_mut<T>(item: &mut T) -> *mut T`

### core/src/ptr/functions.rt
- `pub trait FnPtr`
- `pub fn fn_addr<F: FnPtr>(pointer: F) -> usize`
- `pub fn fn_addr_eq<F: FnPtr, G: FnPtr>(one: F, other: G) -> bool`
- `impl<F: FnPtr + Copy> LoosePartialEq for F`
- `impl<F: FnPtr + Copy> LooseEq for F`
- `impl<F: FnPtr + Copy> LoosePartialOrd for F`
- `impl<F: FnPtr + Copy> LooseOrd for F`
- `impl<F: FnPtr + Copy> LooseHash for F`

### core/src/ptr/non_null.rt
- `impl<T> NonNull<T>`
- `pub fn new(pointer: *mut T) -> Option<Self>` [contract]
- `pub fn from_ref(value: &T) -> Self`
- `pub fn from_mut(value: &mut T) -> Self`
- `pub const fn dangling() -> Self` [contract]
- `pub(crate) fn address(self) -> usize` [contract]
- `pub const fn cast<U>(self) -> NonNull<U>` [contract]
- `pub const unsafe fn add(self, count: usize) -> Self` [contract]
- `pub const unsafe fn sub(self, count: usize) -> Self specs.fact (0 < (specs.addresses.elements_away T-name self (specs.int.negated (pos count))).address) } specs.fact (result ≡ specs.addresses.elements_away T-name self (specs.int.negated (pos count))) }` [contract]

### core/src/ptr/references.rt
- macro `either_pointer!`
- `impl<T> $pointer`
- `pub unsafe fn as_ref<'a>(self) -> Option<&'a T> ghost model:`
- `impl<T> *mut T`
- `pub unsafe fn as_mut<'a>(self) -> Option<&'a mut T> ghost model:`
- `impl<T> NonNull<T>`
- `pub unsafe fn as_ref<'a>(&self) -> &'a T ghost model:`
- `pub unsafe fn as_mut<'a>(&mut self) -> &'a mut T ghost model:`
- `impl<T> From<&T> for NonNull<T>`
- `impl<T> From<&mut T> for NonNull<T>`
- `impl<T> Atomic<T>`
- `pub fn as_ptr(&self) -> *mut T` [contract]

### core/src/ptr/unaligned.rt
- `pub unsafe fn read_unaligned<T>(source: *const T) -> T ghost share:`
- `pub unsafe fn write_unaligned<T>(target: *mut T, value: T)` [contract]
- `pub unsafe fn swap<T>(one: *mut T, other: *mut T) ghost is_one:`
- macro `reading!`
- `impl<T> $pointer`
- `pub unsafe fn read_unaligned(self) -> T ghost share:`
- `impl<T> *mut T`
- `pub unsafe fn write_unaligned(self, value: T)` [contract]
- `pub unsafe fn swap(self, other: *mut T) ghost is_one:`

### core/src/ptr.rt
- `pub use accesses::replace`
- `pub use addresses::`
- `pub use casts::from_mut`
- `pub use casts::from_ref`
- `pub use functions::`
- `pub(crate) use casts::moved_to`
- `pub use bytes::`
- `pub use unaligned::`
- `pub use crate::`
- `pub const fn null<T>() -> *const T` [contract]
- `pub const fn null_mut<T>() -> *mut T` [contract]
- `pub fn eq<T>(one: *const T, other: *const T) -> bool` [contract]
- `pub fn addr_eq<T, U>(one: *const T, other: *const U) -> bool` [contract]
- `pub fn hash<T, H: Hasher>(pointer: *const T, state: &mut H)`
- `impl<T> *const T`
- `pub fn addr(self) -> usize` [contract]
- `pub const fn cast<U>(self) -> *const U` [contract]
- `impl<T> *mut T`
- `pub fn addr(self) -> usize` [contract]
- `pub fn is_null(self) -> bool` [contract]
- `pub const fn cast<U>(self) -> *mut U` [contract]
- `pub const unsafe fn add(self, count: usize) -> *mut T` [contract]
- `pub const unsafe fn read<T>(source: *const T) -> T ghost model:`
- `pub const unsafe fn write<T>(target: *mut T, value: T)` [contract]
- `pub unsafe fn copy_nonoverlapping<T>(source: *const T, target: *mut T, count: usize) ghost models:`
- `pub unsafe fn copy<T>(source: *const T, target: *mut T, count: usize) ghost models:`
- `pub unsafe fn drop_in_place<T: Drop>(target: *mut T) ghost model:`
- `pub struct NonNull<T>`
- `impl<T> Copy for NonNull<T>`
- `impl<T> !Send for NonNull<T>`
- `impl<T> !Sync for NonNull<T>`
- `impl<T> NonNull<T>`
- `pub const unsafe fn new_unchecked(pointer: *mut T) -> NonNull<T>` [contract]
- `pub const fn as_ptr(self) -> *mut T spec` [contract]

### core/src/result.rt
- `pub use crate::option::`
- `pub enum Result<T, E>`
- `impl<T, E> Result<T, E>`
- `pub const fn is_ok(&self) -> bool` [contract]
- `pub const fn is_err(&self) -> bool` [contract]
- `pub fn as_ref(&self) -> Result<&T, &E>` [contract]
- `pub fn as_mut(&mut self) -> Result<&mut T, &mut E>` [contract]
- `pub fn ok(self) -> Option<T> where E: Drop,` [contract]
- `pub fn err(self) -> Option<E> where T: Drop,` [contract]
- `pub fn unwrap_or(self, default: T) -> T where T: Drop, E: Drop,` [contract]
- `pub fn unwrap_or_else<F: FnOnce(E) -> T + Drop>(self, f: F) -> T elim self [ | Ok value ↦ (result ≡ value) × F-Drop.dropped f | Err error ↦ F-FnOnce.post f error result ] }` [contract]
- `pub fn unwrap_or_default(self) -> T where T: Default, E: Drop,` [contract]
- `pub fn is_ok_and<F: FnOnce(T) -> bool + Drop>(self, f: F) -> bool where E: Drop, elim self [ | Ok value ↦ F-FnOnce.post f value result | Err error ↦ (result ≡ false) × E-Drop.dropped error × F-Drop.dropped f ] }` [contract]
- `pub fn is_err_and<F: FnOnce(E) -> bool + Drop>(self, f: F) -> bool where T: Drop, elim self [ | Ok value ↦ (result ≡ false) × T-Drop.dropped value × F-Drop.dropped f | Err error ↦ F-FnOnce.post f error result ] }` [contract]
- `pub fn map<U, F: FnOnce(T) -> U + Drop>(self, f: F) -> Result<U, E> elim self [ | Ok value ↦ (mapped : U) × (result ≡ Ok mapped) × F-FnOnce.post f value mapped | Err error ↦ (result ≡ Err error) × F-Drop.dropped f ] }` [contract]
- `pub fn map_err<U, F: FnOnce(E) -> U + Drop>(self, f: F) -> Result<T, U> elim self [ | Ok value ↦ (result ≡ Ok value) × F-Drop.dropped f | Err error ↦ (mapped : U) × (result ≡ Err mapped) × F-FnOnce.post f error mapped ] }` [contract]
- `pub fn map_or<U: Drop, F: FnOnce(T) -> U + Drop>(self, default: U, f: F) -> U where E: Drop, elim self [ | Ok value ↦ F-FnOnce.post f value result × U-Drop.dropped default | Err error ↦ (result ≡ default) × E-Drop.dropped error × F-Drop.dropped f ] }` [contract]
- `pub fn and_then<U, F: FnOnce(T) -> Result<U, E> + Drop>( self, f: F, ) -> Result<U, E> elim self [ | Ok value ↦ F-FnOnce.post f value result | Err error ↦ (result ≡ Err error) × F-Drop.dropped f ] }` [contract]
- `pub fn or_else<U, F: FnOnce(E) -> Result<T, U> + Drop>(self, f: F) -> Result<T, U>` [contract]
- `pub fn map_or_else<U, D, F>(self, default: D, f: F) -> U where D: FnOnce(E) -> U + Drop, F: FnOnce(T) -> U + Drop,` [contract]
- `pub fn inspect<F: FnOnce(&T) + Drop>(self, f: F) -> Result<T, E>` [contract]
- `pub fn inspect_err<F: FnOnce(&E) + Drop>(self, f: F) -> Result<T, E>` [contract]
- `impl<T: Drop, E: Drop> Result<T, E>`
- `pub fn and<U: Drop>(self, other: Result<U, E>) -> Result<U, E>` [contract]
- `pub fn or<U: Drop>(self, other: Result<T, U>) -> Result<T, U>` [contract]
- `impl<T, E> Result<&T, E>`
- `pub fn copied(self) -> Result<T, E> where T: Copy,` [contract]
- `pub fn cloned(self) -> Result<T, E> where T: Clone, elim self [ | Ok value ↦ (clone : T) × (result ≡ Ok clone) × T-Clone.is_clone value.now clone | Err error ↦ result ≡ Err error ] }` [contract]
- `impl<T, E> Result<Option<T>, E>`
- `pub fn transpose(self) -> Option<Result<T, E>> result ≡ elim self [ | Ok inner ↦ elim inner [ Some value ↦ Some (Ok value) | None ↦ None ] | Err error ↦ Some (Err error) ] }` [contract]
- `impl<T, E> Result<Result<T, E>, E>`
- `pub fn flatten(self) -> Result<T, E>` [contract]

### core/src/simd/aliases.rt
- macro `aliases!`
- `pub type $x1 = $V<$T, 1>`
- `pub type $x2 = $V<$T, 2>`
- `pub type $x4 = $V<$T, 4>`
- `pub type $x8 = $V<$T, 8>`
- `pub type $x16 = $V<$T, 16>`
- `pub type $x32 = $V<$T, 32>`
- `pub type $x64 = $V<$T, 64>`

### core/src/simd/assign.rt
- `impl<T: Lanes<N>, const N: usize> Shl<T> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Shl<Self, Output = Self>,`
- `impl<T: Lanes<N>, const N: usize> Shr<T> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Shr<Self, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> AddAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Add<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> SubAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Sub<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> MulAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Mul<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> DivAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Div<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> RemAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Rem<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> BitAndAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitAnd<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> BitOrAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitOr<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> BitXorAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitXor<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> ShlAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Shl<Other, Output = Self>,`
- `impl<T: SimdElement, Other, const N: usize> ShrAssign<Other> for Simd<T, N> where LaneCount<N>: SupportedLaneCount, Self: Shr<Other, Output = Self>,`
- `impl<T: MaskElement, Other, const N: usize> BitAndAssign<Other> for Mask<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitAnd<Other, Output = Self>,`
- `impl<T: MaskElement, Other, const N: usize> BitOrAssign<Other> for Mask<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitOr<Other, Output = Self>,`
- `impl<T: MaskElement, Other, const N: usize> BitXorAssign<Other> for Mask<T, N> where LaneCount<N>: SupportedLaneCount, Self: BitXor<Other, Output = Self>,`

### core/src/simd/blocks.rt
- `impl<T: Lanes<N>, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub unsafe fn from_slice_unchecked(slice: &[T]) -> Self` [contract]
- `pub unsafe fn copy_to_slice_unchecked(self, slice: &mut [T])` [contract]
- `pub fn extract<const START: usize, const LEN: usize>(self) -> Simd<T, LEN> where T: Lanes<LEN>, LaneCount<LEN>: SupportedLaneCount, panics_only_if` [contract]
- `impl<const N: usize> Simd<u8, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn swizzle_dyn_within<const K: usize>(self, indices: Self) -> Self where LaneCount<K>: SupportedLaneCount, panics_only_if` [contract]

### core/src/simd/bytes.rt
- `pub trait ToBytes`
- `pub(super) fn put<const SIZE: usize>(bytes: &mut [u8], start: usize, lane: [u8`
- macro `to_bytes!`
- macro `signed_to_bytes!`
- `impl ToBytes for Simd<$T, $lanes>`
- `impl<const N: usize> ToBytes for Simd<u8, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> ToBytes for Simd<i8, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/casts.rt
- `pub trait CastLanes<U: SimdElement, const N: usize>: SimdElement where LaneCount<N>: SupportedLaneCount,`
- `impl<T: SimdElement, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn cast<U: SimdElement>(self) -> Simd<U, N> where T: CastLanes<U, N>,` [contract]
- macro `casts!`
- `impl<const N: usize> CastLanes<$U, N> for $T where LaneCount<N>: SupportedLaneCount,`
- macro `same_bits!`
- `impl<const N: usize> Simd<$Unsigned, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn cast_signed(self) -> Simd<$Signed, N>` [contract]
- `impl<const N: usize> Simd<$Signed, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn cast_unsigned(self) -> Simd<$Unsigned, N>` [contract]
- macro `with_integers!`
- `impl CastLane<$Float> for $T`
- `impl<const N: usize> CastLanes<$Float, N> for $T where LaneCount<N>: SupportedLaneCount,`
- `impl CastLane<$T> for $Float`
- `impl<const N: usize> CastLanes<$T, N> for $Float where LaneCount<N>: SupportedLaneCount,`
- macro `between_formats!`
- `impl CastLane<$U> for $T`
- `impl<const N: usize> CastLanes<$U, N> for $T where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> CastLanes<$T, N> for $T where LaneCount<N>: SupportedLaneCount,`
- `pub(crate) fn bits_to_floats<const N: usize>(bits: Simd<u32, N>) -> Simd<f32, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn floats_to_bits<const N: usize>(floats: Simd<f32, N>) -> Simd<u32, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn words_to_reals<const N: usize>(bits: Simd<u64, N>) -> Simd<f64, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn reals_to_words<const N: usize>(floats: Simd<f64, N>) -> Simd<u64, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn halves_to_words(halves: Simd<u32, 8>) -> Simd<u64, 4>` [contract]
- `pub(crate) fn words_to_halves(words: Simd<u64, 4>) -> Simd<u32, 8>` [contract]

### core/src/simd/cmp.rt
- `pub trait SimdPartialEq`
- `pub trait SimdPartialOrd: SimdPartialEq`
- `pub trait SimdOrd: SimdPartialOrd`

### core/src/simd/division.rt
- macro `operator!`
- `impl Divides<$Part> for $T`
- `impl<const N: usize> $Trait for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- macro `division!`

### core/src/simd/elementary.rt
- `pub trait Elementary`
- macro `methods!`
- `impl<const N: usize> Elementary for Simd<f32, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Elementary for Simd<f64, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/exact.rt
- macro `exact!`
- `impl<const N: usize> Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn strict_add(self, other: Self) -> Self panics_only_if` [contract]
- `pub fn strict_sub(self, other: Self) -> Self panics_only_if` [contract]
- `pub unsafe fn unchecked_add(self, other: Self) -> Self` [contract]
- `pub unsafe fn unchecked_sub(self, other: Self) -> Self` [contract]
- `pub unsafe fn unchecked_mul(self, other: Self) -> Self` [contract]

### core/src/simd/floats.rt
- macro `floats!`
- `impl<const N: usize> SimdFloat for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> StdFloat for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Add for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Sub for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Mul for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Div for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Neg for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/integers.rt
- macro `integers!`
- `impl<const N: usize> SimdOrd for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Add for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Sub for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Mul for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> BitAnd for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> BitOr for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> BitXor for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Shl for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Shr for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Not for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- macro `unsigned!`
- `impl<const N: usize> SimdUint for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- macro `signed!`
- `impl<const N: usize> SimdInt for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Neg for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Simd<u8, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn swizzle_dyn(self, indices: Self) -> Self` [contract]

### core/src/simd/lanes.rt
- macro `select!`
- `impl<const N: usize> Select<Simd<$T, N>> for Mask<$M, N> where LaneCount<N>: SupportedLaneCount,`
- macro `arrays!`
- `impl<const N: usize> Lanes<N> for $T where LaneCount<N>: SupportedLaneCount,`
- macro `lanes!`
- `impl<const N: usize> SimdPartialEq for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> SimdPartialOrd for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> PartialEq for Simd<$T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/mask.rt
- `pub trait Sealed`
- `pub trait MaskElement: SimdElement + sealed::Sealed`
- `pub struct Mask<T: MaskElement, const N: usize> where LaneCount<N>: SupportedLaneCount,`
- `impl<T: MaskElement, const N: usize> Model for Mask<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub trait MaskLanes<const N: usize>: MaskElement where LaneCount<N>: SupportedLaneCount,`
- `pub trait Select<V>`
- `impl<T: MaskLanes<N>, const N: usize> Mask<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn from_bitmask(bitmask: u64) -> Self panics_only_if` [contract]
- `pub fn to_bitmask(self) -> u64 panics_only_if` [contract]
- `pub fn splat(value: bool) -> Self` [contract]
- `pub fn to_simd(self) -> Simd<T, N>` [contract]
- `pub fn test(&self, index: usize) -> bool panics_only_if` [contract]
- `pub fn any(self) -> bool panics_only_if` [contract]
- `pub fn all(self) -> bool panics_only_if` [contract]
- `pub fn first_set(self) -> Option<usize> let lanes = T-MaskLanes.bools self in result ≡ cond (specs.simd.any lanes) (Some (specs.simd.leading_unset lanes)) None } panics_only_if` [contract]
- `pub(crate) fn every_lane<const N: usize>() -> u64` [contract]
- `impl<T: MaskLanes<N>, const N: usize> Default for Mask<T, N> where LaneCount<N>: SupportedLaneCount,`
- macro `operator!`
- `impl<const N: usize> $Trait for Mask<$T, N> where LaneCount<N>: SupportedLaneCount,`
- macro `masks!`
- `impl sealed::Sealed for $T`
- `impl MaskElement for $T`
- `impl<const N: usize> MaskLanes<N> for $T where LaneCount<N>: SupportedLaneCount,`
- `impl<const N: usize> Not for Mask<$T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/memory.rt
- `impl<T: Lanes<N>, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn load_or(slice: &[T], or: Self) -> Self` [contract]
- `pub fn load_select<M: MaskLanes<N>>(slice: &[T], enable: Mask<M, N>, or: Self) -> Self panics_only_if` [contract]
- `pub fn store_select<M: MaskLanes<N>>(self, slice: &mut [T], enable: Mask<M, N>) specs.simd.Gathers (length slice.old) slice.new self (specs.simd.is_set (M-MaskLanes.bools enable)) (λ i. i) slice.old } panics_only_if` [contract]
- `pub fn gather_or(slice: &[T], indices: Simd<usize, N>, or: Self) -> Self` [contract]
- `pub(super) fn element_or<T: Copy>(is_enabled: bool, slice: &[T], index: usize, or: T) -> T` [contract]

### core/src/simd/moves.rt
- macro `simd_swizzle!`
- `impl<T: Lanes<N>, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn reverse(self) -> Self` [contract]
- `pub fn rotate_elements_left<const OFFSET: usize>(self) -> Self panics_only_if` [contract]
- `pub fn rotate_elements_right<const OFFSET: usize>(self) -> Self panics_only_if` [contract]
- `pub fn interleave(self, other: Self) -> (Self, Self) panics_only_if` [contract]
- `pub fn deinterleave(self, other: Self) -> (Self, Self) panics_only_if` [contract]
- `pub fn resize<const M: usize>(self, value: T) -> Simd<T, M> where T: Lanes<M>, LaneCount<M>: SupportedLaneCount,` [contract]
- `pub fn swizzle<const M: usize>(self, indices: [usize`
- `pub fn shuffle<const M: usize>(self, other: Self, indices: [usize`

### core/src/simd/num.rt
- `pub trait SimdUint`
- `pub trait SimdInt`
- `pub trait SimdFloat`
- `pub trait StdFloat`

### core/src/simd/prelude.rt
- `pub use crate::simd::aliases::*`
- `pub use crate::simd::cmp::`
- `pub use crate::simd::num::`
- `pub use crate::simd::`

### core/src/simd/shuffles.rt
- `pub(super) trait Shuffles<const K: usize>: SimdElement where LaneCount<K>: SupportedLaneCount,`
- macro `shuffles!`
- `impl Shuffles<$count> for $T`
- `pub(crate) fn recount<T: SimdElement, const N: usize, const K: usize>(vector: Simd<T, N>) -> Simd<T, K> where LaneCount<N>: SupportedLaneCount, LaneCount<K>: SupportedLaneCount,` [contract]
- `pub(super) fn reversed<T: Shuffles<K>, const N: usize, const K: usize>(vector: Simd<T, N>) -> Simd<T, N> where LaneCount<N>: SupportedLaneCount, LaneCount<K>: SupportedLaneCount,` [contract]
- `pub(super) fn woven<T: Shuffles<K>, const N: usize, const K: usize>( first: Simd<T, N>, second: Simd<T, N>, ) -> (Simd<T, N>, Simd<T, N>) where LaneCount<N>: SupportedLaneCount, LaneCount<K>: SupportedLaneCount,` [contract]
- `pub(super) fn alternate<T: Shuffles<K>, const N: usize, const K: usize>( first: Simd<T, N>, second: Simd<T, N>, ) -> (Simd<T, N>, Simd<T, N>) where LaneCount<N>: SupportedLaneCount, LaneCount<K>: SupportedLaneCount,` [contract]
- `pub(super) fn rotated<T: Shuffles<K>, const N: usize, const K: usize>( vector: Simd<T, N>, by: usize, is_left: bool, ) -> Simd<T, N> where LaneCount<N>: SupportedLaneCount, LaneCount<K>: SupportedLaneCount,` [contract]

### core/src/simd/vector.rt
- `pub trait Lanes<const N: usize>: SimdElement where LaneCount<N>: SupportedLaneCount,`
- `impl<T: Lanes<N>, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub const LEN: usize = N`
- `pub fn len(&self) -> usize` [contract]
- `pub fn splat(value: T) -> Self` [contract]
- `pub fn from_array(array: [T`
- `pub fn to_array(self) -> [T`
- `pub fn from_slice(slice: &[T]) -> Self panics_only_if` [contract]
- `pub fn copy_to_slice(self, slice: &mut [T]) panics_only_if` [contract]
- `impl<T: Lanes<N>, const N: usize> From<[T`
- `impl<T: Lanes<N>, const N: usize> From<Simd<T, N>> for [T`
- `impl<T: Lanes<N> + Default, const N: usize> Default for Simd<T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd/views.rt
- `impl<T: SimdElement, const N: usize> Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `pub fn as_array(&self) -> &[T`
- `pub fn as_mut_array(&mut self) -> &mut [T`
- `impl<T: SimdElement, const N: usize> Index<usize> for Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<T: SimdElement, const N: usize> IndexMut<usize> for Simd<T, N> where LaneCount<N>: SupportedLaneCount,`

### core/src/simd.rt
- `pub(crate) mod casts`
- `pub mod cmp`
- `pub(crate) mod mask`
- `pub mod num`
- `pub mod prelude`
- `pub(crate) mod shuffles`
- `pub use aliases::*`
- `pub use bytes::ToBytes`
- `pub use casts::CastLanes`
- `pub use crate::simd_swizzle`
- `pub use elementary::Elementary`
- `pub use mask::`
- `pub use num::StdFloat`
- `pub use vector::Lanes`
- `pub struct Simd<T: SimdElement, const N: usize> where LaneCount<N>: SupportedLaneCount`
- `impl<T: SimdElement, const N: usize> Copy for Simd<T, N> where LaneCount<N>: SupportedLaneCount`
- `unsafe impl<T: SimdElement, const N: usize> Owns for Simd<T, N> where LaneCount<N>: SupportedLaneCount`
- `unsafe impl<T: SimdElement, const N: usize> Sync for Simd<T, N> where LaneCount<N>: SupportedLaneCount`
- `pub trait SimdElement: Copy`
- `impl SimdElement for u8`
- `impl SimdElement for u16`
- `impl SimdElement for u32`
- `impl SimdElement for u64`
- `impl SimdElement for usize`
- `impl SimdElement for i8`
- `impl SimdElement for i16`
- `impl SimdElement for i32`
- `impl SimdElement for i64`
- `impl SimdElement for f32`
- `impl SimdElement for f64`
- `pub struct LaneCount<const N: usize>`
- `pub trait SupportedLaneCount`
- `impl SupportedLaneCount for LaneCount<1>`
- `impl SupportedLaneCount for LaneCount<2>`
- `impl SupportedLaneCount for LaneCount<4>`
- `impl SupportedLaneCount for LaneCount<8>`
- `impl SupportedLaneCount for LaneCount<16>`
- `impl SupportedLaneCount for LaneCount<32>`
- `impl SupportedLaneCount for LaneCount<64>`

### core/src/slice/arrays.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub const fn as_array<const N: usize>(self) -> Option<&'a [T`
- `pub fn first_chunk<const N: usize>(self) -> Option<&'a [T`
- `pub fn last_chunk<const N: usize>(self) -> Option<&'a [T`
- `pub fn split_first_chunk<const N: usize>(self) -> Option<(&'a [T`
- `pub fn split_last_chunk<const N: usize>(self) -> Option<(&'a [T], &'a [T`
- `impl<'a, T> MutSlice<'a, T>`
- `pub const fn as_mut_array<const N: usize>(self) -> Option<&'a mut [T`
- `pub fn first_chunk_mut<const N: usize>(self) -> Option<&'a mut [T`
- `pub fn last_chunk_mut<const N: usize>(self) -> Option<&'a mut [T`
- `pub fn split_first_chunk_mut<const N: usize>(self) -> Option<(&'a mut [T`
- `pub fn split_last_chunk_mut<const N: usize>(self) -> Option<(&'a mut [T], &'a mut [T`
- `pub fn chunk_at_mut<'a, T, const N: usize>(slice: &'a mut [T], start: usize) -> &'a mut [T`
- `pub fn copy_chunk_at<T: Copy, const N: usize>(slice: &[T], start: usize) -> [T`

### core/src/slice/ascii/runs.rt
- `pub(super) const SHORT: usize = 16`
- `pub(super) fn is_ascii(bytes: &[u8]) -> bool` [contract]
- `pub(super) fn are_same_but_case(one: &[u8], other: &[u8]) -> bool` [contract]
- `pub(super) fn change_case(bytes: &mut [u8], first: u8)` [contract]
- `pub(super) fn is_ascii_before(bytes: &[u8], end: usize, count: usize) -> bool` [contract]
- `pub(crate) fn is_ascii_stride(bytes: &[u8], end: usize) -> bool` [contract]
- macro `runs!`
- `pub(super) fn are_same_words(one: &[u8], other: &[u8], end: usize) -> bool` [contract]

### core/src/slice/ascii.rt
- `pub(crate) mod runs`
- `impl<'a> RefSlice<'a, u8>`
- `pub fn is_ascii(self) -> bool` [contract]
- `pub fn eq_ignore_ascii_case(self, other: &[u8]) -> bool` [contract]
- `pub fn trim_ascii_start(self) -> &'a [u8]` [contract]
- `pub fn trim_ascii_end(self) -> &'a [u8]` [contract]
- `pub fn trim_ascii(self) -> &'a [u8] (middle : List ℕ) × specs.search.DropsLeading specs.char.is_ascii_whitespace self.now middle × specs.search.DropsTrailing specs.char.is_ascii_whitespace middle result.now }` [contract]
- `impl<'a> MutSlice<'a, u8>`
- `pub fn make_ascii_lowercase(self)` [contract]
- `pub fn make_ascii_uppercase(self)` [contract]

### core/src/slice/back_chunks.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn rchunks(self, size: usize) -> RChunks<'a, T> panics_only_if` [contract]
- `pub fn rchunks_exact(self, size: usize) -> RChunksExact<'a, T> let start = length self.now % size in 0 < size × (result.chunks.rest ≡ drop start self.now) × (result.chunks.size ≡ size) × (result.remainder ≡ take start self.now) } panics_only_if` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn rchunks_mut(self, size: usize) -> RChunksMut<'a, T> panics_only_if` [contract]
- `pub fn rchunks_exact_mut(self, size: usize) -> RChunksExactMut<'a, T> panics_only_if` [contract]
- `pub(super) fn left_over(len: usize, size: usize) -> usize` [contract]
- `pub struct RChunks<'a, T>`
- `impl<'a, T> Model for RChunks<'a, T>`
- `impl<'a, T> Iterator for RChunks<'a, T>`
- `impl<'a, T> FusedIterator for RChunks<'a, T>`
- `impl<'a, T> DoubleEndedIterator for RChunks<'a, T>`
- `impl<'a, T> ExactSizeIterator for RChunks<'a, T>`
- `pub struct RChunksMut<'a, T>`
- `impl<'a, T> Model for RChunksMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for RChunksMut<'a, T>`
- `impl<'a, T> Iterator for RChunksMut<'a, T>`
- `impl<'a, T> FusedIterator for RChunksMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for RChunksMut<'a, T>`
- `impl<'a, T> ExactSizeIterator for RChunksMut<'a, T>`
- `pub struct RChunksExact<'a, T>`
- `impl<'a, T> Model for RChunksExact<'a, T>`
- `impl<'a, T> RChunksExact<'a, T>`
- `pub fn remainder(&self) -> &'a [T]` [contract]
- `impl<'a, T> Iterator for RChunksExact<'a, T>`
- `impl<'a, T> FusedIterator for RChunksExact<'a, T>`
- `impl<'a, T> DoubleEndedIterator for RChunksExact<'a, T>`
- `impl<'a, T> ExactSizeIterator for RChunksExact<'a, T>`
- `pub struct RChunksExactMut<'a, T>`
- `impl<'a, T> Model for RChunksExactMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for RChunksExactMut<'a, T>`
- `impl<'a, T> RChunksExactMut<'a, T>`
- `pub fn into_remainder(self) -> &'a mut [T]` [contract]
- `impl<'a, T> Iterator for RChunksExactMut<'a, T>`
- `impl<'a, T> FusedIterator for RChunksExactMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for RChunksExactMut<'a, T>`
- `impl<'a, T> ExactSizeIterator for RChunksExactMut<'a, T>`

### core/src/slice/boundaries.rt
- `pub fn first_match<T, P>(items: &[T], matches: &mut P) -> Option<usize> where P: FnMut(&T) -> bool + Unconditional,` [contract]
- `pub fn last_match<T, P>(items: &[T], count: usize, matches: &mut P) -> Option<usize> where P: FnMut(&T) -> bool + Unconditional, specs.splitting.FindsLast (specs.splitting.OfElement P-FnMut.post items.now) true count matches.old result matches.new }` [contract]
- `pub fn first_break<T, P>(items: &[T], are_together: &mut P) -> Option<usize> where P: FnMut(&T, &T) -> bool + Unconditional,` [contract]
- `pub fn last_break<T, P>(items: &[T], are_together: &mut P) -> Option<usize> where P: FnMut(&T, &T) -> bool + Unconditional,` [contract]
- `pub fn count_groups<T, P>(items: &[T], are_together: &mut P) -> usize where P: FnMut(&T, &T) -> bool + Unconditional, specs.iter.Folds (specs.splitting.Groups specs.splitting.shared true (specs.splitting.first_break P-FnMut.post)) (specs.iter.Plain specs.results.Tallies) (record` [contract]
- `pub fn after_or(otherwise: usize, found: Option<usize>, len: usize) -> usize` [contract]

### core/src/slice/bounds.rt
- `impl<'a, T> SliceIndex<&'a [T]> for Bounds`
- `impl<'a, T> SliceIndex<&'a mut [T]> for Bounds`

### core/src/slice/comparing.rt
- `pub(crate) fn compare_starts(left: &[u8], right: &[u8], len: usize) -> i8 ((i : ℕ) → specs.hash.get_or left.now i 0 < 256) → ((i : ℕ) → specs.hash.get_or right.now i 0 < 256) → specs.cmp.text_cmp left.now right.now ≡ specs.cmp.and_then (specs.cmp.int_cmp result (pos 0)) (specs.cmp.nat_cmp (length left.now) (length right.now)) }` [contract]
- `pub(crate) fn are_equal(left: &[u8], right: &[u8]) -> bool` [contract]
- `pub(crate) fn order(left: &[u8], right: &[u8]) -> Ordering` [contract]
- `pub(crate) fn are_same(left: &[u8], right: &[u8]) -> bool` [contract]

### core/src/slice/copying.rt
- `pub(super) fn copy_all<T: Copy>(target: &mut [T], source: &[T])` [contract]
- `pub unsafe fn copy_to_raw<T: Copy>(source: &[T], target: *mut T)` [contract]
- `pub fn copy_run<T: Copy>(items: &mut [T], source: usize, target: usize, count: usize) items.new ≡ take target items.old ++ (take count (drop source items.old) ++ drop (target + count) items.old) }` [contract]
- `pub fn fill_bytes(items: &mut [u8], byte: u8)` [contract]
- `pub fn fill_copies<T: Copy>(items: &mut [T], value: T)` [contract]
- `pub(crate) fn read_array<T: Copy, const N: usize>(items: &[T]) -> [T`

### core/src/slice/disjoint/keeping.rt
- `pub(super) struct Keeping<'a, T>`
- `unsafe impl<'a, T> Owns for Keeping<'a, T>`
- `unsafe impl<T: Send> Send for Keeping<'_, T>`
- `unsafe impl<T: Sync> Sync for Keeping<'_, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for Keeping<'a, T>`
- `impl<'a, K, V> Keeping<'a, (K, V)>`
- `pub(super) fn new(items: &'a mut [(K, V)]) -> Self` [contract]
- `pub(super) fn split_first(self) -> ((&'a K, &'a mut V), Self)` [contract]
- `pub(super) fn split_last(self) -> ((&'a K, &'a mut V), Self)` [contract]

### core/src/slice/disjoint/lender.rt
- `pub(super) struct Lender<'a, T>`
- `impl<T> !Send for Lender<'_, T>`
- `impl<T> !Sync for Lender<'_, T>`
- `unsafe impl<'a, T> Owns for Lender<'a, T>`
- `impl<'a, T> Lender<'a, T>`
- `pub(super) fn new(whole: &'a mut [T]) -> Lender<'a, T>` [contract]
- `pub(super) fn lend(self, start: usize, len: usize) -> (&'a mut [T], Lender<'a, T>) specs.disjoint.Cuts self (record` [contract]
- `pub(super) fn give_back(self) -> Lender<'a, T>` [contract]

### core/src/slice/disjoint/pairs.rt
- `pub fn pairs_mut<'a, K, V>(items: &'a mut [(K, V)]) -> PairsMut<'a, K, V>` [contract]
- `pub struct PairsMut<'a, K, V>`
- `impl<'a, K, V> Model for PairsMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K, #[may_dangle] V> Drop<m> for PairsMut<'a, K, V>`
- `impl<'a, K, V> Iterator for PairsMut<'a, K, V>`
- `impl<'a, K, V> FusedIterator for PairsMut<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for PairsMut<'a, K, V>`
- `impl<'a, K, V> ExactSizeIterator for PairsMut<'a, K, V>`

### core/src/slice/disjoint/unproved.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub unsafe fn align_to<U>(self) -> (&'a [T], &'a [U], &'a [T])`
- `impl<'a, T> MutSlice<'a, T>`
- `pub unsafe fn align_to_mut<U>(self) -> (&'a mut [T], &'a mut [U], &'a mut [T])`

### core/src/slice/disjoint.rt
- `pub use pairs::`
- `pub enum GetDisjointMutError`
- `pub struct Seal`
- `pub trait GetDisjointMutIndex<'a, T>: Drop`
- `impl<'a, T: 'a> GetDisjointMutIndex<'a, T> for usize`
- `impl<'a, T> GetDisjointMutIndex<'a, T> for Range<usize>`
- `impl<'a, T> GetDisjointMutIndex<'a, T> for RangeInclusive<usize>`
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn get_disjoint_mut<I: GetDisjointMutIndex<'a, T>, const N: usize>( self, indices: [I`
- `impl<'a, 'b, T, I> Lending<'a, 'b, T, I>`
- `impl<'a, 'b, T, I: GetDisjointMutIndex<'a, T>> Step<(), I::Output> for Lending<'a, 'b, T, I>`

### core/src/slice/edit.rt
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn swap(self, one: usize, other: usize) panics_only_if` [contract]
- `pub fn reverse(self)` [contract]
- `pub fn copy_from_slice(self, source: &[T]) where T: Copy, panics_only_if` [contract]
- `pub fn fill(self, value: T) where T: Clone + Drop, specs.clone.AreClones (specs.clone.or_itself T-Clone.is_clone) (specs.slice.replicate (length self.old) value) self.new }` [contract]
- `pub(super) fn swap_unchecked<T>(items: &mut [T], one: usize, other: usize)` [contract]

### core/src/slice/ends.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub const fn is_empty(self) -> bool` [contract]
- `pub const fn first(self) -> Option<&'a T>` [contract]
- `pub const fn last(self) -> Option<&'a T> let len = length self.now in specs.slice.Gets (0 < len) (λ it. specs.slice.HasAt self.now (len - 1) it.now) result }` [contract]
- `pub const fn split_first(self) -> Option<(&'a T, &'a [T])>` [contract]
- `pub const fn split_last(self) -> Option<(&'a T, &'a [T])>` [contract]
- `pub const fn split_at_checked(self, middle: usize) -> Option<(&'a [T], &'a [T])> specs.slice.Gets (middle ≤ length self.now) (λ it. (it.0.now ≡ take middle self.now) × (it.1.now ≡ drop middle self.now)) result }` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn first_mut(self) -> Option<&'a mut T> specs.slice.GetsOr (0 < length self.old) (specs.slice.LendsAt self 0) (specs.slice.IsKept self) result }` [contract]
- `pub fn last_mut(self) -> Option<&'a mut T> let len = length self.old in specs.slice.GetsOr (0 < len) (specs.slice.LendsAt self (len - 1)) (specs.slice.IsKept self) result }` [contract]

### core/src/slice/index.rt
- `pub trait SliceIndex<S>`
- `pub fn checked_subslice<I: SliceIndex<S>, S>(range: I, slice: S) -> I::Output panics_only_if` [contract]
- `pub(crate) fn after(last: usize, len: usize) -> usize` [contract]
- `impl<'a, T> SliceIndex<&'a [T]> for usize`
- `impl<'a, T> SliceIndex<&'a [T]> for Range<usize>`
- `impl<'a, T> SliceIndex<&'a [T]> for RangeFrom<usize>`
- `impl<'a, T> SliceIndex<&'a [T]> for RangeTo<usize>`
- `impl<'a, T> SliceIndex<&'a [T]> for RangeToInclusive<usize>`
- `impl<'a, T> SliceIndex<&'a [T]> for RangeInclusive<usize>`
- `impl<'a, T> SliceIndex<&'a [T]> for RangeFull`
- `impl<'a, T> SliceIndex<&'a mut [T]> for usize`
- `impl<'a, T> SliceIndex<&'a mut [T]> for Range<usize>`
- `impl<'a, T> SliceIndex<&'a mut [T]> for RangeFrom<usize>`
- `impl<'a, T> SliceIndex<&'a mut [T]> for RangeTo<usize>`
- `impl<'a, T> SliceIndex<&'a mut [T]> for RangeToInclusive<usize>`
- `impl<'a, T> SliceIndex<&'a mut [T]> for RangeInclusive<usize>`
- `impl<'a, T> SliceIndex<&'a mut [T]> for RangeFull`

### core/src/slice/iter.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn iter(self) -> Iter<'a, T>` [contract]
- `pub fn windows(self, size: usize) -> Windows<'a, T> panics_only_if` [contract]
- `pub fn chunks(self, size: usize) -> Chunks<'a, T> panics_only_if` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn iter_mut(self) -> IterMut<'a, T>` [contract]
- `impl<'a, T> IntoIterator for &'a [T]`
- `impl<'a, T> IntoIterator for &'a mut [T]`
- `pub struct Iter<'a, T>`
- `impl<'a, T> Model for Iter<'a, T>`
- `impl<'a, T> Iter<'a, T>`
- `pub fn as_slice(&self) -> &'a [T]` [contract]
- `pub(crate) fn pass_front(&mut self, count: usize)` [contract]
- `impl<'a, T> Clone for Iter<'a, T>`
- `impl<'a, T> Iterator for Iter<'a, T>`
- `impl<'a, T> FusedIterator for Iter<'a, T>`
- `impl<'a, T> DoubleEndedIterator for Iter<'a, T>`
- `impl<'a, T> ExactSizeIterator for Iter<'a, T>`
- `pub struct IterMut<'a, T>`
- `impl<'a, T> Model for IterMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for IterMut<'a, T>`
- `impl<'a, T> Iterator for IterMut<'a, T>`
- `impl<'a, T> FusedIterator for IterMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for IterMut<'a, T>`
- `impl<'a, T> ExactSizeIterator for IterMut<'a, T>`
- `impl<'a, T> IterMut<'a, T>`
- `pub fn as_slice(&self) -> &[T]` [contract]
- `pub fn into_slice(self) -> &'a mut [T]` [contract]
- `pub(crate) fn pass_front(&mut self, count: usize)` [contract]
- `impl<'a, T> Default for Iter<'a, T>`
- `impl<'a, T> Default for IterMut<'a, T>`
- `pub struct Windows<'a, T>`
- `impl<'a, T> Model for Windows<'a, T>`
- `impl<'a, T> Iterator for Windows<'a, T>`
- `impl<'a, T> FusedIterator for Windows<'a, T>`
- `impl<'a, T> DoubleEndedIterator for Windows<'a, T>`
- `impl<'a, T> ExactSizeIterator for Windows<'a, T>`
- `pub struct Chunks<'a, T>`
- `impl<'a, T> Model for Chunks<'a, T>`
- `impl<'a, T> Iterator for Chunks<'a, T>`
- `impl<'a, T> FusedIterator for Chunks<'a, T>`
- `impl<'a, T> DoubleEndedIterator for Chunks<'a, T>`
- `impl<'a, T> ExactSizeIterator for Chunks<'a, T>`
- `pub(super) fn chunk_count(len: usize, size: usize) -> usize` [contract]
- `pub(super) fn in_chunks(len: usize, size: usize, count: usize) -> usize` [contract]
- `pub(super) fn without_chunks(len: usize, size: usize, count: usize) -> usize` [contract]
- `pub(super) fn split_at_most<'a, T>(items: &'a [T], count: usize) -> (&'a [T], &'a [T])` [contract]

### core/src/slice/loading.rt
- `pub(crate) fn load_u64(bytes: &[u8], end: usize) -> (u64, u16) result.1 ≡ 1 → result.0 ≡ specs.bytes.from_digits (λ k. specs.hash.get_or bytes.now (end - 8 + k) 0) 0 8 }` [contract]
- macro `whole!`
- `pub(crate) const fn $join(bytes: [u8`
- `pub(crate) const fn $store(bytes: &mut [u8`

### core/src/slice/moves.rt
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn rotate_left(self, count: usize) panics_only_if` [contract]
- `pub fn rotate_right(self, count: usize) panics_only_if` [contract]
- `pub fn copy_within<R: RangeBounds<usize> + Drop>(self, source: R, target: usize) where T: Copy, specs.bound.Picks (R-RangeBounds.starts_at source) (R-RangeBounds.ends_at source) (length self.old) λ start end. target + (end - start) ≤ length self.old × (self.new ≡ take target self.old ++ (take (end - start) (drop start self.old) ++ drop (target + (end - start)) self.old)) } panics_only_if` [contract]
- `pub fn clone_from_slice(self, source: &[T]) where T: Clone + Drop, panics_only_if` [contract]
- `pub fn swap_with_slice(self, other: &mut [T]) panics_only_if` [contract]
- `pub fn fill_with<F: FnMut() -> T + Unconditional + Drop>(self, mut make: F) where T: Drop,`

### core/src/slice/nested.rt
- `impl<'a, T, const N: usize> RefSlice<'a, [T`
- `pub fn as_flattened(self) -> &'a [T] panics_only_if` [contract]
- `impl<'a, T, const N: usize> MutSlice<'a, [T`
- `pub fn as_flattened_mut(self) -> &'a mut [T] panics_only_if` [contract]
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn as_chunks<const N: usize>(self) -> (&'a [[T`
- `pub fn as_rchunks<const N: usize>(self) -> (&'a [T], &'a [[T`
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn as_chunks_mut<const N: usize>(self) -> (&'a mut [[T`
- `pub fn as_rchunks_mut<const N: usize>(self) -> (&'a mut [T], &'a mut [[T`
- `pub(super) const fn group<T, const N: usize>(items: &[T], count: usize) -> &[[T`

### core/src/slice/parts.rt
- `pub fn range<R: RangeBounds<usize> + Drop>(range: R, all: RangeTo<usize>) -> Range<usize> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) all.end λ start end. (result.start ≡ start) × (result.end ≡ end) } panics_only_if` [contract]
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn chunks_exact(self, size: usize) -> ChunksExact<'a, T> let end = length self.now - length self.now % size in 0 < size × (result.chunks.rest ≡ take end self.now) × (result.chunks.size ≡ size) × (result.remainder ≡ drop end self.now) } panics_only_if` [contract]
- `pub fn strip_prefix(self, prefix: &[T]) -> Option<&'a [T]> where T: PartialEq, let len = length prefix.now in specs.slice.Gets (len ≤ length self.now × (specs.cmp.list_eq T-PartialEq.eq (take len self.now) prefix.now ≡ true)) (λ rest. rest.now ≡ drop len self.now) result }` [contract]
- `pub fn strip_suffix(self, suffix: &[T]) -> Option<&'a [T]> where T: PartialEq, let start = length self.now - length suffix.now in specs.slice.Gets (length suffix.now ≤ length self.now × (specs.cmp.list_eq T-PartialEq.eq (drop start self.now) suffix.now ≡ true)) (λ rest. rest.now ≡ take start self.now) result }` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn chunks_mut(self, size: usize) -> ChunksMut<'a, T> panics_only_if` [contract]
- `pub fn chunks_exact_mut(self, size: usize) -> ChunksExactMut<'a, T> specs.slice.LendsHalves self (length self.old - length self.old % size) result.chunks.rest result.remainder } panics_only_if` [contract]
- `pub fn split_at_mut_checked(self, middle: usize) -> Option<(&'a mut [T], &'a mut [T])> specs.slice.GetsOr (middle ≤ length self.old) (λ it. specs.slice.LendsHalves self middle it.0 it.1) (specs.slice.IsKept self) result }` [contract]
- `pub fn split_first_mut(self) -> Option<(&'a mut T, &'a mut [T])> specs.slice.GetsOr (0 < length self.old) (λ it. specs.slice.LendsFirst self it.0 it.1) (specs.slice.IsKept self) result }` [contract]
- `pub fn split_last_mut(self) -> Option<(&'a mut T, &'a mut [T])> specs.slice.GetsOr (0 < length self.old) (λ it. specs.slice.LendsLast self it.0 it.1) (specs.slice.IsKept self) result }` [contract]
- `pub(super) fn round_down(len: usize, size: usize) -> usize` [contract]
- `pub(super) fn check_size(size: usize) panics_only_if` [contract]
- `pub struct ChunksExact<'a, T>`
- `impl<'a, T> Model for ChunksExact<'a, T>`
- `impl<'a, T> ChunksExact<'a, T>`
- `pub fn remainder(&self) -> &'a [T]` [contract]
- `impl<'a, T> Iterator for ChunksExact<'a, T>`
- `impl<'a, T> FusedIterator for ChunksExact<'a, T>`
- `impl<'a, T> DoubleEndedIterator for ChunksExact<'a, T>`
- `impl<'a, T> ExactSizeIterator for ChunksExact<'a, T>`
- `pub struct ChunksMut<'a, T>`
- `impl<'a, T> Model for ChunksMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for ChunksMut<'a, T>`
- `impl<'a, T> Iterator for ChunksMut<'a, T>`
- `impl<'a, T> FusedIterator for ChunksMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for ChunksMut<'a, T>`
- `impl<'a, T> ExactSizeIterator for ChunksMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for WholeChunksMut<'a, T>`
- `pub struct ChunksExactMut<'a, T>`
- `impl<'a, T> Model for ChunksExactMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for ChunksExactMut<'a, T>`
- `impl<'a, T> ChunksExactMut<'a, T>`
- `pub fn into_remainder(self) -> &'a mut [T]` [contract]
- `impl<'a, T> Iterator for ChunksExactMut<'a, T>`
- `impl<'a, T> FusedIterator for ChunksExactMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for ChunksExactMut<'a, T>`
- `impl<'a, T> ExactSizeIterator for ChunksExactMut<'a, T>`
- `pub(super) fn split_at_most_mut<'a, T>(items: &'a mut [T], count: usize) -> (&'a mut [T], &'a mut [T])` [contract]

### core/src/slice/patterns.rt
- `pub const fn middle<'a, T>(slice: &'a [T], front: usize, back: usize) -> &'a [T] let last = drop (length slice.now - back) slice.now in drop front slice.now ≡ cond (eqb back 0) result.now (result.now ++ last) }` [contract]
- `pub const fn middle_mut<'a, T>(slice: &'a mut [T], front: usize, back: usize) -> &'a mut [T] let last = drop (length slice.old - back) slice.old in drop front slice.old ≡ cond (eqb back 0) result.old (result.old ++ last) } let last = drop (length slice.old - back) slice.old in slice.new ≡ take front slice.old ++ cond (eqb back 0) result.new (result.new ++ last) }` [contract]
- `pub const fn split_first_mut<'a, T>(slice: &'a mut [T]) -> (&'a mut T, &'a mut [T])` [contract]
- `pub const fn split_last_mut<'a, T>(slice: &'a mut [T]) -> (&'a mut T, &'a mut [T])` [contract]

### core/src/slice/picking.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub unsafe fn get_unchecked<I: SliceIndex<Self>>(self, index: I) -> I::Output` [contract]
- `pub const unsafe fn split_at_unchecked(self, middle: usize) -> (&'a [T], &'a [T])` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub const unsafe fn split_at_mut_unchecked(self, middle: usize) -> (&'a mut [T], &'a mut [T])` [contract]
- `pub unsafe fn get_unchecked_mut<I: SliceIndex<Self>>(self, index: I) -> I::Output` [contract]

### core/src/slice/places.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn as_ptr_range(self) -> Range<*const T>`
- `pub fn element_offset(self, element: &T) -> Option<usize> panics_only_if` [contract]
- `pub fn array_windows<const N: usize>(self) -> ArrayWindows<'a, T, N> panics_only_if` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn as_mut_ptr_range(self) -> Range<*mut T>`
- `pub struct ArrayWindows<'a, T, const N: usize>`
- `impl<'a, T, const N: usize> Model for ArrayWindows<'a, T, N>`
- `impl<'a, T, const N: usize> Iterator for ArrayWindows<'a, T, N>`
- `impl<'a, T, const N: usize> DoubleEndedIterator for ArrayWindows<'a, T, N>`
- `impl<'a, T, const N: usize> ExactSizeIterator for ArrayWindows<'a, T, N>`
- `impl<'a, T, const N: usize> FusedIterator for ArrayWindows<'a, T, N>`

### core/src/slice/search.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn binary_search(self, item: &T) -> Result<usize, usize> where T: Ord, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } specs.cmp.IsSorted T-Ord.cmp self.now → specs.search.Finds (λ x. T-Ord.cmp x item.now) self.now result }` [contract]
- `pub fn binary_search_by<F>(self, compare: F) -> Result<usize, usize> where F: FnMut(&'a T) -> Ordering + Unconditional + Drop, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } (order : T → specs.cmp.Ordering) → specs.search.Computes F-FnMut.post compare order → specs.search.IsOrdered order self.now → specs.search.Finds order self.now result }` [contract]
- `pub fn binary_search_by_key<K, F>(self, key: &K, key_of: F) -> Result<usize, usize> where K: Ord + Drop, F: FnMut(&'a T) -> K + Unconditional + Drop, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } (part : T → K) → specs.search.Computes F-FnMut.post key_of part → specs.cmp.IsSorted (λ x y. K-Ord.cmp (part x) (part y)) self.now → specs.search.Finds (λ x. K-Ord.cmp (part x) key.now) self.now result }` [contract]
- `pub fn partition_point<P>(self, predicate: P) -> usize where P: FnMut(&T) -> bool + Unconditional + Drop, (test : T → Bool) → specs.search.Computes P-FnMut.post predicate test → specs.search.IsPartitioned test self.now → specs.search.SplitsAt test self.now result }` [contract]
- `pub fn is_sorted(self) -> bool where T: PartialOrd, (result ≡ true) ↔ specs.search.AllNeighbors (λ x y. specs.cmp.is_le (T-PartialOrd.partial_cmp x y)) self.now (length self.now) }` [contract]
- `pub fn contains(self, item: &T) -> bool where T: PartialEq,` [contract]
- `pub fn starts_with(self, needle: &[T]) -> bool where T: PartialEq,` [contract]
- `pub fn ends_with(self, needle: &[T]) -> bool where T: PartialEq,` [contract]

### core/src/slice/shrinking.rt
- `pub trait Sealed`
- `pub trait OneSidedRange<T>: sealed::Sealed`
- `impl sealed::Sealed for RangeTo<usize>`
- `impl sealed::Sealed for RangeToInclusive<usize>`
- `impl sealed::Sealed for RangeFrom<usize>`
- `impl OneSidedRange<usize> for RangeTo<usize>`
- `impl OneSidedRange<usize> for RangeToInclusive<usize>`
- `impl OneSidedRange<usize> for RangeFrom<usize>`
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn split_off<R: OneSidedRange<usize>>(&mut self, range: R) -> Option<&'a [T]> let middle = R-OneSidedRange.middle range in let front = take middle self.old.now in let back = drop middle self.old.now in specs.slice.GetsOr (middle ≤ length self.old.now) (λ part. (part.now ≡ cond (R-OneSidedRange.is_front range) front back) × (self.new.now ≡ cond (R-OneSidedRange.is_front range) back front)) (self.new ≡ self.old) result }` [contract]
- `pub fn split_off_first(&mut self) -> Option<&'a T> specs.slice.GetsOr (0 < length self.old.now) (λ first. self.old.now ≡ first.now ∷ self.new.now) (self.new ≡ self.old) result }` [contract]
- `pub fn split_off_last(&mut self) -> Option<&'a T> specs.slice.GetsOr (0 < length self.old.now) (λ last. self.old.now ≡ self.new.now ++ [ last.now ]) (self.new ≡ self.old) result }` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn split_off_mut<R: OneSidedRange<usize>>(&mut self, range: R) -> Option<&'a mut [T]> let middle = R-OneSidedRange.middle range in specs.slice.GetsOr (middle ≤ length self.old.old) (λ part. cond (R-OneSidedRange.is_front range) (specs.slice.LendsHalves self.old middle part self.new) (specs.slice.LendsHalves self.old middle self.new part)) (self.new ≡ self.old) result }` [contract]
- `pub fn split_off_first_mut(&mut self) -> Option<&'a mut T> specs.slice.GetsOr (0 < length self.old.old) (λ first. specs.slice.LendsFirst self.old first self.new) (self.new ≡ self.old) result }` [contract]
- `pub fn split_off_last_mut(&mut self) -> Option<&'a mut T> specs.slice.GetsOr (0 < length self.old.old) (λ last. specs.slice.LendsLast self.old last self.new) (self.new ≡ self.old) result }` [contract]

### core/src/slice/slots.rt
- `pub fn values<'a, T>(slots: &'a [Slot<T>]) -> &'a [T]` [contract]
- `pub fn values_mut<'a, T>(slots: &'a mut [Slot<T>]) -> &'a mut [T]` [contract]
- `pub fn move_within<T>(slots: &mut [Slot<T>], from: usize, to: usize, count: usize) (i : ℕ) → specs.slot.IsOutside i to count → from ≤ i → i < from + count → specs.slot.get_elem? slots.new i ≡ Some None } (i : ℕ) → specs.slot.IsOutside i to count → specs.slot.IsOutside i from count → specs.slot.get_elem? slots.new i ≡ specs.slot.get_elem? slots.old i }` [contract]
- `pub fn move_from<T>(target: &mut [Slot<T>], source: &mut [Slot<T>])` [contract]
- `pub fn copy_from<T: Copy>(target: &mut [Slot<T>], source: &[T])` [contract]
- `pub fn with_slots<T, R, F: FnOnce(&mut [Slot<T>]) -> R>(items: &mut [T], work: F) -> R (slots : specs.MutValue (List (Option T))) → slots.old ≡ specs.slot.filled items.old → F-FnOnce.pre work slots } (slots : specs.MutValue (List (Option T))) (answer : R) → slots.old ≡ specs.slot.filled items.old → F-FnOnce.post work slots answer → specs.slot.AreFull slots.new } F-FnOnce.post work (record` [contract]
- `pub fn clone_from<T: Clone>(slots: &mut [Slot<T>], items: &[T]) (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones T-Clone.is_clone items.now made }` [contract]
- `pub(crate) fn put_clones<T: Clone>(slots: &mut [Slot<T>], items: &[T]) (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones T-Clone.is_clone items.now made }` [contract]
- `pub fn clones_in_bulk<T: Clone>() -> bool total_if`
- `pub fn clone_in_bulk<T: Clone>(slots: &mut [Slot<T>], items: &[T]) -> bool result ≡ true → (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones T-Clone.is_clone items.now made } total_if` [contract]
- `pub(super) const LEAST_IN_BULK: usize = 16`
- `pub(crate) fn fill_with_copies<T: Copy>(slots: &mut [Slot<T>], value: T)` [contract]
- `pub fn fill_in_bulk<T: Clone>(slots: &mut [Slot<T>], value: &T) -> bool result ≡ true → (made : List T) × (slots.new ≡ specs.slot.filled made) × specs.clone.AreClones T-Clone.is_clone (specs.slice.replicate (length made) value.now) made }` [contract]
- `pub fn fill<T: Clone>(slots: &mut [Slot<T>], value: &T) (made : List T) × (slots.new ≡ specs.slot.filled made) × (length made ≡ length slots.old) × specs.clone.AreClones (specs.clone.or_itself T-Clone.is_clone) (specs.slice.replicate (length slots.old) value.now) made }` [contract]
- `pub(super) fn fill_over<T: Clone>(items: &mut [T], value: &T) specs.clone.AreClones (specs.clone.or_itself T-Clone.is_clone) (specs.slice.replicate (length items.old) value.now) items.new }` [contract]
- `pub(super) fn clone_over<T: Clone>(items: &mut [T], source: &[T])` [contract]

### core/src/slice/sort/heap.rt
- `pub(super) fn heap_sort<T, O: Order<T>>(items: &mut [T], order: &mut O) specs.sorting.Under O-Order.goes_by order λ cmp. specs.sorting.Arranges specs.sorting.always_less cmp items.old items.new }` [contract]
- `pub fn sort_heap<T, O: Order<T> + Drop>(items: &mut [T], mut order: O) (cmp : T → T → specs.cmp.Ordering) → specs.cmp.IsTotalOrder cmp × O-Order.goes_by order cmp → specs.sorting.IsHeapFrom cmp items.old 0 → specs.sort.Permutes items × specs.cmp.IsSorted cmp items.new }` [contract]
- `pub fn sift_down<T, O: Order<T>>(items: &mut [T], place: usize, order: &mut O)` [contract]
- `pub fn greater_child<T, O: Order<T>>(slots: &[Slot<T>], left: usize, order: &mut O) -> usize` [contract]

### core/src/slice/sort/insertion.rt
- `pub(super) const MAX_INSERTION_LEN: usize = 20`
- `pub(super) fn insertion_sort<T, O: Order<T>>(items: &mut [T], order: &mut O)` [contract]
- `pub(super) fn leading_run<T, O: Order<T>>(items: &mut [T], order: &mut O) -> usize specs.sorting.Under O-Order.goes_by order λ cmp. specs.sorting.Reorders cmp items.old items.new × specs.sorting.Rises cmp (take result items.new) }` [contract]

### core/src/slice/sort/merge.rt
- `pub(super) fn merge<T, O: Order<T>>(items: &mut [T], middle: usize, spare: &mut [Slot<T>], order: &mut O)` [contract]
- `pub(super) fn either<'a, T>(is_first: bool, first: &'a mut T, second: &'a mut T) -> &'a mut T` [contract]
- `pub(super) fn move_run<T>(source: &mut [Slot<T>], from: usize, target: &mut [Slot<T>], to: usize, count: usize)` [contract]

### core/src/slice/sort/network.rt
- `pub(super) const MAX_NETWORK_LEN: usize = 16`
- `pub(super) const MAX_NETWORK_SIZE: usize = 8`
- `pub(super) fn sort_by_network<T, O: Order<T>>(items: &mut [T], order: &mut O) specs.sorting.Under O-Order.goes_by order λ cmp. specs.sorting.Arranges specs.sorting.always_less cmp items.old items.new }` [contract]

### core/src/slice/sort/order.rt
- `pub trait Order<level l, T> logic l`
- `pub struct ByOrd`
- `impl<level l, T: Ord> Order<l, T> for ByOrd`
- `pub struct ByLooseOrd`
- `impl<level l, T: LooseOrd> Order<l, T> for ByLooseOrd`
- `pub struct By<'a, T, F>(pub F, pub Items<'a, T>)`
- `impl<'a, T, F: Drop> Drop for By<'a, T, F>`
- `impl<'a, T, F: FnMut(&T, &T) -> Ordering> Order<T> for By<'a, T, F>`
- `pub struct ByKey<'a, T, F, K>(pub F, pub Items<'a, T>, pub PhantomData<K>)`
- `impl<'a, T, F: Drop, K> Drop for ByKey<'a, T, F, K>`
- `impl<'a, T, K: Ord + Drop, F: FnMut(&T) -> K> Order<T> for ByKey<'a, T, F, K>`

### core/src/slice/sort/pivot.rt
- `pub(super) fn choose_pivot<T, O: Order<T>>(items: &[T], start: usize, end: usize, order: &mut O) -> usize` [contract]
- `pub(super) fn is_less_apart<T, O: Order<T>>(order: &mut O, left: &T, right: &T) -> bool` [contract]
- `pub(super) fn spend(credit: usize) -> usize` [contract]

### core/src/slice/sort/stable.rt
- `pub fn spare_len<T>(len: usize) -> usize` [contract]
- `pub fn sort_stably<T, O: Order<T> + Drop>(items: &mut [T], spare: &mut [Slot<T>], mut order: O) (cmp : T → T → specs.cmp.Ordering) → specs.cmp.IsTotalOrder cmp × O-Order.goes_by order cmp → specs.sort.Sorts cmp items }` [contract]

### core/src/slice/sort/unstable.rt
- `pub(crate) fn unstable_sort<T, O: Order<T> + Drop>(items: &mut [T], mut order: O) (cmp : T → T → specs.cmp.Ordering) → specs.cmp.IsTotalOrder cmp × O-Order.goes_by order cmp → specs.cmp.IsSorted cmp items.new }` [contract]
- `pub(crate) fn select_nth<'a, T, O: Order<T> + Drop>(items: &'a mut [T], index: usize, mut order: O) -> Parts<'a, T> (cmp : T → T → specs.cmp.Ordering) → specs.cmp.IsTotalOrder cmp × O-Order.goes_by order cmp → specs.sort.Selects cmp result } panics_only_if` [contract]

### core/src/slice/sort.rt
- `pub use heap::`
- `pub use order::`
- `pub use stable::`
- `pub(crate) use unstable::`
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn sort_unstable(self) where T: Ord,` [contract]
- `pub fn sort_unstable_by<F>(self, compare: F) where F: FnMut(&T, &T) -> Ordering + Drop, (state : F) (x y : T) (_ : specs.calls.Reaches F-FnMut.post compare state) (_ : specs.sort.IsAmong self.old x) (_ : specs.sort.IsAmong self.old y) → F-FnMut.pre state (record` [contract]
- `pub fn sort_unstable_by_key<K, F>(self, key_of: F) where K: Ord + Drop, F: FnMut(&T) -> K + Drop, (state : F) (x : T) (_ : specs.calls.Reaches F-FnMut.post key_of state) (_ : specs.sort.IsAmong self.old x) → F-FnMut.pre state (record` [contract]
- `pub fn select_nth_unstable(self, index: usize) -> Parts<'a, T> where T: Ord, panics_only_if` [contract]
- `pub fn select_nth_unstable_by<F>(self, index: usize, compare: F) -> Parts<'a, T> where F: FnMut(&T, &T) -> Ordering + Drop, (state : F) (x y : T) (_ : specs.calls.Reaches F-FnMut.post compare state) (_ : specs.sort.IsAmong self.old x) (_ : specs.sort.IsAmong self.old y) → F-FnMut.pre state (record` [contract]
- `pub fn select_nth_unstable_by_key<K, F>(self, index: usize, key_of: F) -> Parts<'a, T> where K: Ord + Drop, F: FnMut(&T) -> K + Drop, (state : F) (x : T) (_ : specs.calls.Reaches F-FnMut.post key_of state) (_ : specs.sort.IsAmong self.old x) → F-FnMut.pre state (record` [contract]

### core/src/slice/sortedness.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn is_sorted_by<F>(self, mut is_in_order: F) -> bool where F: FnMut(&'a T, &'a T) -> bool + Unconditional + Drop,`
- `pub fn is_sorted_by_key<F, K>(self, mut key_of: F) -> bool where F: FnMut(&'a T) -> K + Unconditional + Drop, K: PartialOrd + Drop,`

### core/src/slice/split.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn split<P: FnMut(&T) -> bool>(self, is_separator: P) -> Split<'a, T, P>` [contract]
- `pub fn rsplit<P: FnMut(&T) -> bool + Unconditional>(self, is_separator: P) -> RSplit<'a, T, P>` [contract]
- `pub fn splitn<P: FnMut(&T) -> bool>(self, count: usize, is_separator: P) -> SplitN<'a, T, P> result ≡ record` [contract]
- `pub fn rsplitn<P: FnMut(&T) -> bool>(self, count: usize, is_separator: P) -> RSplitN<'a, T, P> result ≡ record` [contract]
- `pub fn split_inclusive<P: FnMut(&T) -> bool>(self, is_last: P) -> SplitInclusive<'a, T, P>` [contract]
- `pub fn chunk_by<P: FnMut(&T, &T) -> bool>(self, are_together: P) -> ChunkBy<'a, T, P>` [contract]
- `pub struct Split<'a, T, P>`
- `impl<'a, T, P> Model for Split<'a, T, P>`
- `impl<'a, T, P: Clone> Clone for Split<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for Split<'a, T, P>`
- `pub type RSplit<'a, T, P> = Rev<Split<'a, T, P>>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for Split<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for Split<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> DoubleEndedIterator for Split<'a, T, P>`
- `pub struct SplitN<'a, T, P>`
- `impl<'a, T, P> Model for SplitN<'a, T, P>`
- `impl<'a, T, P: Clone> Clone for SplitN<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for SplitN<'a, T, P>`
- `pub type RSplitN<'a, T, P> = SplitN<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for SplitN<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for SplitN<'a, T, P>`
- `pub struct SplitInclusive<'a, T, P>`
- `impl<'a, T, P> Model for SplitInclusive<'a, T, P>`
- `impl<'a, T, P: Clone> Clone for SplitInclusive<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for SplitInclusive<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for SplitInclusive<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for SplitInclusive<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> DoubleEndedIterator for SplitInclusive<'a, T, P>`
- `pub struct ChunkBy<'a, T, P>`
- `impl<'a, T, P> Model for ChunkBy<'a, T, P>`
- `impl<'a, T, P: Clone> Clone for ChunkBy<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for ChunkBy<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> Iterator for ChunkBy<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> FusedIterator for ChunkBy<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> DoubleEndedIterator for ChunkBy<'a, T, P>`

### core/src/slice/split_mut.rt
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn split_mut<P: FnMut(&T) -> bool>(self, is_separator: P) -> SplitMut<'a, T, P>` [contract]
- `pub fn rsplit_mut<P: FnMut(&T) -> bool + Unconditional>(self, is_separator: P) -> RSplitMut<'a, T, P>` [contract]
- `pub fn splitn_mut<P: FnMut(&T) -> bool>(self, count: usize, is_separator: P) -> SplitNMut<'a, T, P> result ≡ record` [contract]
- `pub fn rsplitn_mut<P: FnMut(&T) -> bool>(self, count: usize, is_separator: P) -> RSplitNMut<'a, T, P> result ≡ record` [contract]
- `pub fn split_inclusive_mut<P: FnMut(&T) -> bool>(self, is_last: P) -> SplitInclusiveMut<'a, T, P>` [contract]
- `pub fn chunk_by_mut<P: FnMut(&T, &T) -> bool>(self, are_together: P) -> ChunkByMut<'a, T, P>` [contract]
- `pub struct SplitMut<'a, T, P>`
- `impl<'a, T, P> Model for SplitMut<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for SplitMut<'a, T, P>`
- `pub type RSplitMut<'a, T, P> = Rev<SplitMut<'a, T, P>>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for SplitMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for SplitMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> DoubleEndedIterator for SplitMut<'a, T, P>`
- `pub struct SplitNMut<'a, T, P>`
- `impl<'a, T, P> Model for SplitNMut<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for SplitNMut<'a, T, P>`
- `pub type RSplitNMut<'a, T, P> = SplitNMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for SplitNMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for SplitNMut<'a, T, P>`
- `pub struct SplitInclusiveMut<'a, T, P>`
- `impl<'a, T, P> Model for SplitInclusiveMut<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for SplitInclusiveMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> Iterator for SplitInclusiveMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> FusedIterator for SplitInclusiveMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T) -> bool + Unconditional> DoubleEndedIterator for SplitInclusiveMut<'a, T, P>`
- `pub struct ChunkByMut<'a, T, P>`
- `impl<'a, T, P> Model for ChunkByMut<'a, T, P>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] P: Drop<m>> Drop<m> for ChunkByMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> Iterator for ChunkByMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> FusedIterator for ChunkByMut<'a, T, P>`
- `impl<'a, T, P: FnMut(&T, &T) -> bool + Unconditional> DoubleEndedIterator for ChunkByMut<'a, T, P>`

### core/src/slice/traits.rt
- `impl<T: PartialEq> PartialEq for &mut [T]`
- `impl<T: Eq> Eq for &mut [T]`
- `impl<T: PartialOrd> PartialOrd for &mut [T]`
- `impl<T: Ord> Ord for &mut [T]`
- `impl<T: Hash> Hash for &mut [T]`

### core/src/slice/views.rt
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn as_ref(self) -> &'a [T]` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn as_mut(self) -> &'a mut [T]` [contract]
- `pub const fn empty<'a, T>() -> &'a [T]` [contract]
- `pub const fn empty_mut<'a, T>() -> &'a mut [T]` [contract]
- `pub const fn from_ref<T>(item: &T) -> &[T]` [contract]
- `pub fn are_bytes(items: &[u8])` [contract]
- `pub const fn from_mut<T>(item: &mut T) -> &mut [T]` [contract]
- `pub(crate) const fn array_of_one<T>(item: &mut T) -> &mut [T`
- `pub(crate) fn as_cells<T>(values: &mut [T]) -> &[Cell<T>]` [contract]
- `pub(crate) const fn to_mut_array<T, const N: usize>(items: &mut [T]) -> &mut [T`

### core/src/slice/words.rt
- `pub(crate) const LANES: usize = 16`
- `pub fn find_byte(byte: u8, bytes: &[u8]) -> Option<usize>` [contract]
- `pub fn rfind_byte(byte: u8, bytes: &[u8]) -> Option<usize>` [contract]
- `pub(crate) fn first_place(byte: u8, bytes: &[u8], start: usize) -> Option<usize>` [contract]
- `pub(crate) fn last_place(byte: u8, bytes: &[u8], end: usize) -> Option<usize>` [contract]
- `pub(crate) fn read_lanes<const N: usize>(bytes: &[u8], end: usize) -> Simd<u8, N> where LaneCount<N>: SupportedLaneCount,` [contract]
- `pub(crate) fn match_bits(byte: u8, bytes: &[u8], end: usize) -> u16` [contract]
- `pub(crate) fn read_word(bytes: &[u8], end: usize) -> u64` [contract]

### core/src/slice.rt
- `pub(crate) mod ascii`
- `pub(crate) mod comparing`
- `pub(crate) mod index`
- `pub(crate) mod loading`
- `pub mod patterns`
- `pub mod sort`
- `pub(crate) mod slots`
- `pub mod words`
- `pub use crate::ascii::EscapeAscii`
- `pub use arrays::`
- `pub use back_chunks::`
- `pub use copying::`
- `pub use disjoint::`
- `pub use iter::`
- `pub use parts::`
- `pub use places::ArrayWindows`
- `pub use shrinking::OneSidedRange`
- `pub use split::`
- `pub use split_mut::`
- `pub use views::`
- `pub(crate) use copying::read_array`
- `pub(crate) use views::`
- `pub use index::`
- `pub struct RefSlice<'a, T>`
- `impl<T> Copy for RefSlice<'_, T>`
- `unsafe impl<T: Sync> Send for RefSlice<'_, T>`
- `unsafe impl<T: Sync> Sync for RefSlice<'_, T>`
- `impl<'a, T> RefSlice<'a, T>`
- `pub const fn as_ptr(self) -> *const T spec rows`
- `pub const fn index(slice: Self, index: usize) -> &'a T` [contract]
- `pub fn get<I: SliceIndex<Self>>(self, index: I) -> Option<I::Output>` [contract]
- `pub const fn split_at(self, middle: usize) -> (&'a [T], &'a [T])` [contract]
- `pub struct MutSlice<'a, T>`
- `unsafe impl<T: Send> Send for MutSlice<'_, T>`
- `unsafe impl<T: Sync> Sync for MutSlice<'_, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for MutSlice<'a, T>`
- `impl<'a, T> MutSlice<'a, T>`
- `pub const fn as_mut_ptr(self) -> *mut T spec rows`
- `pub fn get_mut<I: SliceIndex<Self>>(self, index: I) -> Option<I::Output> specs.slice.GetsOr (I-SliceIndex.fits index self) (I-SliceIndex.picks index self) (I-SliceIndex.is_kept self) result }` [contract]
- `pub const fn split_at_mut(self, middle: usize) -> (&'a mut [T], &'a mut [T])` [contract]
- `impl<'a, T> Default for &'a [T]`
- `impl<'a, T> Default for &'a mut [T]`
- `pub const unsafe fn from_raw_parts<'a, T>(start: *const T, len: usize) -> &'a [T] ghost models:`
- `pub const unsafe fn from_raw_parts_mut<'a, #[may_dangle] T>( start: *mut T, len: usize, ) -> &'a mut [T] ghost name:`
- `pub const fn check_bound(index: usize, len: usize) panics_only_if` [contract]
- `pub const fn checked_index<'a, T>(slice: &'a [T], index: usize) -> &'a T panics_only_if` [contract]
- `pub const fn checked_index_mut<'a, T>(slice: &'a mut [T], index: usize) -> &'a mut T panics_only_if` [contract]
- `impl<'a, T> RefSlice<'a, T>`
- `pub fn index<I: SliceIndex<Self>>(slice: Self, index: I) -> I::Output panics_only_if` [contract]
- `pub const fn split_at(self, middle: usize) -> (&'a [T], &'a [T]) panics_only_if` [contract]
- `impl<'a, #[may_dangle] T> RefSlice<'a, T>`
- `pub const fn len(self) -> usize spec rows` [contract]
- `impl<'a, T> MutSlice<'a, T>`
- `pub fn index_mut<I: SliceIndex<Self>>(slice: Self, index: I) -> I::Output panics_only_if` [contract]
- `pub const fn split_at_mut(self, middle: usize) -> (&'a mut [T], &'a mut [T]) panics_only_if` [contract]
- `impl<'a, #[may_dangle] T> MutSlice<'a, T>`
- `pub const fn index_mut(slice: Self, index: usize) -> &'a mut T` [contract]

### core/src/slot.rt
- `pub use crate::slice::slots::`
- `pub struct Slot<T>(MaybeUninit<T>)`
- `unsafe impl<T> Owns for Slot<T>`
- `unsafe impl<T: Send> Send for Slot<T>`
- `unsafe impl<T: Sync> Sync for Slot<T>`
- `unsafe impl<#[may_dangle] T> Drop for Slot<T>`
- `impl<T> Slot<T>`
- `pub const fn put(&mut self, value: T)` [contract]
- `pub fn get(&self) -> &T` [contract]
- `pub const fn get_mut(&mut self) -> &mut T` [contract]
- `impl<#[may_dangle] T> Slot<T>`
- `pub fn clear(&mut self) where T: Drop, total_if` [contract]
- `pub const fn take(&mut self) -> T` [contract]
- `pub(crate) fn take_whole(&mut self) -> T` [contract]
- `pub fn empty_array<T, const N: usize>() -> [Slot<T>`
- `pub fn from_array<T, const N: usize>(values: [T`
- `pub fn take_array<T, const N: usize>(slots: &mut [Slot<T>`
- `pub(crate) fn fill_array<T, const N: usize>(slots: &mut [Slot<T>`

### core/src/str/chars.rt
- `impl<'a> RefStr<'a>`
- `pub fn bytes(self) -> Bytes<'a>` [contract]
- `pub fn chars(self) -> Chars<'a> (c : ℕ) (rest : List ℕ) → specs.utf8.IsFirst self.now c rest → specs.str.IsBoundary self.now (length (specs.utf8.encode c)) } (c : ℕ) (rest : List ℕ) → specs.utf8.IsLast self.now c rest → specs.str.IsBoundary self.now (length self.now - length (specs.utf8.encode c)) }` [contract]
- `pub fn char_indices(self) -> CharIndices<'a>` [contract]
- `pub struct Bytes<'a>`
- `impl<'a> Model for Bytes<'a>`
- `impl Iterator for Bytes<'_>`
- `impl FusedIterator for Bytes<'_>`
- `impl DoubleEndedIterator for Bytes<'_>`
- `impl ExactSizeIterator for Bytes<'_>`
- `pub struct Chars<'a>`
- `impl<'a> Model for Chars<'a>`
- `impl<'a> Chars<'a>`
- `pub fn as_str(&self) -> &'a str` [contract]
- `impl Chars<'_>`
- `pub fn count(self) -> usize (characters : List ℕ) → specs.utf8.AreScalars characters → self ≡ specs.utf8.encode_all characters → result ≡ length characters }` [contract]
- `impl Iterator for Chars<'_>`
- `impl FusedIterator for Chars<'_>`
- `impl DoubleEndedIterator for Chars<'_>`
- `pub struct CharIndices<'a>`
- `impl<'a> Model for CharIndices<'a>`
- `impl<'a> CharIndices<'a>`
- `pub fn as_str(&self) -> &'a str` [contract]
- `pub fn nth<level l>(&mut self, index: usize) -> Option<(usize, char)> logic l specs.iter.SkipsThenYields (specs.iter.Lifted` [contract]
- `pub fn offset(&self) -> usize` [contract]
- `impl Iterator for CharIndices<'_>`
- `impl FusedIterator for CharIndices<'_>`
- `impl DoubleEndedIterator for CharIndices<'_>`

### core/src/str/edges.rt
- `impl<'a> RefStr<'a>`
- `pub const fn as_ptr(self) -> *const u8`
- `pub fn floor_char_boundary(self, position: usize) -> usize` [contract]
- `pub fn ceil_char_boundary(self, position: usize) -> usize` [contract]
- `pub unsafe fn get_unchecked<I: SliceIndex<&'a str>>(self, range: I) -> I::Output` [contract]
- `pub fn trim_ascii(self) -> &'a str` [contract]
- `pub fn trim_ascii_start(self) -> &'a str` [contract]
- `pub fn trim_ascii_end(self) -> &'a str` [contract]

### core/src/str/encodings.rt
- `pub type EscapeDebug<'a> = Escapes<'a>`
- `pub type EscapeDefault<'a> = Escapes<'a>`
- `pub type EscapeUnicode<'a> = Escapes<'a>`
- `impl<'a> RefStr<'a>`
- `pub fn encode_utf16(self) -> EncodeUtf16<'a>` [contract]
- `pub fn escape_debug(self) -> Escapes<'a> (first : Option ℕ) × specs.utf8.Takes specs.utf8.IsFirst self.now first result.text.source × elim first [ Some c ↦ specs.escape.IsDebug c result.text.current | None ↦ result.text.current ≡ [] ] }` [contract]
- `pub fn escape_default(self) -> Escapes<'a>` [contract]
- `pub fn escape_unicode(self) -> Escapes<'a>` [contract]
- `pub struct EncodeUtf16<'a>`
- `impl<'a> Model for EncodeUtf16<'a>`
- `impl Iterator for EncodeUtf16<'_>`
- `impl FusedIterator for EncodeUtf16<'_>`
- `pub struct Escapes<'a>`
- `impl<'a> Model for Escapes<'a>`
- `impl Model for Style`
- `impl Iterator for Escapes<'_>`
- `impl FusedIterator for Escapes<'_>`
- `impl<'a> RefSlice<'a, u8>`
- `pub fn utf8_chunks(self) -> Utf8Chunks<'a>` [contract]
- `pub struct Utf8Chunk<'a>`
- `impl<'a> Model for Utf8Chunk<'a>`
- `impl<'a> Utf8Chunk<'a>`
- `pub fn valid(&self) -> &'a str` [contract]
- `pub fn invalid(&self) -> &'a [u8]` [contract]
- `pub struct Utf8Chunks<'a>`
- `impl<'a> Model for Utf8Chunks<'a>`
- `impl<'a> Iterator for Utf8Chunks<'a>`
- `impl<'a> FusedIterator for Utf8Chunks<'a>`

### core/src/str/ends.rt
- `impl<'a> RefStr<'a>`
- `pub(super) fn first_char(self) -> Option<char>` [contract]
- `pub(super) fn last_char(self) -> Option<char> specs.utf8.Takes specs.utf8.IsLast self.now result (take (length self.now - specs.utf8.width result) self.now) }` [contract]
- `pub(super) fn split_first_char(self) -> (Option<char>, &'a str)` [contract]
- `pub(super) fn first_and_rest(self) -> (char, &'a str)` [contract]
- `pub(super) fn first_len_and_rest(self) -> (char, usize, &'a str)` [contract]
- `pub(super) fn split_last_char(self) -> (Option<char>, &'a str)` [contract]
- `pub(super) fn last_and_rest(self) -> (char, &'a str)` [contract]

### core/src/str/index.rt
- `impl<'a> RefStr<'a>`
- `pub fn get<I: SliceIndex<&'a str>>(self, range: I) -> Option<I::Output>` [contract]
- `impl<'a> SliceIndex<&'a str> for Range<usize>`
- `impl<'a> SliceIndex<&'a str> for RangeFrom<usize>`
- `impl<'a> SliceIndex<&'a str> for RangeTo<usize>`
- `impl<'a> SliceIndex<&'a str> for RangeInclusive<usize>`
- `impl<'a> SliceIndex<&'a str> for RangeToInclusive<usize>`
- `impl<'a> SliceIndex<&'a str> for RangeFull`

### core/src/str/last_byte.rt
- `pub(super) fn find(text: &[u8], needle: &[u8], start: usize) -> Option<usize>` [contract]
- `pub(super) fn find_back(text: &[u8], needle: &[u8], start: usize) -> Option<usize>` [contract]

### core/src/str/lines.rt
- `impl<'a> RefStr<'a>`
- `pub(super) fn split_first_line(self) -> (&'a str, &'a str)` [contract]
- `pub(super) fn split_last_line(self) -> (&'a str, &'a str)` [contract]

### core/src/str/parse/radix/wide.rt
- `impl u128`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<u128, ParseIntError> panics_only_if` [contract]
- `impl i128`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<i128, ParseIntError> panics_only_if` [contract]
- `impl FromStr for u128`
- `impl FromStr for i128`
- `impl Run`

### core/src/str/parse/radix.rt
- `impl u8`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<u8, ParseIntError> panics_only_if` [contract]
- `impl u16`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<u16, ParseIntError> panics_only_if` [contract]
- `impl u32`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<u32, ParseIntError> panics_only_if` [contract]
- `impl u64`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<u64, ParseIntError> panics_only_if` [contract]
- `impl i8`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<i8, ParseIntError> panics_only_if` [contract]
- `impl i16`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<i16, ParseIntError> panics_only_if` [contract]
- `impl i32`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<i32, ParseIntError> panics_only_if` [contract]
- `impl i64`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<i64, ParseIntError> panics_only_if` [contract]
- `impl usize`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<usize, ParseIntError> panics_only_if` [contract]
- `impl isize`
- `pub fn from_str_radix(text: &str, radix: u32) -> Result<isize, ParseIntError> panics_only_if` [contract]

### core/src/str/parse.rt
- `pub trait FromStr`
- `impl RefStr<'_>`
- `pub fn parse<T: FromStr>(self) -> Result<T, T::Err>` [contract]
- `pub struct ParseIntError`
- `pub enum IntErrorKind`
- `impl ParseIntError`
- `pub(crate) fn of(kind: IntErrorKind) -> ParseIntError`
- `pub fn kind(&self) -> &IntErrorKind`
- `impl FromStr for u8`
- `impl FromStr for u16`
- `impl FromStr for u32`
- `impl FromStr for u64`
- `impl FromStr for i8`
- `impl FromStr for i16`
- `impl FromStr for i32`
- `impl FromStr for i64`
- `impl FromStr for usize`
- `impl FromStr for isize`

### core/src/str/parse_bool.rt
- `pub struct ParseBoolError(())`
- `impl FromStr for bool`

### core/src/str/parse_float/estimate.rt
- `pub(super) enum Estimate`
- `impl Model for Estimate`
- `pub(super) fn estimate(digits: u64, more: u64, power: u64, format: Format) -> Estimate (num den : ℕ) → 0 < den → specs.rounding.IsBetween num den digits (digits + more) (power - 342) (342 - power) → specs.rounding.Estimates format num den result }` [contract]

### core/src/str/parse_float/exact.rt
- `pub(super) fn exactly(digits: u64, power: u64, format: Format) -> Option<u64> (bits : ℕ) → result ≡ Some bits → (digits ≤ 2 ^ 53) × specs.rounding.IsNearest format (digits * 10 ^ (power - 342)) (10 ^ (342 - power)) bits }` [contract]

### core/src/str/parse_float/format.rt
- `pub(super) enum Format`
- `impl Model for Format`
- `impl Format`
- `pub(super) fn digits(self) -> u64` [contract]
- `pub(super) fn lowest(self) -> u64` [contract]
- `pub(super) fn infinity(self) -> u64` [contract]
- `pub(super) fn nan(self) -> u64` [contract]
- `pub(super) fn sign(self) -> u64` [contract]
- `pub(super) fn join(self, significand: u64, exponent: u64) -> u64` [contract]

### core/src/str/parse_float/natural.rt
- `pub(crate) struct Natural`
- `impl Model for Natural`
- `impl Natural`
- `pub(crate) fn of_word(word: u64, zeros: u64, twos: u64) -> Natural` [contract]
- `pub(super) fn of_digits(front: &[u8], back: &[u8], zeros: u64, twos: u64) -> Natural (twos ≤ 4000) × (specs.decimal.value_after 0 (front.now ++ back.now) * 10 ^ zeros * 2 ^ twos < specs.limbs.limb_weight 74) }` [contract]
- `pub(crate) fn multiply_add(&mut self, factor: u64, units: u64)` [contract]
- `pub(crate) fn divide(&mut self, divisor: u64) -> u64` [contract]
- `pub(crate) fn drop_digits(&mut self, mut count: u64) -> bool` [contract]
- `pub(crate) fn drop_limbs(&mut self, count: usize) -> bool` [contract]
- `pub(crate) fn is_zero(&self) -> bool` [contract]
- `pub(crate) fn compare(&self, other: &Natural) -> Ordering` [contract]

### core/src/str/parse_float/numeral.rt
- `pub(super) struct Numeral<'a>`
- `impl<'a> Numeral<'a>`
- `pub(super) fn read(text: &'a [u8]) -> Option<Numeral<'a>> (it : _) → result ≡ Some it → (n : specs.float_text.Number) × (specs.float_text.number text.now ≡ Some n) × (n.digits ≡ specs.decimal.value_after 0 (it.whole.now ++ it.fraction.now)) × specs.rounding.AreCapped n.up n.down it.up it.down }` [contract]
- `pub(super) fn nearest(self, format: Format) -> u64 (up down : ℕ) → specs.rounding.AreCapped up down self.up self.down → specs.rounding.IsNearest format (specs.decimal.value_after 0 (self.whole.now ++ self.fraction.now) * 10 ^ up) (10 ^ down) result }` [contract]
- `pub(super) fn split_sign(text: &[u8]) -> (bool, &[u8])` [contract]

### core/src/str/parse_float/powers.rt
- `pub(crate) fn power_of_ten(power: u64) -> u128` [contract]

### core/src/str/parse_float/tie.rt
- `pub(super) fn break_tie( numeral: Numeral<'_>, significand: u64, exponent: u64, format: Format, ) -> u64 specs.rounding.IsJustAbove format (specs.decimal.value_after 0 (numeral.whole.now ++ numeral.fraction.now) * 10 ^ numeral.up) (10 ^ numeral.down) significand exponent } specs.rounding.IsNearest format (specs.decimal.value_after 0 (numeral.whole.now ++ numeral.fraction.now) * 10 ^ numeral.up) (10 ^ numeral.down) result }` [contract]
- `impl Halfway`

### core/src/str/parse_float.rt
- `pub(super) mod natural`
- `pub(super) mod powers`
- `pub struct ParseFloatError`
- `pub enum FloatErrorKind`
- `impl ParseFloatError`
- `pub fn kind(&self) -> &FloatErrorKind`
- `impl FromStr for f32`
- `impl FromStr for f64`

### core/src/str/parts/reverse.rt
- `impl<'a> RefStr<'a>`
- `pub fn rmatch_indices<P: Pattern>(self, pattern: P) -> RMatchIndices<'a, P>` [contract]
- `pub fn rmatches<P: Pattern>(self, pattern: P) -> RMatches<'a, P>` [contract]
- `pub fn rsplit_terminator<P: Pattern>(self, pattern: P) -> RSplitTerminator<'a, P>` [contract]
- `pub struct RMatchIndices<'a, P>`
- `impl<'a, P> Model for RMatchIndices<'a, P>`
- `impl<'a, P: Pattern> Iterator for RMatchIndices<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for RMatchIndices<'a, P>`
- `pub struct RMatches<'a, P>`
- `impl<'a, P> Model for RMatches<'a, P>`
- `impl<'a, P: Pattern> Iterator for RMatches<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for RMatches<'a, P>`
- `pub struct RSplitTerminator<'a, P>`
- `impl<'a, P> Model for RSplitTerminator<'a, P>`
- `impl<'a, P: Pattern> Iterator for RSplitTerminator<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for RSplitTerminator<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for MatchIndices<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for RSplit<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for SplitTerminator<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for SplitInclusive<'a, P>`

### core/src/str/parts.rt
- `pub(super) mod reverse`
- `impl<'a> RefStr<'a>`
- `pub fn match_indices<P: Pattern>(self, pattern: P) -> MatchIndices<'a, P>` [contract]
- `pub fn rsplit<P: Pattern>(self, pattern: P) -> RSplit<'a, P>` [contract]
- `pub fn splitn<P: Pattern>(self, count: usize, pattern: P) -> SplitN<'a, P>` [contract]
- `pub fn rsplitn<P: Pattern>(self, count: usize, pattern: P) -> RSplitN<'a, P>` [contract]
- `pub fn split_terminator<P: Pattern>(self, pattern: P) -> SplitTerminator<'a, P>` [contract]
- `pub fn split_inclusive<P: Pattern>(self, pattern: P) -> SplitInclusive<'a, P>` [contract]
- `pub fn split_ascii_whitespace(self) -> SplitAsciiWhitespace<'a>` [contract]
- `pub fn split_at_checked(self, middle: usize) -> Option<(&'a str, &'a str)> elim result [ | Some parts ↦ specs.str.IsBoundary self.now middle × (parts.0.now ≡ take middle self.now) × (parts.1.now ≡ drop middle self.now) | None ↦ ¬ (specs.str.IsBoundary self.now middle) ] }` [contract]
- `pub struct MatchIndices<'a, P>`
- `impl<'a, P> Model for MatchIndices<'a, P>`
- `impl<'a, P: Clone> Clone for MatchIndices<'a, P>`
- `impl<'a, P: Pattern> Iterator for MatchIndices<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for MatchIndices<'a, P>`
- `pub struct RSplit<'a, P>`
- `impl<'a, P> Model for RSplit<'a, P>`
- `impl<'a, P: Pattern> Iterator for RSplit<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for RSplit<'a, P>`
- `pub struct SplitN<'a, P>`
- `impl<'a, P> Model for SplitN<'a, P>`
- `impl<'a, P: Pattern> Iterator for SplitN<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for SplitN<'a, P>`
- `pub struct RSplitN<'a, P>`
- `impl<'a, P> Model for RSplitN<'a, P>`
- `impl<'a, P: Pattern> Iterator for RSplitN<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for RSplitN<'a, P>`
- `pub struct SplitTerminator<'a, P>`
- `impl<'a, P> Model for SplitTerminator<'a, P>`
- `impl<'a, P: Pattern> Iterator for SplitTerminator<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for SplitTerminator<'a, P>`
- `pub struct SplitInclusive<'a, P>`
- `impl<'a, P> Model for SplitInclusive<'a, P>`
- `impl<'a, P: Pattern> Iterator for SplitInclusive<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for SplitInclusive<'a, P>`
- `pub struct SplitAsciiWhitespace<'a>`
- `impl<'a> Model for SplitAsciiWhitespace<'a>`
- `impl<'a> Iterator for SplitAsciiWhitespace<'a>`
- `impl<'a> FusedIterator for SplitAsciiWhitespace<'a>`
- `impl<'a> DoubleEndedIterator for SplitAsciiWhitespace<'a>`

### core/src/str/pattern.rt
- `pub trait Pattern: Drop`
- `pub struct OneChar`
- `pub struct AnyText`
- `impl Pattern for &str`
- `impl Pattern for &&str`
- `impl Pattern for char`
- `impl<const N: usize> Pattern for [char`
- macro `any_of!`
- `impl<$(const $length: usize)?> Pattern for $characters`
- `impl<F: FnMut(char) -> bool + Unconditional + Drop> Pattern for F`

### core/src/str/print_float/rounded.rt
- `pub const MOST_DIGITS: usize = 767`
- `pub struct Magnitude`
- `impl Model for Magnitude`
- `impl Magnitude`
- `pub fn of(value: f64) -> Magnitude` [contract]
- `pub fn first_place(self) -> usize` [contract]
- `pub fn needed_place(self, place: usize) -> usize` [contract]
- `pub fn rounded_word(self, place: usize) -> Option<u64>` [contract]
- `pub fn spell_rounded(self, place: usize, buffer: &mut [u8`

### core/src/str/print_float/scaled.rt
- `pub(super) fn scaled(quarters: u64, twos: u64, place: usize) -> (u64, bool)` [contract]

### core/src/str/print_float.rt
- `pub use rounded::`
- `pub const ONES: usize = 309`
- `pub fn f32_digits(value: f32) -> Option<(u64, usize)> result ≡ specs.float_digits.digits_of specs.float_digits.binary32 (specs.bits.of_f32 value) }` [contract]
- `pub fn f64_digits(value: f64) -> Option<(u64, usize)> result ≡ specs.float_digits.digits_of specs.float_digits.binary64 (specs.f64.to_bits value) }` [contract]

### core/src/str/scanning.rt
- `pub(super) fn skip_ascii(bytes: &[u8], start: usize) -> usize` [contract]
- `pub(super) fn is_ascii_word(bytes: &[u8], end: usize) -> bool` [contract]

### core/src/str/search.rt
- `pub(super) struct Match<'a>`
- `impl<'a> RefStr<'a>`
- `pub fn starts_with<P: Pattern>(self, mut pattern: P) -> bool` [contract]
- `pub fn ends_with<P: Pattern>(self, mut pattern: P) -> bool` [contract]
- `pub fn strip_prefix<P: Pattern>(self, mut pattern: P) -> Option<&'a str> elim result [ | Some rest ↦ (len : ℕ) × P-Pattern.prefix_gives pattern self.now (Some len) × (rest.now ≡ drop len self.now) | None ↦ P-Pattern.prefix_gives pattern self.now None ] }` [contract]
- `pub fn strip_suffix<P: Pattern>(self, mut pattern: P) -> Option<&'a str> elim result [ | Some rest ↦ (len : ℕ) × P-Pattern.suffix_gives pattern self.now (Some len) × (rest.now ≡ specs.pattern.drop_last len self.now) | None ↦ P-Pattern.suffix_gives pattern self.now None ] }` [contract]
- `pub fn contains<P: Pattern>(self, mut pattern: P) -> bool elim result [ | true ↦ (before : List ℕ) × (match : List ℕ) × (after : List ℕ) × specs.pattern.IsFirstMatch (P-Pattern.prefix_gives pattern) self.now 0 before match after | false ↦ specs.pattern.NoneStarts (P-Pattern.prefix_gives pattern) self.now 0 (length self.now + 1) ] }` [contract]
- `pub fn find<P: Pattern>(self, mut pattern: P) -> Option<usize> elim result [ | Some position ↦ (before : List ℕ) × (match : List ℕ) × (after : List ℕ) × specs.pattern.IsFirstMatch (P-Pattern.prefix_gives pattern) self.now 0 before match after × (position ≡ length before) | None ↦ specs.pattern.NoneStarts (P-Pattern.prefix_gives pattern) self.now 0 (length self.now + 1) ] } elim result [ | Some position ↦ specs.str.IsBoundary self.now position × (len : ℕ) × P-Pattern.prefix_gives pattern (drop position self.now) (Some len) × specs.str.IsBoundary self.now (position + len) | None ↦ ⊤ ] }` [contract]
- `pub fn rfind<P: Pattern>(self, mut pattern: P) -> Option<usize> elim result [ | Some position ↦ (before : List ℕ) × (match : List ℕ) × (after : List ℕ) × specs.pattern.IsLastMatch (P-Pattern.suffix_gives pattern) self.now before match after × (position ≡ length before) | None ↦ specs.pattern.NoneEnds (P-Pattern.suffix_gives pattern) self.now 0 ] } elim result [ | Some position ↦ specs.str.IsBoundary self.now position × (len : ℕ) × P-Pattern.suffix_gives pattern (take (position + len) self.now) (Some len) × specs.str.IsBoundary self.now (position + len) | None ↦ ⊤ ] }` [contract]
- `pub fn split_once<P: Pattern>(self, mut pattern: P) -> Option<(&'a str, &'a str)> elim result [ | Some parts ↦ (match : List ℕ) × specs.pattern.IsFirstMatch (P-Pattern.prefix_gives pattern) self.now 0 parts.0.now match parts.1.now | None ↦ specs.pattern.NoneStarts (P-Pattern.prefix_gives pattern) self.now 0 (length self.now + 1) ] }` [contract]
- `pub fn rsplit_once<P: Pattern>(self, mut pattern: P) -> Option<(&'a str, &'a str)> elim result [ | Some parts ↦ (match : List ℕ) × specs.pattern.IsLastMatch (P-Pattern.suffix_gives pattern) self.now parts.0.now match parts.1.now | None ↦ specs.pattern.NoneEnds (P-Pattern.suffix_gives pattern) self.now 0 ] }` [contract]
- `pub fn trim(self) -> &'a str` [contract]
- `pub fn trim_start(self) -> &'a str` [contract]
- `pub fn trim_end(self) -> &'a str` [contract]
- `pub fn trim_matches<P: Pattern<Match = OneChar>>(self, mut pattern: P) -> &'a str (middle : List ℕ) × specs.pattern.StripsAll (P-Pattern.prefix_gives pattern) drop self.now middle × specs.pattern.StripsAll (P-Pattern.suffix_gives pattern) specs.pattern.drop_last middle result.now }` [contract]
- `pub fn trim_start_matches<P: Pattern>(self, mut pattern: P) -> &'a str` [contract]
- `pub fn trim_end_matches<P: Pattern>(self, mut pattern: P) -> &'a str` [contract]
- `pub(super) fn first_match<P: Pattern>(self, pattern: &mut P, mut skipped: usize) -> Option<Match<'a>> elim result [ | Some it ↦ specs.pattern.IsFirstMatch (P-Pattern.prefix_gives pattern.old) self.now skipped it.before.now it.text.now it.after.now | None ↦ specs.pattern.NoneStarts (P-Pattern.prefix_gives pattern.old) self.now skipped (length self.now + 1) ] } specs.pattern.Implies (P-Pattern.prefix_gives pattern.new) (P-Pattern.prefix_gives pattern.old) × specs.pattern.Implies (P-Pattern.suffix_gives pattern.new) (P-Pattern.suffix_gives pattern.old) }` [contract]
- `pub(super) fn last_match<P: Pattern>(self, pattern: &mut P) -> Option<Match<'a>> elim result [ | Some it ↦ specs.pattern.IsLastMatch (P-Pattern.suffix_gives pattern.old) self.now it.before.now it.text.now it.after.now | None ↦ specs.pattern.NoneEnds (P-Pattern.suffix_gives pattern.old) self.now 0 ] } specs.pattern.Implies (P-Pattern.prefix_gives pattern.new) (P-Pattern.prefix_gives pattern.old) × specs.pattern.Implies (P-Pattern.suffix_gives pattern.new) (P-Pattern.suffix_gives pattern.old) }` [contract]

### core/src/str/split.rt
- macro `count_parts!`
- `pub(super) use count_parts`
- `impl<'a> RefStr<'a>`
- `pub fn matches<P: Pattern>(self, pattern: P) -> Matches<'a, P>` [contract]
- `pub fn split<P: Pattern>(self, pattern: P) -> Split<'a, P>` [contract]
- `pub fn split_whitespace(self) -> SplitWhitespace<'a>` [contract]
- `pub fn lines(self) -> Lines<'a>` [contract]
- `impl<'a> RefStr<'a>`
- `pub(super) fn last_match_skipping<P: Pattern>(self, pattern: &mut P, skips_last: bool) -> Option<Match<'a>> let before = specs.split.searching self.now pattern.old in let after = λ (rest : List ℕ). specs.split.searching rest pattern.new in let finds = specs.split.FindsLast P-Pattern.prefix_gives P-Pattern.suffix_gives (cond skips_last 1 0) in elim result [ | Some it ↦ finds before (specs.split.found it.after.now it.text.now) (after it.before.now) | None ↦ finds before None (after self.now) ] }` [contract]
- `pub struct Matches<'a, P>`
- `impl<'a, P> Model for Matches<'a, P>`
- `impl<'a, P: Pattern> Matches<'a, P>`
- `pub(super) fn take_first(&mut self) -> Option<Match<'a>> specs.split.Onward (specs.split.FindsFirst P-Pattern.prefix_gives P-Pattern.suffix_gives) self.old (elim result [ Some it ↦ specs.split.found it.before.now it.text.now | None ↦ None ]) self.new } (it : _) → result ≡ Some it → (it.after.now ≡ self.new.rest) × (specs.str.is_utf8 it.after.now ≡ true) }` [contract]
- `pub(super) fn take_last(&mut self) -> Option<Match<'a>> specs.split.Backward (specs.split.FindsLast P-Pattern.prefix_gives P-Pattern.suffix_gives) self.old (elim result [ Some it ↦ specs.split.found it.after.now it.text.now | None ↦ None ]) self.new }` [contract]
- `impl<'a, P: Pattern> Iterator for Matches<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for Matches<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for Matches<'a, P>`
- `pub struct Split<'a, P>`
- `impl<'a, P> Model for Split<'a, P>`
- `impl<'a, P: Pattern> Split<'a, P>`
- `pub(super) fn rest(&self) -> Option<&'a str>` [contract]
- `pub(super) fn take_rest(&mut self) -> Option<&'a str>` [contract]
- `impl<'a, P: Pattern> Iterator for Split<'a, P>`
- `impl<'a, P: Pattern> FusedIterator for Split<'a, P>`
- `impl<'a, P: Pattern<Match = OneChar>> DoubleEndedIterator for Split<'a, P>`
- `pub struct SplitWhitespace<'a>`
- `impl<'a> Model for SplitWhitespace<'a>`
- `impl<'a> Iterator for SplitWhitespace<'a>`
- `impl<'a> FusedIterator for SplitWhitespace<'a>`
- `impl<'a> DoubleEndedIterator for SplitWhitespace<'a>`
- `pub struct Lines<'a>`
- `impl<'a> Model for Lines<'a>`
- `impl<'a> Iterator for Lines<'a>`
- `impl<'a> FusedIterator for Lines<'a>`
- `impl<'a> DoubleEndedIterator for Lines<'a>`

### core/src/str/traits.rt
- `impl Default for &str`
- `impl PartialEq for &str`
- `impl Eq for &str`
- `impl PartialOrd for &str`
- `impl Ord for &str`

### core/src/str/utf8/automaton.rt
- `pub(super) fn skip_valid(bytes: &[u8]) -> usize` [contract]

### core/src/str/utf8.rt
- `pub struct Utf8Error`
- `impl Utf8Error`
- `pub fn valid_up_to(&self) -> usize` [contract]
- `pub fn error_len(&self) -> Option<usize>` [contract]
- `pub fn from_utf8(bytes: &[u8]) -> Result<&str, Utf8Error> elim result [ | Ok text ↦ specs.utf8.IsUtf8 bytes.now × (text.now ≡ bytes.now) | Err _ ↦ ¬ (specs.utf8.IsUtf8 bytes.now) ] } elim result [ | Ok _ ↦ ⊤ | Err error ↦ specs.utf8_error.IsError bytes.now error.valid_up_to error.error_len ] }` [contract]
- `pub fn decode(bytes: &[u8]) -> Result<char, usize> elim result [ | Ok c ↦ specs.utf8.IsFirst bytes.now c (drop (length (specs.utf8.encode c)) bytes.now) | Err wrong ↦ specs.utf8.HasNo specs.utf8.IsFirst bytes.now × specs.utf8_error.IsFirstWrong bytes.now wrong ] }` [contract]
- `pub(super) const fn is_continuation(byte: u8) -> bool` [contract]

### core/src/str/whitespace.rt
- `impl<'a> RefStr<'a>`
- `pub(super) fn after_spaces(self) -> &'a str` [contract]
- `pub(super) fn before_spaces(self) -> &'a str` [contract]
- `pub(super) fn split_first_word(self, only_ascii: bool) -> (Option<&'a str>, &'a str) specs.whitespace.YieldsFirstWord (specs.whitespace.is_space only_ascii) self.now result.0 result.1.now }` [contract]
- `pub(super) fn split_last_word(self, only_ascii: bool) -> (Option<&'a str>, &'a str) specs.whitespace.YieldsLastWord (specs.whitespace.is_space only_ascii) self.now result.0 result.1.now }` [contract]

### core/src/str.rt
- `pub(crate) mod parse`
- `pub(crate) mod parse_float`
- `pub mod pattern`
- `pub mod print_float`
- `pub use chars::`
- `pub use encodings::`
- `pub use parse::FromStr`
- `pub use parse_bool::ParseBoolError`
- `pub use parts::reverse::`
- `pub use parts::`
- `pub use split::`
- `pub use utf8::`
- `pub struct RefStr<'a>`
- `impl<'a> Model for RefStr<'a>`
- `pub const unsafe fn from_utf8_unchecked(bytes: &[u8]) -> &str` [contract]
- `impl<'a> RefStr<'a>`
- `pub fn from_utf8(bytes: &'a [u8]) -> Result<&'a str, Utf8Error> elim result [ | Ok text ↦ specs.utf8.IsUtf8 bytes.now × (text.now ≡ bytes.now) | Err _ ↦ ¬ (specs.utf8.IsUtf8 bytes.now) ] } elim result [ | Ok _ ↦ ⊤ | Err error ↦ specs.utf8_error.IsError bytes.now error.valid_up_to error.error_len ] }` [contract]
- `pub const unsafe fn from_utf8_unchecked(bytes: &'a [u8]) -> &'a str` [contract]
- `pub const fn len(self) -> usize` [contract]
- `pub fn cmp(self, other: &str) -> crate::cmp::Ordering` [contract]
- `pub fn eq_ignore_ascii_case(self, other: &str) -> bool` [contract]
- `pub fn is_ascii(self) -> bool` [contract]
- `pub const fn is_empty(self) -> bool` [contract]
- `pub const fn as_bytes(self) -> &'a [u8]` [contract]
- `pub const fn is_char_boundary(self, position: usize) -> bool` [contract]
- `pub fn split_at(self, middle: usize) -> (&'a str, &'a str) panics_only_if` [contract]
- `pub(crate) fn cut(self, middle: usize) -> (&'a str, &'a str) specs.str.IsBoundary self.now middle → (result.0.now ≡ take middle self.now) × (result.1.now ≡ drop middle self.now) }` [contract]

### core/src/sync/atomic/plain.rt
- `pub type AtomicBool = Atomic<bool>`
- `pub type AtomicI8 = Atomic<i8>`
- `pub type AtomicI16 = Atomic<i16>`
- `pub type AtomicI32 = Atomic<i32>`
- `pub type AtomicI64 = Atomic<i64>`
- `pub type AtomicIsize = Atomic<isize>`
- `pub type AtomicPtr<T> = Atomic<*mut T>`
- `pub type AtomicU8 = Atomic<u8>`
- `pub type AtomicU16 = Atomic<u16>`
- `pub type AtomicU32 = Atomic<u32>`
- `pub type AtomicU64 = Atomic<u64>`
- `pub type AtomicUsize = Atomic<usize>`
- `pub struct Atomic<T>(UnsafeCell<T>)`
- `unsafe impl<T> Owns for Atomic<T>`
- `unsafe impl<T> Send for Atomic<T>`
- `unsafe impl<T> Sync for Atomic<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for Atomic<T>`
- `impl<T: Copy> Atomic<T>`
- `pub fn into_inner(self) -> T` [contract]
- macro `operations!`
- `impl$(<#[may_dangle] $Target>)? Atomic<$T>`
- `pub const fn new(value: $T) -> Self` [contract]
- `pub fn get_mut(&mut self) -> &mut $T`
- `pub fn load(&self, order: Ordering) -> $T spec rows`
- `pub fn store(&self, value: $T, order: Ordering) spec rows`
- `pub fn swap(&self, value: $T, order: Ordering) -> $T spec rows`
- `pub(super) fn exchange(&self, current: $T, new: $T, order: Ordering) -> $T spec rows`
- macro `sums!`
- `impl Atomic<$T>`
- `pub fn fetch_add(&self, amount: $T, order: Ordering) -> $T spec rows`

### core/src/sync/atomic/updates.rt
- macro `every_atomic!`
- `impl$(<$Target>)? Atomic<$T>`
- `pub fn compare_exchange_weak( &self, current: $T, new: $T, success: Ordering, failure: Ordering, ) -> Result<$T, $T>`
- `pub fn fetch_update<F: FnMut($T) -> Option<$T> + Unconditional + Drop>( &self, set_order: Ordering, fetch_order: Ordering, mut update: F, ) -> Result<$T, $T> panics_only_if`
- `pub fn try_update<F: FnMut($T) -> Option<$T> + Unconditional + Drop>( &self, set_order: Ordering, fetch_order: Ordering, update: F, ) -> Result<$T, $T> panics_only_if`
- `impl$(<$Target>)? Default for Atomic<$T>`
- `impl$(<$Target>)? From<$T> for Atomic<$T>`
- `impl<T> Atomic<*mut T>`
- `pub fn compare_exchange( &self, current: *mut T, new: *mut T, success: Ordering, failure: Ordering, ) -> Result<*mut T, *mut T> spec rows`
- macro `retrying!`
- `impl Atomic<$T>`
- `pub fn $name(&self, operand: $T, order: Ordering) -> $T panics_only_if`
- macro `bits!`
- `impl Atomic<$T>`
- `pub fn compare_exchange( &self, current: $T, new: $T, success: Ordering, failure: Ordering, ) -> Result<$T, $T> spec rows` [contract]
- `impl Atomic<bool>`
- `pub fn fetch_not(&self, order: Ordering) -> bool panics_only_if`
- macro `integers!`
- `impl Atomic<$T>`
- `pub fn fetch_sub(&self, amount: $T, order: Ordering) -> $T`

### core/src/sync/atomic.rt
- `pub use plain::`
- `pub enum Ordering`
- `pub fn fence(order: Ordering)`
- `pub fn compiler_fence(order: Ordering)`

### core/src/sync/keyed_once.rt
- `pub trait Suits<K>`
- `pub struct KeyedOnce<K, T: Suits<K>>(EntryOnce<Entry<K, T>>)`
- `impl<K, T: Suits<K>> Model for KeyedOnce<K, T>`
- `impl<K, T: Suits<K>> KeyedOnce<K, T>`
- `pub fn new(key: &K) -> KeyedOnce<K, T>` [contract]
- `pub fn get(&self) -> Option<&T>` [contract]
- `pub fn set(&self, value: T) -> Result<&T, T>` [contract]
- `unsafe impl<E> Owns for EntryOnce<E>`
- `unsafe impl<E: Send> Send for EntryOnce<E>`
- `unsafe impl<E: Send + Sync> Sync for EntryOnce<E>`
- `impl<K, T: Suits<K>> EntryOnce<Entry<K, T>>`
- `unsafe impl<#[may_dangle] E: Drop> Drop for EntryOnce<E>`

### core/src/sync/set_once.rt
- `pub(super) const EMPTY: u32 = 0`
- `pub(super) const FILLING: u32 = 1`
- `pub(super) const FULL: u32 = 2`
- `pub struct SetOnce<T>`
- `unsafe impl<T> Owns for SetOnce<T>`
- `unsafe impl<T: Send> Send for SetOnce<T>`
- `unsafe impl<T: Send + Sync> Sync for SetOnce<T>`
- `impl<T> SetOnce<T>`
- `pub const fn new() -> SetOnce<T>`
- `pub fn get(&self) -> Option<&T>`
- `pub fn get_mut(&mut self) -> Option<&mut T>`
- `pub fn set(&self, value: T) -> Result<(), T>` [contract]
- `pub fn set_with<F: FnOnce() -> T>(&self, make: F) -> Result<(), F> total_if` [contract]
- `pub fn into_inner(self) -> Option<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for SetOnce<T>`

### core/src/sync/take_once.rt
- `pub struct TakeOnce<T>`
- `unsafe impl<T> Owns for TakeOnce<T>`
- `unsafe impl<T: Send> Send for TakeOnce<T>`
- `unsafe impl<T: Send> Sync for TakeOnce<T>`
- `impl<T> TakeOnce<T>`
- `pub const fn new(value: T) -> TakeOnce<T>`
- `pub fn take(&self) -> Option<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for TakeOnce<T>`

### core/src/sync.rt
- `pub mod atomic`
- `pub use keyed_once::`
- `pub use set_once::SetOnce`
- `pub use take_once::TakeOnce`

### core/src/task/handle.rt
- `pub(super) struct Handle<D>`
- `unsafe impl<D> Owns for Handle<D>`
- `unsafe impl<D: Send + Sync> Send for Handle<D>`
- `unsafe impl<D: Send + Sync> Sync for Handle<D>`
- `pub(super) struct OneWord<T>(pub(super) T)`
- `impl<T, D> FromSized<OneWord<T>> for Handle<D>`
- `impl<D> Handle<D>`
- `pub(super) fn as_ref(&self) -> RefDyn<'_, D>`
- `pub(super) fn as_mut(&mut self) -> MutDyn<'_, D>`
- `impl<D: DynDrop> Drop for Handle<D>`

### core/src/task.rt
- `pub use crate::ready_or_return as ready`
- `pub enum Poll<T>`
- `impl<T> Poll<T>`
- `pub fn is_ready(&self) -> bool` [contract]
- `pub fn is_pending(&self) -> bool` [contract]
- `pub fn map<U, F: FnOnce(T) -> U + Unconditional + Drop>(self, f: F) -> Poll<U> elim self [ | Poll.Pending ↦ (result ≡ Poll.Pending) × F-Drop.dropped f | Poll.Ready value ↦ (mapped : U) × (result ≡ Poll.Ready mapped) × F-FnOnce.post f value mapped ] }` [contract]
- `impl<T, E> Poll<Result<T, E>>`
- `pub fn map_ok<U, F: FnOnce(T) -> U + Unconditional + Drop>(self, f: F) -> Poll<Result<U, E>> elim self [ | Poll.Pending ↦ (result ≡ Poll.Pending) × F-Drop.dropped f | Poll.Ready outcome ↦ elim outcome [ | Ok value ↦ (mapped : U) × (result ≡ Poll.Ready (Ok mapped)) × F-FnOnce.post f value mapped | Err error ↦ (result ≡ Poll.Ready (Err error)) × F-Drop.dropped f ] ] }` [contract]
- `pub fn map_err<U, F: FnOnce(E) -> U + Unconditional + Drop>(self, f: F) -> Poll<Result<T, U>> elim self [ | Poll.Pending ↦ (result ≡ Poll.Pending) × F-Drop.dropped f | Poll.Ready outcome ↦ elim outcome [ | Ok value ↦ (result ≡ Poll.Ready (Ok value)) × F-Drop.dropped f | Err error ↦ (mapped : U) × (result ≡ Poll.Ready (Err mapped)) × F-FnOnce.post f error mapped ] ] }` [contract]
- `impl<T> From<T> for Poll<T>`
- `pub struct Context<'a>(&'a Waker)`
- `impl<'a> Context<'a>`
- `pub fn from_waker(waker: &'a Waker) -> Context<'a>`
- `pub fn waker(&self) -> &'a Waker`
- `pub trait Task`
- `pub struct Waker(Option<OneWord<dyn Task + Drop + Send + Sync>>)`
- `impl Waker`
- `pub fn new<T: Task + Drop + Send + Sync + 'static>(task: T) -> Waker`
- `pub fn noop() -> &'static Waker`
- `pub fn wake(mut self)`
- `pub fn wake_by_ref(&self)`
- `pub fn will_wake(&self, other: &Waker) -> bool`
- `impl Clone for Waker`
- `impl Drop for Waker`

### core/src/third_party/bisection/loops.rt
- `pub(crate) fn binary_search<T>(items: &[T], item: &T) -> Result<usize, usize> where T: Ord, elim result [ Ok index ↦ index < length items.now | Err index ↦ index ≤ length items.now ] } specs.cmp.IsSorted T-Ord.cmp items.now → specs.search.Finds (λ x. T-Ord.cmp x item.now) items.now result }` [contract]
- `pub(crate) fn binary_search_by<'a, T, F>(items: &'a [T], mut compare: F) -> Result<usize, usize> where F: FnMut(&'a T) -> Ordering + Unconditional + Drop, elim result [ Ok index ↦ index < length items.now | Err index ↦ index ≤ length items.now ] } (order : T → specs.cmp.Ordering) → specs.search.Computes F-FnMut.post compare order → specs.search.IsOrdered order items.now → specs.search.Finds order items.now result }` [contract]
- `pub(crate) fn binary_search_by_key<'a, T, K, F>( items: &'a [T], key: &K, mut key_of: F, ) -> Result<usize, usize> where K: Ord + Drop, F: FnMut(&'a T) -> K + Unconditional + Drop, elim result [ Ok index ↦ index < length items.now | Err index ↦ index ≤ length items.now ] } (part : T → K) → specs.search.Computes F-FnMut.post key_of part → specs.cmp.IsSorted (λ x y. K-Ord.cmp (part x) (part y)) items.now → specs.search.Finds (λ x. K-Ord.cmp (part x) key.now) items.now result }` [contract]
- `pub(crate) fn partition_point<T, P>(items: &[T], mut predicate: P) -> usize where P: FnMut(&T) -> bool + Unconditional + Drop, (test : T → Bool) → specs.search.Computes P-FnMut.post predicate test → specs.search.IsPartitioned test items.now → specs.search.SplitsAt test items.now result }` [contract]

### core/src/third_party/bisection.rt
- `pub(crate) mod loops`

### core/src/third_party/memchr/two_way.rt
- `pub(crate) fn find(text: &[u8], needle: &[u8], start: usize, is_back: bool) -> Option<usize>` [contract]
- `pub(crate) fn match_end(text: &[u8], needle: &[u8], position: usize, start: usize, end: usize, is_back: bool) -> usize specs.two_way.IsMatchEnd (specs.two_way.item is_back needle.now) (specs.two_way.item is_back text.now) position start end result }` [contract]

### core/src/third_party/memchr.rt
- `pub(crate) mod two_way`

### core/src/third_party/unicode/marks.rt
- `pub(crate) fn is_mark(character: char) -> bool`

### core/src/third_party/unicode/properties.rt
- `pub(crate) fn properties(character: char) -> u8`

### core/src/third_party/unicode/tables.rt
- `pub(crate) const LOWERCASE_RUNS: &[u32`
- `pub(crate) const LOWERCASE_TARGETS: &[u32`
- `pub(crate) const UPPERCASE_RUNS: &[u32`
- `pub(crate) const UPPERCASE_TARGETS: &[u32`
- `pub(crate) const LONG_UPPERCASE: &str = "\ \u`

### core/src/third_party/unicode.rt
- `pub(crate) mod marks`
- `pub(crate) mod properties`
- `pub(crate) mod tables`

### core/src/third_party.rt
- `pub(crate) mod bisection`
- `pub(crate) mod memchr`
- `pub(crate) mod unicode`

### core/src/time/floats.rt
- `pub struct TryFromFloatSecsError`
- `impl TryFromFloatSecsError`
- `pub fn is_negative(&self) -> bool` [contract]
- `impl Duration`
- `pub fn try_from_secs_f64(secs: f64) -> Result<Duration, TryFromFloatSecsError>` [contract]
- `pub fn try_from_secs_f32(secs: f32) -> Result<Duration, TryFromFloatSecsError>` [contract]
- `pub fn from_secs_f64(secs: f64) -> Duration panics_only_if` [contract]
- `pub fn as_secs_f64(&self) -> f64` [contract]
- `pub fn mul_f64(self, factor: f64) -> Duration panics_only_if` [contract]
- `pub fn div_f64(self, divisor: f64) -> Duration panics_only_if` [contract]
- `pub fn div_duration_f64(self, other: Duration) -> f64` [contract]
- `pub fn from_secs_f32(secs: f32) -> Duration panics_only_if` [contract]
- `pub fn as_secs_f32(&self) -> f32` [contract]
- `pub fn mul_f32(self, factor: f32) -> Duration panics_only_if` [contract]
- `pub fn div_f32(self, divisor: f32) -> Duration panics_only_if` [contract]
- `pub fn div_duration_f32(self, other: Duration) -> f32` [contract]

### core/src/time/operators.rt
- `impl Add for Duration`
- `impl AddAssign for Duration`
- `impl Sub for Duration`
- `impl SubAssign for Duration`
- `impl Mul<u32> for Duration`
- `impl MulAssign<u32> for Duration`
- `impl Div<u32> for Duration`
- `impl DivAssign<u32> for Duration`
- `impl Mul<Duration> for u32`
- `impl Sum for Duration`
- `impl<'a> Sum<&'a Duration> for Duration`

### core/src/time/seconds.rt
- `pub(super) fn nearest(secs: f64) -> Duration` [contract]

### core/src/time.rt
- `pub use floats::TryFromFloatSecsError`
- `pub struct Duration`
- `impl Default for Duration`
- `impl Duration`
- `pub const ZERO: Duration = Duration`
- `pub const MAX: Duration = Duration`
- `pub const fn new(secs: u64, nanos: u32) -> Duration panics_only_if` [contract]
- `pub const fn from_hours(hours: u64) -> Duration panics_only_if` [contract]
- `pub const fn from_mins(mins: u64) -> Duration panics_only_if` [contract]
- `pub const fn from_secs(secs: u64) -> Duration` [contract]
- `pub const fn from_millis(millis: u64) -> Duration` [contract]
- `pub const fn from_micros(micros: u64) -> Duration` [contract]
- `pub const fn from_nanos(nanos: u64) -> Duration` [contract]
- `pub const fn is_zero(&self) -> bool` [contract]
- `pub const fn as_secs(&self) -> u64` [contract]
- `pub const fn as_millis(&self) -> u128` [contract]
- `pub const fn as_micros(&self) -> u128` [contract]
- `pub const fn as_nanos(&self) -> u128` [contract]
- `pub const fn subsec_millis(&self) -> u32` [contract]
- `pub const fn subsec_micros(&self) -> u32` [contract]
- `pub const fn subsec_nanos(&self) -> u32` [contract]
- `pub const fn checked_add(self, other: Duration) -> Option<Duration>` [contract]
- `pub const fn checked_sub(self, other: Duration) -> Option<Duration> elim result [ Some it ↦ specs.duration.nanos it + specs.duration.nanos other ≡ specs.duration.nanos self | None ↦ specs.duration.nanos self < specs.duration.nanos other ] }` [contract]
- `pub const fn checked_mul(self, factor: u32) -> Option<Duration>` [contract]
- `pub const fn checked_div(self, divisor: u32) -> Option<Duration>` [contract]
- `pub const fn saturating_add(self, other: Duration) -> Duration` [contract]
- `pub const fn saturating_sub(self, other: Duration) -> Duration` [contract]
- `pub const fn saturating_mul(self, factor: u32) -> Duration` [contract]
- `pub const fn abs_diff(self, other: Duration) -> Duration let a = specs.duration.nanos self in let b = specs.duration.nanos other in specs.duration.nanos result ≡ max a b - min a b }` [contract]

### core/src/tuple.rt
- macro `derived!`
- `impl<$($ty: $trait),*> $trait for ($($ty,)*)`
- macro `all_derived!`
- macro `long_defaults!`

## global

### global/src/lib.rt
- `pub type Held`
- `pub unsafe fn deallocate(p: *mut u8, size: usize, align: usize) #[total] pub safe fn allocate_zeroed(size: usize, align: usize) -> Result<*mut u8, AllocError> #[total] pub unsafe fn reallocate(p: *mut u8, size: usize, new_size: usize, align: usize) -> Result<*mut u8, AllocError> ghost prefix:` [contract]
- `pub unsafe fn reallocate(p: *mut u8, size: usize, new_size: usize, align: usize) -> Result<*mut u8, AllocError> ghost prefix:`
- `pub struct Lease<A: Allocator>(PhantomData<A>)`
- `unsafe impl<A: Allocator> Send for Lease<A>`
- `unsafe impl<A: Allocator> Owns for Lease<A>`

## heap

### heap/src/abandoned/visits.rt
- `pub fn look(at: usize)` [contract]
- `pub unsafe fn settle(segment: *mut Segment, at: usize)` [contract]
- `pub fn lend_room(at: usize, kind: usize, bin: usize) -> *mut Page` [contract]
- `pub unsafe fn lend_free(at: usize, page_count: usize, blank: *mut *mut Link, most: usize) -> usize` [contract]

### heap/src/abandoned.rt
- `pub unsafe fn leave(segment: *mut Segment)` [contract]
- `pub unsafe fn give_up(page: *mut Page, is_left: bool) ghost p:`
- `pub fn lend_room(kind: usize, bin: usize, start: usize) -> *mut Page` [contract]
- `pub unsafe fn lend_free( page_count: usize, blank: *mut *mut Link, most: usize, start: usize, ) -> usize` [contract]
- `pub fn reclaim_some()`
- `pub fn reclaim_for(size: usize)`
- `pub fn reclaim_all()`
- `pub fn reclaim_known(address: usize)`
- `pub fn reclaim_in_turn()`
- `pub fn note_free(address: usize)`
- `pub fn note_room(address: usize, kind: usize)` [contract]

### heap/src/alloc/extending.rt
- `pub unsafe fn extend(block: *mut u8, size: usize, new_size: usize, align: usize) -> *mut u8 ghost prefix:`

### heap/src/alloc/growing.rt
- `pub unsafe fn grow( block: *mut u8, size: usize, new_size: usize, align: usize, moves_under: usize, ) -> *mut u8 ghost prefix:`

### heap/src/alloc/kept.rt
- `pub fn take(size: usize, like: usize, align: usize) -> *mut u8` [contract]
- `pub fn take_roomy(size: usize, align: usize) -> *mut u8` [contract]
- `pub fn has(size: usize) -> bool`
- `pub unsafe fn keep(mut block: *mut u8, size: usize)` [contract]
- `pub fn release()`
- `unsafe impl Owns for Kept`
- `unsafe impl Sync for Kept`

### heap/src/alloc/lent.rt
- `pub const NO_LOAN: usize = 2`
- `pub fn reserve() -> usize`
- `pub fn room_for(size: usize) -> usize` [contract]
- `pub fn settle(loan: usize, address: usize)`
- `pub fn note_resize(address: usize, room: usize, new_size: usize)`
- `pub fn repay(address: usize)`

### heap/src/alloc.rt
- `pub use kept::`
- `pub struct Heap`
- `unsafe impl Allocator for Heap`
- `impl Heaps`
- `unsafe impl Owns for Heaps`
- `unsafe impl Sync for Heaps`

### heap/src/hints.rt
- `pub const SLOTS: usize = 4096`
- `pub const FREED: usize = FULL + 2`
- `pub const AWAY: usize = FULL + 3`
- `pub const NOTHING: usize = 192`
- `pub fn home(address: usize) -> usize` [contract]
- `pub fn room_in(bin: usize, is_whole: bool, was_full: bool) -> usize` [contract]
- `pub fn serves(mark: usize, kind: usize) -> bool`
- `pub fn free_in(page_count: usize) -> usize` [contract]
- `pub fn is_worth_marking(out: usize, reserved: usize) -> bool`
- `pub fn is_any_filled() -> bool`
- `pub fn count_filled(is_more: bool)`
- `pub fn mark(kind: usize, at: usize, is_set: bool)` [contract]
- `pub fn marked(kind: usize, start: usize) -> usize` [contract]
- `pub fn clear_notes(at: usize) -> bool` [contract]
- `pub fn note_visit(at: usize, was_misled: bool)` [contract]
- `pub fn turn() -> usize` [contract]
- `pub fn set_turn(at: usize)`
- `pub fn next_start() -> usize`
- `pub fn start_after(at: usize) -> usize`
- `pub fn with_kind(kinds: usize, word: usize, kind: usize) -> usize`
- `pub fn mark_all(kinds: usize, word: usize, at: usize)` [contract]

### heap/src/lent.rt
- `pub const SEGMENTS: usize = 8`
- `pub struct Lent`
- `pub unsafe fn keep(lent: *mut Lent, page: *mut Page) -> bool` [contract]
- `pub unsafe fn take(lent: *mut Lent) -> *mut Page` [contract]
- `pub unsafe fn borrow(lent: *mut Lent, start: usize) -> *mut Page` [contract]
- `pub unsafe fn keep_medium(lent: *mut Lent, page: *mut Page) -> bool` [contract]
- `pub unsafe fn take_medium(lent: *mut Lent) -> *mut Page` [contract]
- `pub unsafe fn borrow_medium(lent: *mut Lent, start: usize) -> *mut Page` [contract]
- `pub unsafe fn hand_back(lent: *mut Lent, most: usize)` [contract]
- `pub unsafe fn note_sweep(lent: *mut Lent)` [contract]
- `pub unsafe fn note_gain(lent: *mut Lent, first: usize) -> usize` [contract]
- `pub unsafe fn count_unfilled(lent: *mut Lent, page_count: usize, change: usize)` [contract]
- `pub unsafe fn has_unfilled(lent: *mut Lent, page_count: usize) -> bool` [contract]

### heap/src/lib.rt
- `pub use alloc::`
- `pub fn allocate(size: usize, align: usize) -> *mut u8` [contract]
- `pub unsafe fn deallocate<level l>(start: *mut u8, size: usize, align: usize) logic l total_if`
- `pub fn trim<level l>() logic l total_if`
- `unsafe impl Owns for Current`
- `pub struct Ending`
- `impl Drop for Ending`
- `pub static ENDING: thread_local::ThreadLocal<Ending>`

### heap/src/local/ending.rt
- `pub unsafe fn end(local: *mut Local) ghost h:`

### heap/src/local/finding.rt
- `pub unsafe fn reuse(local: *mut Local, bin: usize, is_first: bool) -> *mut Block ghost h:`
- `pub unsafe fn search(local: *mut Local, bin: usize) -> *mut Block ghost h:`

### heap/src/local/zeros.rt
- `pub unsafe fn allocate(local: *mut Local, size: usize, align: usize) -> *mut u8 ghost h:`
- `pub unsafe fn cleared(block: *mut u8, size: usize) -> *mut u8 ghost align:`

### heap/src/local.rt
- `pub mod zeros`
- `pub use ending::end`
- `pub struct Local`
- `pub fn new() -> *mut Local` [contract]
- `pub unsafe fn allocate(local: *mut Local, size: usize, align: usize) -> *mut u8 ghost h:`
- `pub unsafe fn deallocate(local: *mut Local, start: *mut u8, size: usize, align: usize) ghost h:`
- `pub unsafe fn deallocate_remote(start: *mut u8) ghost size:`
- `pub unsafe fn trim(local: *mut Local) ghost h:`
- `pub unsafe fn give_back(local: *mut Local, most: usize) ghost h:`

### heap/src/mapping.rt
- `pub fn fresh(size: usize) -> *mut u8` [contract]
- `pub unsafe fn release(start: *mut u8, size: usize)` [contract]
- `pub unsafe fn map(spare: *mut *mut u8, size: usize) -> *mut u8` [contract]
- `pub unsafe fn unmap(spare: *mut *mut u8, start: *mut u8, size: usize)` [contract]

### heap/src/page/remote.rt
- `pub unsafe fn free_remote(page: *mut Page, first: *mut Block, last: *mut Block) -> usize ghost p:`
- `pub unsafe fn free_counted( page: *mut Page, first: *mut Block, last: *mut Block, count: usize, ) -> usize ghost p:`
- `pub unsafe fn out(page: *mut Page) -> usize ghost p:`
- `pub unsafe fn count_out(page: *mut Page) -> usize ghost p:`
- `pub unsafe fn count_in(page: *mut Page) ghost p:`
- `pub unsafe fn collect(page: *mut Page) ghost p:`
- `pub unsafe fn mark_full(page: *mut Page, delayed: *mut *mut Block) -> bool ghost p:`
- `pub unsafe fn unmark_full(page: *mut Page) ghost p:`

### heap/src/page/word.rt
- `pub const FULL: usize = 1`
- `pub const UNCOUNTED: usize = 2`
- `pub const ONE: usize = SEGMENT / 4`
- `pub const COUNTS: usize = 8192`
- `pub fn offset(word: usize) -> usize` [contract]
- `pub fn out(word: usize) -> usize`
- `pub fn out_with(word: usize, used: usize) -> usize`
- `pub fn is_in_doubt(out: usize) -> bool`
- `pub fn had_count(word: usize) -> bool`
- `pub fn pushed(word: usize, offset: usize, count: usize) -> usize` [contract]
- `pub fn has_all(word: usize, used: usize) -> bool` [contract]
- `pub fn more(count: usize) -> usize` [contract]
- `pub fn less(count: usize) -> usize` [contract]

### heap/src/page.rt
- `pub use remote::`
- `pub use word::`
- `pub struct Page`
- `pub const NO_OWNER: usize = 0`
- `pub unsafe fn owner(page: *mut Page) -> usize ghost p:`
- `pub unsafe fn set_owner(page: *mut Page, owner: usize) ghost p:`
- `pub unsafe fn init(page: *mut Page, size: usize, block_size: usize, bin: usize) ghost p:`
- `pub unsafe fn was_free(page: *mut Page) -> bool ghost p:`
- `pub unsafe fn set_was_free(page: *mut Page, was_free: bool) ghost p:`
- `pub unsafe fn clear(page: *mut Page) -> bool ghost p:`
- `pub unsafe fn pop(page: *mut Page) -> *mut Block ghost p:`
- `pub unsafe fn free_local(page: *mut Page, block: *mut Block) ghost p:`
- `pub unsafe fn extend(page: *mut Page) ghost p:`
- `pub unsafe fn cut_zeros(page: *mut Page) -> *mut u8 ghost p:`
- `pub unsafe fn block_of(page: *mut Page, inside: *mut u8) -> *mut Block ghost p:`

### heap/src/queue.rt
- `pub struct Link`
- `pub unsafe fn push(first: *mut *mut Link, link: *mut Link) ghost members:`
- `pub unsafe fn remove(first: *mut *mut Link, link: *mut Link) ghost front:`
- `pub unsafe fn is_alone(link: *mut Link) -> bool ghost first:`

### heap/src/recent.rt
- `pub const BINS: usize = 65`
- `pub const MOST: usize = 8`
- `pub struct Recent`
- `pub unsafe fn pop(recent: *mut Recent, bin: usize) -> *mut Block` [contract]
- `pub unsafe fn push(recent: *mut Recent, bin: usize, block: *mut Block) -> bool ghost p:`
- `pub unsafe fn take(recent: *mut Recent, bin: usize) -> *mut Block` [contract]
- `pub unsafe fn open(recent: *mut Recent, bin: usize)` [contract]

### heap/src/run.rt
- `pub struct Run`
- `pub unsafe fn join(run: *mut Run, page: *mut Page, block: *mut Block, is_small: bool) -> bool ghost p:`
- `pub unsafe fn end(run: *mut Run)` [contract]
- `pub unsafe fn free_other(page: *mut Page, block: *mut Block, owner: usize) ghost p:`

### heap/src/segment/lending.rt
- `pub unsafe fn park(page: *mut Page) ghost e:`
- `pub unsafe fn unpark(page: *mut Page) ghost e:`
- `pub unsafe fn is_parked(page: *mut Page) -> bool ghost e:`
- `pub unsafe fn hand_back(page: *mut Page) ghost s:`
- `pub unsafe fn hand_back_blank(page: *mut Page) ghost s:`
- `pub unsafe fn is_back(page: *mut Page) -> bool ghost e:`
- `pub unsafe fn take_back(segment: *mut Segment, page: *mut Page) ghost e:`

### heap/src/segment.rt
- `pub mod lending`
- `pub struct Segment`
- `pub fn map(page_shift: usize, page_size: usize, page_count: usize, wanted: usize) -> *mut Segment` [contract]
- `pub unsafe fn unmap(segment: *mut Segment) ghost e:`
- `pub fn of(inside: *mut u8) -> *mut Segment` [contract]
- `pub unsafe fn page_of(segment: *mut Segment, inside: *mut u8) -> *mut Page ghost p:`
- `pub unsafe fn owner(segment: *mut Segment) -> usize ghost s:`
- `pub unsafe fn set_owner(segment: *mut Segment, owner: usize) ghost e:`
- `pub unsafe fn is_filled(segment: *mut Segment) -> bool ghost e:`
- `pub unsafe fn take_blank(segment: *mut Segment) -> *mut Page ghost e:`
- `pub unsafe fn start_page(page: *mut Page, block_size: usize, bin: usize) ghost s:`
- `pub unsafe fn return_page(segment: *mut Segment, page: *mut Page) ghost e:`

### heap/src/shared.rt
- `pub(crate) struct Shared`
- `unsafe impl Owns for Shared`
- `unsafe impl Sync for Shared`
- `pub fn new_id() -> usize` [contract]
- `pub fn spare_segment() -> *mut *mut Segment` [contract]
- `pub fn spares() -> *mut Spares` [contract]
- `pub fn spare_heap() -> *mut *mut u8` [contract]

### heap/src/size.rt
- `pub const SEGMENT: usize = 2097152`
- `pub const SEGMENT_SHIFT: usize = 21`
- `pub const SMALL_PAGE_SHIFT: usize = 16`
- `pub const MAX_PAGES: usize = 32`
- `pub const MEDIUM_PAGE_SHIFT: usize = 19`
- `pub const MEDIUM_PAGES: usize = 4`
- `pub const TAIL: usize = 16`
- `pub const EXTENT: usize = SEGMENT - TAIL`
- `pub const HEADER: usize = 4608`
- `pub const MAPPING_UNIT: usize = 524288`
- `pub const MIN_BLOCK: usize = 16`
- `pub const MAX_DIRECT: usize = 1024`
- `pub const MAX_SMALL: usize = 8192`
- `pub const FULL: usize = 97`
- `pub const QUEUES: usize = 98`
- `pub fn bin_of(size: usize) -> usize` [contract]
- `pub fn block_size(bin: usize) -> usize` [contract]
- `pub fn is_natural(align: usize) -> bool` [contract]

### heap/src/slots.rt
- `unsafe impl Owns for Slots`
- `unsafe impl Sync for Slots`
- `pub fn top(at: usize) -> *mut *mut Block` [contract]
- `pub fn is_empty(at: usize) -> bool` [contract]

### heap/src/stack.rt
- `pub(crate) struct Block`
- `unsafe impl Owns for Block`
- `unsafe impl Send for Block`
- `unsafe impl Sync for Block`
- `pub const PENDING: usize = 1`
- `pub unsafe fn push(top: *mut *mut Block, block: *mut Block) ghost kind:`
- `pub unsafe fn take(top: *mut *mut Block) -> *mut Block ghost kind:`
- `pub unsafe fn next(block: *mut Block) -> *mut Block ghost kind:`
- `pub unsafe fn wait_for(link: *mut *mut Block) -> *mut Block ghost target:`

### heap/src/vacant.rt
- `pub struct Spares`
- `pub fn take(wanted: usize) -> *mut Segment` [contract]
- `pub fn take_from_host(wanted: usize) -> *mut Segment` [contract]
- `pub unsafe fn keep(segment: *mut Segment)` [contract]
- `pub unsafe fn clear(spares: *mut Spares)` [contract]
- `pub unsafe fn give_up(segment: *mut Segment)` [contract]

## os

### os/src/intrinsics.rt
- `pub unsafe fn load<T>(source: *const T) -> T`
- `pub unsafe fn store<T>(target: *mut T, value: T)`
- `pub unsafe fn retype<From, To>(value: From) -> To`
- `pub fn addr<T>(pointer: *const T) -> usize`
- `pub fn with_addr<T>(pointer: *const T, address: usize) -> *mut T`
- `pub unsafe fn atomic_load<T>(source: *const T) -> T`
- `pub unsafe fn atomic_store<T>(target: *mut T, value: T)`
- `pub unsafe fn swap<T>(target: *mut T, value: T) -> T`
- `pub unsafe fn compare_exchange<T>(target: *mut T, expected: T, new: T) -> T`
- `pub unsafe fn fetch_add<T>(target: *mut T, amount: T) -> T`
- `pub unsafe fn wait(word: *const u32, expected: u32)`
- `pub unsafe fn timed_wait(word: *const u32, expected: u32, nanoseconds: u64)`
- `pub fn wake_all(word: *const u32)`
- `pub fn spin_loop()`

### os/src/lib.rt
- `pub mod lock`
- `pub mod semaphore`
- `pub mod thread_local`

### os/src/lock/queue.rt
- `pub unsafe fn enqueue(tail: *mut *mut u32, node: *mut u32) spec rows`
- `pub unsafe fn dequeue(tail: *mut *mut u32, node: *mut u32) spec rows`

### os/src/lock/word.rt
- `pub unsafe fn try_lock(word: *mut u32) -> bool spec rows`
- `pub unsafe fn barge(word: *mut u32, mut tries: usize) -> bool spec rows`
- `pub unsafe fn stand_by(word: *mut u32, seat: *mut u32, mut tries: usize) -> bool spec rows`
- `pub unsafe fn claim(word: *mut u32, mut patience: usize) spec rows`
- `pub unsafe fn demand(word: *mut u32) spec rows`
- `pub unsafe fn give(word: *mut u32) spec rows`

### os/src/lock.rt
- `pub(crate) mod queue`
- `pub(crate) mod word`
- `pub struct RawLock`
- `pub const fn unlocked<level l>() -> RawLock logic l` [contract]
- `pub unsafe fn acquire(lock: *mut RawLock) spec rows`
- `pub unsafe fn reacquire(lock: *mut RawLock) spec rows`
- `pub unsafe fn try_acquire(lock: *mut RawLock) -> bool spec rows`
- `pub unsafe fn release(lock: *mut RawLock) spec rows`

### os/src/semaphore/count.rt
- `pub unsafe fn barge(word: *mut u32, weight: u32, most: u32, mut tries: usize) -> bool spec rows`
- `pub unsafe fn enter_if_room(word: *mut u32, weight: u32, most: u32, mut tries: usize) -> bool spec rows`
- `pub unsafe fn demand(word: *mut u32, weight: u32, most: u32, enough: u32) spec rows`
- `pub unsafe fn leave(word: *mut u32, negated: u32) spec rows`

### os/src/semaphore.rt
- `pub unsafe fn acquire(lock: *mut RawLock, weight: u32, most: u32, enough: u32) spec rows`
- `pub unsafe fn try_acquire(lock: *mut RawLock, weight: u32, most: u32) -> bool spec rows`
- `pub unsafe fn release(lock: *mut RawLock, negated: u32) spec rows`

### os/src/thread_local.rt
- `pub struct ThreadLocal<T>(UnsafeCell<Slot<T>>)`
- `unsafe impl<T> Owns for ThreadLocal<T>`
- `pub fn stage<T>(local: *const ThreadLocal<T>) -> u64`
- `pub unsafe fn replace<T: 'static>( local: *const ThreadLocal<T>, value: Option<T>, destructor: unsafe fn(*const ThreadLocal<T>), stage: u64, ) -> Option<T> spec rows`
- `pub unsafe fn destroy<T: Drop + 'static>(local: *const ThreadLocal<T>) spec rows`
- `pub struct Lent<T>(*mut T)`
- `unsafe impl<T> Owns for Lent<T>`
- `impl<T> Lent<T>`
- `pub unsafe fn with<R, F: FnOnce(&T) -> R + Unconditional>(self, borrower: F) -> R`
- `pub unsafe fn lend<T: 'static>(local: *const ThreadLocal<T>) -> Result<Lent<T>, bool> spec rows`
- `unsafe impl Owns for Registered`
- `pub unsafe fn destroy_all() spec rows`

## std

### std/src/alloc.rt
- `pub use ::alloc::alloc::*`
- `pub use heap::Heap`
- `pub fn release_kept<level l>() logic l total_if`
- macro `default_allocator!`

### std/src/any.rt
- `pub use core::any::*`
- `pub fn type_name<T: Any>() -> &'static str`
- `pub fn type_name_of_val<T: Any>(_value: &T) -> &'static str`

### std/src/backtrace.rt
- `pub struct Backtrace`
- `pub enum BacktraceStatus`
- `impl Backtrace`
- `pub const fn disabled() -> Backtrace`
- `pub fn capture() -> Backtrace`
- `pub fn force_capture() -> Backtrace`
- `pub fn status(&self) -> BacktraceStatus`
- `impl Debug for Backtrace`
- `impl Display for Backtrace`

### std/src/borrow/cow.rt
- `pub trait OwnedAs<O>`
- `impl<R: IntoOwned<Owned = O>, O> OwnedAs<O> for R`
- `pub enum Cow<R: OwnedAs<O>, O>`
- `pub type CowSized<'a, T> = Cow<&'a T, T>`
- `pub type CowStr<'a> = Cow<&'a str, String>`
- `pub type CowSlice<'a, T> = Cow<&'a [T], Vec<T>>`
- `impl<R: IntoOwned<Owned = O>, O> Cow<R, O>`
- `pub fn into_owned(self) -> O` [contract]
- `pub fn to_mut(&mut self) -> &mut O where O: Drop,` [contract]
- `impl<R: IntoOwned<Owned = O>, O: Default> Default for Cow<R, O>`
- `impl<R: IntoOwned<Owned = O> + Debug, O: Debug> Debug for Cow<R, O>`
- `impl<R: IntoOwned<Owned = O> + Display, O: Display> Display for Cow<R, O>`
- `impl<T: Clone> AsRef<T> for Cow<&T, T>`
- `impl<T: Clone> Deref for Cow<&T, T>`
- `impl CowStr<'_>`
- `pub fn as_ref(&self) -> &str` [contract]
- `impl AsStr for CowStr<'_>`
- `impl DerefStr for CowStr<'_>`
- `impl<'a, 'b: 'a> ToTarget for &'a CowStr<'b>`
- `impl<'a> From<&'a str> for CowStr<'a>`
- `impl<'a> From<&'a String> for CowStr<'a>`
- `impl From<String> for CowStr<'_>`
- `impl<'a> From<CowStr<'a>> for String`
- `impl<'a> From<CowStr<'a>> for BoxStr`
- `impl PartialEq for CowStr<'_>`
- `impl Eq for CowStr<'_>`
- `impl PartialOrd for CowStr<'_>`
- `impl Ord for CowStr<'_>`
- `impl Hash for CowStr<'_>`
- `impl<'a> Add<&'a str> for CowStr<'a>`
- `impl<'a> AddAssign<&'a str> for CowStr<'a>`
- `impl<'a> Extend<CowStr<'a>> for String`
- `impl<'a> FromIterator<CowStr<'a>> for String`
- macro `collected_from!`
- `impl<'a> FromIterator<$Item> for CowStr<'_>`
- `impl<T: Clone> CowSlice<'_, T>`
- `pub fn as_ref(&self) -> &[T]` [contract]
- `impl<T: Clone> AsSlice<T> for CowSlice<'_, T>`
- `impl<T: Clone> DerefSlice for CowSlice<'_, T>`
- `impl<'a, T: Clone> From<&'a [T]> for CowSlice<'a, T>`
- `impl<'a, T: Clone> From<&'a Vec<T>> for CowSlice<'a, T>`
- `impl<T: Clone> From<Vec<T>> for CowSlice<'_, T>`
- `impl<'a, T: Clone, const N: usize> From<&'a [T`
- `impl<T: Clone> FromIterator<T> for CowSlice<'_, T>`
- `impl<'a, T: Clone> From<CowSlice<'a, T>> for BoxSlice<T>`
- `impl<'a, T: Clone> From<CowSlice<'a, T>> for Vec<T>`
- `impl<T: Clone + PartialEq> PartialEq for CowSlice<'_, T>`
- `impl<T: Clone + Eq> Eq for CowSlice<'_, T>`
- `impl<T: Clone + PartialOrd> PartialOrd for CowSlice<'_, T>`
- `impl<T: Clone + Ord> Ord for CowSlice<'_, T>`
- `impl<T: Clone + Hash> Hash for CowSlice<'_, T>`

### std/src/borrow.rt
- `pub use crate::lang::rust::borrow::`
- `pub use cow::`
- `pub trait Like<R>`
- `pub trait Reference: Copy`
- `pub trait Borrow<R: Reference>`
- `pub trait IntoOwned: Reference`
- `pub trait ToOwned`
- `impl<T: Clone> ToOwned for T`
- `impl<'a, 'q, T> Like<&'q T> for &'a T`
- `impl<'q, T> Reference for &'q T`
- `impl<T: Clone> IntoOwned for &T`
- `impl<'q, T> Borrow<&'q T> for T`
- `impl<'q, T> Borrow<&'q T> for &T`
- `impl<'q, T> Borrow<&'q T> for &mut T`
- `impl<'q, T> Borrow<&'q T> for Arc<T>`
- `impl<'q, T> Borrow<&'q T> for Box<T>`
- `impl<'q, T> Borrow<&'q T> for Rc<T>`
- `impl<'a, 'q> Like<&'q str> for &'a str`
- `impl<'q> Reference for &'q str`
- `impl IntoOwned for &str`
- `impl<'q> Borrow<&'q str> for &str`
- `impl<'q> Borrow<&'q str> for String`
- `impl<'q> Borrow<&'q str> for BoxStr`
- `impl<'q> Borrow<&'q str> for ArcStr`
- `impl<'q> Borrow<&'q str> for RcStr`
- `impl<'q> Borrow<&'q str> for CowStr<'_>`
- `impl<'a, 'q, T> Like<&'q [T]> for &'a [T]`
- `impl<'q, T> Reference for &'q [T]`
- `impl<T: Clone> IntoOwned for &[T]`
- `impl<'q, T> Borrow<&'q [T]> for &[T]`
- `impl<'q, T> Borrow<&'q [T]> for &mut [T]`
- `impl<'q, T, const N: usize> Borrow<&'q [T]> for [T`
- `impl<'q, T> Borrow<&'q [T]> for Vec<T>`
- `impl<'q, T> Borrow<&'q [T]> for BoxSlice<T>`
- `impl<'q, T> Borrow<&'q [T]> for ArcSlice<T>`
- `impl<'q, T> Borrow<&'q [T]> for RcSlice<T>`
- `impl<'q, T: Clone> Borrow<&'q [T]> for CowSlice<'_, T>`

### std/src/boxed.rt
- `pub use ::alloc::boxed::*`
- `pub trait IntoString`
- `impl String`
- `pub fn into_boxed_str(self) -> BoxStr` [contract]
- `impl IntoString for BoxStr`
- `impl Debug for BoxStr`
- `impl Display for BoxStr`
- `impl From<String> for BoxStr`
- `impl From<BoxStr> for String`
- `impl<T: Debug> Debug for BoxSlice<T>`

### std/src/collections/binary_heap/drain.rt
- `pub struct Drain<'a, T>`
- `impl<'a, T> Model for Drain<'a, T>`
- `impl<'a, T> Drain<'a, T>`
- `pub(crate) fn new(removed: Vec<T>) -> Drain<'a, T>` [contract]
- `impl<T: Debug> Debug for Drain<'_, T>`
- `impl<T> Iterator for Drain<'_, T>`
- `impl<T> FusedIterator for Drain<'_, T>`
- `impl<T> DoubleEndedIterator for Drain<'_, T>`
- `impl<T> ExactSizeIterator for Drain<'_, T>`

### std/src/collections/binary_heap/methods.rt
- `impl<T: Ord> BinaryHeap<T>`
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn reserve_exact(&mut self, additional: usize)` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `pub fn as_slice(&self) -> &[T]` [contract]
- `pub fn drain(&mut self) -> Drain<'_, T>` [contract]
- `pub fn append(&mut self, other: &mut BinaryHeap<T>)` [contract]
- `pub fn retain<F: FnMut(&T) -> bool + Unconditional + Drop>(&mut self, keep: F) where T: Drop,`
- `pub fn peek_mut(&mut self) -> Option<PeekMut<'_, T>> (top : T) → specs.binary_heap.IsFirst self.old top → specs.binary_heap.IsGreatest T-Ord.cmp self.old (Some top) }` [contract]
- `pub struct PeekMut<'a, T: Ord>(Guard<Peeked<'a, T>>)`
- `impl<'a, T: Ord> Model for PeekMut<'a, T>`
- `impl<T: Ord> Peeked<'_, T>`
- `impl<'a, T: Ord> PeekMut<'a, T>`
- `pub fn pop(this: PeekMut<'a, T>) -> T` [contract]
- `impl<level l, T: Ord + Drop<l>> Drop<l> for PeekMut<'_, T> logic l`
- `impl<level l, T: Ord> Finish<l> for Peeked<'_, T>`
- `impl<T: Ord> Deref for PeekMut<'_, T>`
- `impl<T: Ord> DerefMut for PeekMut<'_, T>`

### std/src/collections/binary_heap/sifting.rt
- `pub(crate) fn raise<T, O: Order<T>>(elements: &mut [T], place: usize, order: &mut O) specs.sorting.Under O-Order.goes_by order λ cmp. specs.binary_heap.Raises cmp place elements.old elements.new }` [contract]
- `pub(crate) fn lower_root<T, O: Order<T>>(elements: &mut [T], order: &mut O) -> usize specs.sorting.Under O-Order.goes_by order λ cmp. specs.binary_heap.Lowers cmp result elements.old elements.new }` [contract]
- `pub(crate) fn sink<T, O: Order<T>>(elements: &mut [T], place: usize, order: &mut O)` [contract]
- `pub(crate) fn is_cheaper_to_rebuild(start: usize, len: usize) -> bool` [contract]

### std/src/collections/binary_heap.rt
- `pub(crate) mod sifting`
- `pub use drain::Drain`
- `pub use methods::PeekMut`
- `pub type Iter<'a, T> = slice::Iter<'a, T>`
- `pub type IntoIter<T> = vec::IntoIter<T>`
- `pub struct BinaryHeap<T: Ord>`
- `impl<T: Ord> Model for BinaryHeap<T>`
- `unsafe impl<#[may_dangle] T: Drop + Ord> Drop for BinaryHeap<T>`
- `impl<T: Ord> BinaryHeap<T>`
- `pub const fn new() -> BinaryHeap<T>` [contract]
- `pub fn with_capacity(capacity: usize) -> BinaryHeap<T>` [contract]
- `pub fn into_sorted_vec(self) -> Vec<T>` [contract]
- `pub fn clear(&mut self) where T: Drop,` [contract]
- `pub fn push(&mut self, value: T)` [contract]
- `pub fn pop(&mut self) -> Option<T>` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn peek(&self) -> Option<&T> specs.binary_heap.IsGreatest T-Ord.cmp self.now (elim result [ Some top ↦ Some top.now | None ↦ None ]) }` [contract]
- `pub fn iter(&self) -> Iter<'_, T>` [contract]
- `pub fn into_vec(self) -> Vec<T>` [contract]
- `impl<T: Ord> IntoIterator for BinaryHeap<T>`
- `impl<'a, T: Ord> IntoIterator for &'a BinaryHeap<T>`
- `impl<T: Ord + Debug> Debug for BinaryHeap<T>`
- `impl<T: Ord + Clone + ExactClone> Clone for BinaryHeap<T>`
- `impl<T: Ord> Default for BinaryHeap<T>`
- `impl<'a, T: Ord + Copy + 'a> Extend<&'a T> for BinaryHeap<T>`
- `impl<T: Ord + Drop> Extend<T> for BinaryHeap<T>`
- `impl<T: Ord> FromIterator<T> for BinaryHeap<T>`
- `impl<T: Ord + Drop, const N: usize> From<[T`
- `impl<T: Ord> From<Vec<T>> for BinaryHeap<T>`
- `impl<T: Ord> From<BinaryHeap<T>> for Vec<T>`
- `pub(crate) fn push_each<T, I: Iterator<Item = T> + Drop>(elements: &mut Vec<T>, items: I)` [contract]

### std/src/collections/btree_map/block.rt
- `pub(super) struct Block<K, V>`
- `unsafe impl<K, V> Owns for Block<K, V>`
- `unsafe impl<K: Send, V: Send> Send for Block<K, V>`
- `unsafe impl<K: Sync, V: Sync> Sync for Block<K, V>`
- `unsafe impl<#[may_dangle] K, #[may_dangle] V> Drop for Block<K, V>`
- `impl<#[may_dangle] K, #[may_dangle] V> Block<K, V>`
- `pub(super) const fn empty() -> Block<K, V>` [contract]
- `pub(super) fn new(capacity: usize) -> Block<K, V>` [contract]
- `pub(super) fn try_new(capacity: usize) -> (Block<K, V>, bool)` [contract]
- `pub(super) fn free(self, start: usize, capacity: usize)` [contract]
- `pub(super) fn move_start(&mut self, from: usize, to: usize)` [contract]
- `pub(super) fn shortcut(&self, start: usize, capacity: usize) -> usize` [contract]
- `pub(super) fn slots_mut( &mut self, start: usize, capacity: usize, ) -> (&mut [Slot<K>], &mut [Slot<V>])` [contract]
- `pub(super) fn slots_mut_by( &mut self, start: usize, capacity: usize, shortcut: usize, ) -> (&mut [Slot<K>], &mut [Slot<V>])` [contract]
- `impl<K, V> Block<K, V>`
- `pub(super) fn slots( &self, start: usize, capacity: usize, shortcut: usize, ) -> (&[Slot<K>], &[Slot<V>])` [contract]

### std/src/collections/btree_map/building.rt
- `pub(super) const LONG: usize = 2 * LEAST`
- `impl<K: Ord + Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn from_entries(mut entries: Vec<(K, V)>) -> RawMap<K, V>` [contract]
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn from_unsorted<O: Order<K>>(mut entries: Vec<(K, V)>, order: O) -> RawMap<K, V>`
- `pub(crate) fn from_rising<O: Order<K>>(mut entries: Vec<(K, V)>, order: O) -> RawMap<K, V>`
- `pub(crate) fn from_few<O: Order<K>, const N: usize>( mut entries: [(K, V)`
- `pub(super) fn push_leaf(&mut self, before: (K, V), leaf: Row<K, V>)` [contract]
- `impl<K: Drop, V: Drop> Node<K, V>`
- `pub(super) struct Builder<K, V>`
- `impl<K, V> Model for Builder<K, V>`
- `impl<K: Drop, V: Drop> Builder<K, V>`
- `pub(super) fn new(expected: usize) -> Self` [contract]
- `pub(super) fn merge<O: Order<K>>( &mut self, old: &mut Taking<K, V>, new: &mut Taking<K, V>, order: O, ) (cmp : _) → Compares O-Order.gives cmp → Advances cmp (built self.old) (built self.new) old new }` [contract]
- `pub(super) fn append(&mut self, mut run: Row<K, V>)` [contract]
- `pub(super) fn finish(self) -> RawMap<K, V>` [contract]

### std/src/collections/btree_map/by_key.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn get_by<S: Sought<K>>(&self, sought: S) -> Option<(&K, &V)> (cmp : _) (query : _) → Searches (S-Sought.gives sought) cmp query → IsValid cmp self.now → IsLookup query self.now.entries result }` [contract]
- `pub(crate) fn get_mut_by<S: Sought<K>>(&mut self, sought: S) -> Option<&mut V> (cmp : _) (query : _) → Searches (S-Sought.gives sought) cmp query → IsValid cmp self.old → Lends cmp self.old self.new query result }` [contract]
- `pub(super) fn hold_by<S: Sought<K>>( &mut self, sought: S, position: &mut Position, ) -> Option<Held<'_, K, V>> (cmp : _) (query : _) → Searches (S-Sought.gives sought) cmp query → IsValid cmp self.old → IsValid cmp self.new × Locates query self.old self.new position.new.field-0 result }` [contract]
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn insert_by<O: Order<K>>(&mut self, key: K, value: V, order: O) -> Option<V> (cmp : _) → Searches (λ stored. O-Order.gives (record` [contract]
- `pub(crate) fn replace_by<O: Order<K>>(&mut self, key: K, value: V, order: O) -> Option<K> (cmp : _) → Searches (λ stored. O-Order.gives (record` [contract]
- `pub(crate) fn remove_by<S: Sought<K>>(&mut self, sought: S) -> Option<(K, V)> (cmp : _) (query : _) → Searches (S-Sought.gives sought) cmp query → IsValid cmp self.old → (key_of result ≡ lookup_key query self.old.entries) × (value_of result ≡ lookup query self.old.entries) × Alters cmp self.old self.new query None None }` [contract]
- `pub(super) fn find_mut<'a, K, V, S: Sought<K>>( root: &'a mut Node<K, V>, trend: Trend, total: usize, sought: S, ) -> (&'a mut Row<K, V>, Result<usize, usize>, Position, bool) (cmp : _) (query : _) → Searches (S-Sought.gives sought) cmp query → Ascends cmp root.old.all → IsRight query root.old result.0.old result.1 result.2.field-0 × AltersAt query root result.0 result.1 result.3 }` [contract]

### std/src/collections/btree_map/by_position.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn first_gap(&self) -> Position` [contract]
- `pub(crate) fn last_gap(&self) -> Position` [contract]
- `pub(super) fn hold_at(&mut self, position: Position) -> Option<Held<'_, K, V>>` [contract]
- `pub(crate) fn insert_at(&mut self, gap: Position, entry: (K, V)) -> Position self.new.entries ≡ specs.nodes.inserted_at self.old.entries (self.old.rank gap.field-0) entry } specs.raw_tree.IsAt self.new result.field-0 (min (self.old.rank gap.field-0) (length self.old.entries)) } (cmp : _) → specs.cmp.IsTotalOrder cmp → specs.raw_tree.IsValid cmp self.old → specs.raw_tree.IsGap (cmp entry.0) self.old gap.field-0 → specs.raw_tree.IsValid cmp self.new }` [contract]
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn remove_at(&mut self, position: Position) -> (K, V) (index : ℕ) → specs.raw_tree.IsAt self.old position.field-0 index → specs.entries.TakesAt self.old.entries self.new.entries index result } panics_only_if` [contract]
- `pub(crate) fn split_off_at(&mut self, gap: Position) -> RawMap<K, V>` [contract]
- `pub(crate) fn keep_if<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>( &mut self, mut keep: F, ) (after : F) × specs.sifting.Sifts F-FnMut.post keep self.old.entries self.new.entries after × F-Drop.dropped after }` [contract]

### std/src/collections/btree_map/cloning.rt
- `impl<K: Clone, V: Clone> RawMap<K, V>`
- `pub(crate) fn duplicate(&self) -> RawMap<K, V>` [contract]

### std/src/collections/btree_map/edges.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn boundary_by<Q: Copy, F>(&self, key: Q, is_after: bool, compare: &F) -> Position where F: Fn(Q, &K) -> Ordering + Unconditional, (cmp : _) (query : _) → Seeks (F-Fn.post compare.now) key cmp query → IsValid cmp self.now → IsBoundary (beside is_after query) self.now result.field-0 }` [contract]
- `pub(super) fn entries_in<'k, E, F>( &self, start: Bound<&'k E>, end: Bound<&'k E>, compare: &F, ) -> Entries<'_, K, V> where F: Fn(&'k E, &K) -> Ordering + Unconditional, (cmp : _) (key_of : _) → Orders (F-Fn.post compare.now) cmp key_of → IsValid cmp self.now → result ≡ in_range cmp self.now.entries (at_key key_of start) (at_key key_of end) }` [contract]
- `pub(super) fn end_run(&self, is_first: bool) -> (Run<'_, K, V>, Position)` [contract]

### std/src/collections/btree_map/editing.rt
- `impl<K, V> Node<K, V>`
- `pub(super) fn hold_at(&mut self, position: Position) -> Option<Held<'_, K, V>> (levels index : ℕ) → specs.places.IsAt levels (shape_of self.old) position.field-0 index → (it : _) × (result ≡ Some it) × specs.raw_tree.IsHeldAt self.old.all self.new.all index it }` [contract]
- `pub(super) fn remove_at(&mut self, position: Position) -> (K, V) where K: Drop, V: Drop, (levels index : ℕ) → specs.places.IsAt levels (shape_of self.old) position.field-0 index → specs.entries.TakesAt self.old.all self.new.all index result } panics_only_if` [contract]
- `impl<K, V> Node<K, V>`
- `pub(super) fn insert_at(&mut self, gap: Position, entry: (K, V)) -> Position (height : ℕ) → height ≤ 9 → self.old.entry_count ≤ 63 → IsBalanced height (shape_of self.old) → specs.places.IsPlaced height (shape_of self.new) result.field-0 (min (self.old.rank gap.field-0) (length self.old.all)) }` [contract]
- `pub(super) fn count(&self) -> usize` [contract]
- `pub(super) const SLACK: usize = 4`
- `pub(super) fn cut_for(newest: Position) -> usize` [contract]
- `pub(super) fn after_split(index: usize, kept: usize, position: Position) -> Position` [contract]
- `impl<K: Drop, V: Drop> Node<K, V>`
- `pub(super) fn pop_first(&mut self) -> Option<(K, V)>` [contract]
- `pub(super) fn split_off(&mut self, gap: Position) -> Node<K, V>` [contract]
- `pub(super) fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional>( &mut self, keep: &mut F, ) -> usize` [contract]
- `pub(super) fn shrink_all(&mut self)` [contract]

### std/src/collections/btree_map/entry.rt
- `pub enum Entry<'a, K: Ord, V>`
- `impl<'a, K: Ord, V> Model for Entry<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K: Ord + Drop<m>, #[may_dangle] V> Drop<m> for Entry<'a, K, V>`
- `pub struct OccupiedEntry<'a, K: Ord, V>`
- `impl<'a, K: Ord, V> Model for OccupiedEntry<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K: Ord, #[may_dangle] V> Drop<m> for OccupiedEntry<'a, K, V>`
- `pub struct VacantEntry<'a, K: Ord, V>`
- `impl<'a, K: Ord, V> Model for VacantEntry<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K: Ord + Drop<m>, #[may_dangle] V> Drop<m> for VacantEntry<'a, K, V>`
- `impl<K: Ord, V> Sorted<K, V>`
- `pub(super) fn end_entry(&mut self, is_first: bool) -> Option<OccupiedEntry<'_, K, V>>` [contract]
- `pub(super) fn entry(&mut self, key: K) -> Entry<'_, K, V> where K: Drop,` [contract]
- `impl<'a, K: Ord, V> Entry<'a, K, V>`
- `pub fn or_insert(self, value: V) -> &'a mut V where V: Drop, (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Gives K-Ord.cmp key (λ it. it ≡ value) (specs.entries.map_of self) result }` [contract]
- `pub fn or_insert_with<F: FnOnce() -> V + Unconditional + Drop>(self, make: F) -> &'a mut V (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Gives K-Ord.cmp key (F-FnOnce.post make tt) (specs.entries.map_of self) result }` [contract]
- `pub fn key(&self) -> &K` [contract]
- `pub fn or_insert_with_key<F: FnOnce(&K) -> V + Unconditional + Drop>(self, make: F) -> &'a mut V (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Gives K-Ord.cmp key (F-FnOnce.post make (record` [contract]
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V> where V: Drop, (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Holds K-Ord.cmp key value (specs.entries.map_of self) result }` [contract]
- `pub fn or_default(self) -> &'a mut V where V: Default, (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Gives K-Ord.cmp key V-Default.is_default (specs.entries.map_of self) result }` [contract]
- `pub fn and_modify<F: FnOnce(&mut V) + Unconditional + Drop>(self, modify: F) -> Self (key : K) → specs.entries.IsFor K-Ord.cmp key self → specs.entries.Modifies K-Ord.cmp key (F-FnOnce.post modify) self result }` [contract]
- `impl<'a, K: Ord, V> OccupiedEntry<'a, K, V>`
- `pub fn key(&self) -> &K (value : V) × (specs.btree.get_elem? (specs.btree.entries self.now.map.old) self.now.index ≡ Some (result.now, value)) }` [contract]
- `pub fn get(&self) -> &V (key : K) × (specs.btree.get_elem? (specs.btree.entries self.now.map.old) self.now.index ≡ Some (key, result.now)) } (key : K) → specs.entries.IsOf K-Ord.cmp key self.now → specs.btree.lookup (K-Ord.cmp key) (specs.btree.entries self.now.map.old) ≡ Some result.now }` [contract]
- `pub fn get_mut(&mut self) -> &mut V specs.entries.LendsAt (specs.btree.entries self.old.map.old) (specs.btree.entries self.new.map.old) self.old.index result × (self.new.index ≡ self.old.index) × (self.new.map.new ≡ self.old.map.new) } (key : K) → specs.entries.IsOf K-Ord.cmp key self.old → specs.entries.Changes K-Ord.cmp key self.old self.new result.old result.new }` [contract]
- `pub fn into_mut(self) -> &'a mut V specs.entries.LendsAt (specs.btree.entries self.map.old) (specs.btree.entries self.map.new) self.index result } (key : K) → specs.entries.IsOf K-Ord.cmp key self → specs.btree.Lends K-Ord.cmp self.map.old self.map.new (K-Ord.cmp key) (Some result) }` [contract]
- `pub fn insert(&mut self, value: V) -> V specs.entries.Replaces (specs.btree.entries self.old.map.old) (specs.btree.entries self.new.map.old) self.old.index result value × (self.new.index ≡ self.old.index) × (self.new.map.new ≡ self.old.map.new) } (key : K) → specs.entries.IsOf K-Ord.cmp key self.old → specs.entries.Changes K-Ord.cmp key self.old self.new result value }` [contract]
- `pub fn remove(self) -> V where K: Drop, V: Drop, (key : K) × specs.entries.TakesAt (specs.btree.entries self.map.old) (specs.btree.entries self.map.new) self.index (key, result) } (key : K) → specs.entries.IsOf K-Ord.cmp key self → (specs.btree.lookup (K-Ord.cmp key) (specs.btree.entries self.map.old) ≡ Some result) × specs.btree.Alters K-Ord.cmp self.map.old self.map.new (K-Ord.cmp key) None None }` [contract]
- `pub fn remove_entry(self) -> (K, V) where K: Drop, V: Drop, specs.entries.TakesAt (specs.btree.entries self.map.old) (specs.btree.entries self.map.new) self.index result } (key : K) → specs.entries.IsOf K-Ord.cmp key self → (specs.btree.lookup (K-Ord.cmp key) (specs.btree.entries self.map.old) ≡ Some result.1) × specs.btree.Alters K-Ord.cmp self.map.old self.map.new (K-Ord.cmp key) None None }` [contract]
- `impl<'a, K: Ord, V> VacantEntry<'a, K, V>`
- `pub fn key(&self) -> &K` [contract]
- `pub fn into_key(self) -> K` [contract]
- `pub fn insert(self, value: V) -> &'a mut V` [contract]
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V>` [contract]

### std/src/collections/btree_map/equality.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn equals_by<F>(&self, other: &Self, are_equal: &F) -> bool where F: Fn(&K, &K, &V, &V) -> bool + Unconditional, (eq : _) → Equates (F-Fn.post are_equal.now) eq → result ≡ list_eq eq self.now.entries other.now.entries }` [contract]

### std/src/collections/btree_map/extracting.rt
- `pub(crate) struct Untested`
- `impl Untested`
- `pub(crate) fn is_closed(self) -> bool` [contract]
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn remove_next<F>(&mut self, rest: &mut Untested, test: &mut F) -> Option<(K, V)> where F: FnMut(&K, &mut V) -> bool + Unconditional, Removes F-FnMut.post self.old self.new (rest.old.start.field-0, rest.old.end.field-0) (rest.new.start.field-0, rest.new.end.field-0) test.old result test.new }` [contract]
- `impl<K: Ord + Drop, V: Drop> BTreeMap<K, V>`
- `pub fn extract_if<F, R>(&mut self, range: R, test: F) -> ExtractIf<'_, K, V, R, F> where F: FnMut(&K, &mut V) -> bool + Unconditional, R: RangeBounds<K> + Drop,` [contract]
- `impl<K: Ord + Drop, V: Drop> Sorted<K, V>`
- `pub(crate) fn remove_next<R, F>( &mut self, range: &R, rest: &mut Untested, test: &mut F, ) -> Option<(K, V)> where R: RangeBounds<K>, F: FnMut(&K, &mut V) -> bool + Unconditional, (last : _) → Extracts K-Ord.cmp R-RangeBounds.ends_at F-FnMut.post (extracting self.old last rest.old.start.field-0 rest.old.end.field-0 range.now test.old) result (extracting self.new last rest.new.start.field-0 rest.new.end.field-0 range.now test.new) }` [contract]
- `pub struct ExtractIf<'a, K: Ord, V, R: RangeBounds<K>, F>`
- `impl<'a, K: Ord, V, R: RangeBounds<K>, F> Model for ExtractIf<'a, K, V, R, F>`
- `unsafe impl< #[may_dangle] 'a, #[may_dangle] K: Ord, #[may_dangle] V, #[may_dangle] R: RangeBounds<K> + Drop, #[may_dangle] F: Drop, > Drop for ExtractIf<'a, K, V, R, F>`
- `impl<K: Ord + Drop, V: Drop, R, F> Iterator for ExtractIf<'_, K, V, R, F> where R: RangeBounds<K>, F: FnMut(&K, &mut V) -> bool + Unconditional,`

### std/src/collections/btree_map/fallible.rt
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(super) fn try_put_by<O: Order<K>>( &mut self, key: K, value: V, order: O, ) -> Result<Option<V>, (K, V)> (old : _) → result ≡ Ok old → (cmp : _) → Searches (λ stored. O-Order.gives (record` [contract]
- `impl<K, V> Node<K, V>`
- `impl<K: Drop, V: Drop> Node<K, V>`

### std/src/collections/btree_map/iter.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn iter(&self) -> Iter<'_, K, V>` [contract]
- `pub(crate) fn iter_mut(&mut self) -> IterMut<'_, K, V>` [contract]
- `pub(crate) fn keys(&self) -> Keys<'_, K, V>` [contract]
- `pub(crate) fn values(&self) -> Values<'_, K, V>` [contract]
- `pub(crate) fn values_mut(&mut self) -> ValuesMut<'_, K, V>` [contract]
- `pub(crate) fn into_keys(self) -> Firsts<IntoIter<K, V>>` [contract]
- `pub(crate) fn into_values(self) -> Seconds<IntoIter<K, V>>` [contract]
- `pub(crate) fn into_iter(self) -> IntoIter<K, V>` [contract]
- `pub(crate) fn range_by<'k, E, F>( &self, start: Bound<&'k E>, end: Bound<&'k E>, compare: &F, ) -> Range<'_, K, V> where F: Fn(&'k E, &K) -> Ordering + Unconditional, (cmp : _) (key_of : _) → Orders (F-Fn.post compare.now) cmp key_of → specs.raw_tree.IsValid cmp self.now → result ≡ in_range cmp self.now.entries (at_key key_of start) (at_key key_of end) }` [contract]
- `pub(crate) fn range_mut_between(&mut self, start: Position, end: Position) -> RangeMut<'_, K, V> specs.slice.LendsBetween (lent self) (place self.old start.field-0) (place self.old end.field-0) result.rest }` [contract]
- `pub struct Range<'a, K, V>`
- `impl<'a, K, V> Model for Range<'a, K, V>`
- `impl<'a, K, V> Iterator for Range<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for Range<'a, K, V>`
- `impl<'a, K, V> FusedIterator for Range<'a, K, V>`
- `impl<'a, K, V> Clone for Range<'a, K, V>`
- `pub struct Iter<'a, K, V>`
- `pub struct Keys<'a, K, V>`
- `pub struct Values<'a, K, V>`
- `impl<'a, K, V> Model for Iter<'a, K, V>`
- `impl<'a, K, V> Model for Keys<'a, K, V>`
- `impl<'a, K, V> Model for Values<'a, K, V>`
- macro `shares!`
- `impl<'a, K, V> Iterator for $Name<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for $Name<'a, K, V>`
- `impl<'a, K, V> FusedIterator for $Name<'a, K, V>`
- `impl<K, V> ExactSizeIterator for $Name<'_, K, V>`
- `impl<'a, K, V> Clone for $Name<'a, K, V>`
- `pub struct RangeMut<'a, K, V>`
- `impl<'a, K, V> Model for RangeMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] K, #[may_dangle] V> Drop for RangeMut<'a, K, V>`
- `impl<'a, K, V> Iterator for RangeMut<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for RangeMut<'a, K, V>`
- `impl<'a, K, V> FusedIterator for RangeMut<'a, K, V>`
- `pub struct IterMut<'a, K, V>`
- `impl<'a, K, V> Model for IterMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] K, #[may_dangle] V> Drop for IterMut<'a, K, V>`
- `impl<'a, K, V> Iterator for IterMut<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for IterMut<'a, K, V>`
- `impl<'a, K, V> FusedIterator for IterMut<'a, K, V>`
- `impl<K, V> ExactSizeIterator for IterMut<'_, K, V>`
- `pub struct ValuesMut<'a, K, V>(pub(super) IterMut<'a, K, V>)`
- `impl<'a, K, V> Model for ValuesMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] K, #[may_dangle] V> Drop for ValuesMut<'a, K, V>`
- `impl<'a, K, V> Iterator for ValuesMut<'a, K, V>`
- `impl<'a, K, V> DoubleEndedIterator for ValuesMut<'a, K, V>`
- `impl<'a, K, V> FusedIterator for ValuesMut<'a, K, V>`
- `impl<K, V> ExactSizeIterator for ValuesMut<'_, K, V>`
- macro `shows!`
- `impl<K, V> Debug for $Name<'_, K, V> where $($Shown: Debug,)*`

### std/src/collections/btree_map/key_range.rt
- `pub trait KeyRange<K>`
- `pub struct Ends<'a, K>`
- `impl<'a, K> Model for Ends<'a, K>`
- `impl<K> KeyRange<K> for Range<K>`
- `impl<K> KeyRange<K> for RangeInclusive<K>`
- `impl<K> KeyRange<K> for RangeFrom<K>`
- `impl<K> KeyRange<K> for RangeTo<K>`
- `impl<K> KeyRange<K> for RangeToInclusive<K>`
- `impl<K> KeyRange<K> for RangeFull`
- `impl<K, E: End<K>> KeyRange<K> for (Bound<E>, Bound<E>)`
- `pub trait End<K>`
- `impl<K> End<K> for K`
- `impl<K> End<K> for &K`
- `impl<K: Ord, V> RawMap<K, V>`
- `pub(super) fn range<R: KeyRange<K>>(&self, range: &R) -> super::Range<'_, K, V> IsValid K-Ord.cmp self.now → result ≡ in_range K-Ord.cmp self.now.entries (R-KeyRange.start range.now) (R-KeyRange.end range.now) } panics_only_if` [contract]
- `pub(super) fn gaps_of<R: KeyRange<K>>(&self, range: &R) -> (Position, Position) IsValid K-Ord.cmp self.now → (place self.now result.0.field-0 ≡ start_in K-Ord.cmp self.now.entries (R-KeyRange.start range.now)) × (place self.now result.1.field-0 ≡ end_in K-Ord.cmp self.now.entries (R-KeyRange.end range.now)) } panics_only_if` [contract]
- `pub(super) fn boundary(&self, key: &K, is_after: bool) -> Position IsValid K-Ord.cmp self.now → place self.now result.field-0 ≡ count_below (beside is_after (K-Ord.cmp key.now)) self.now.entries }` [contract]
- `pub(crate) fn start_at(&self, start: Bound<&K>) -> Position IsValid K-Ord.cmp self.now → place self.now result.field-0 ≡ start_in K-Ord.cmp self.now.entries (read start) }` [contract]
- `pub(crate) fn end_at(&self, end: Bound<&K>) -> Position IsValid K-Ord.cmp self.now → place self.now result.field-0 ≡ end_in K-Ord.cmp self.now.entries (read end) }` [contract]
- `pub(super) fn untested_after(&self, key: &K, end: Bound<&K>) -> Untested IsValid K-Ord.cmp self.now → place self.now result.start.field-0 ≡ count_below (beside true (K-Ord.cmp key.now)) self.now.entries } IsValid K-Ord.cmp self.now → place self.now result.end.field-0 ≡ end_in K-Ord.cmp self.now.entries (read end) }` [contract]

### std/src/collections/btree_map/leaves.rt
- `pub(crate) const FIRST: bool = true`
- `pub(crate) const LAST: bool = false`
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn first_key_value(&self) -> Option<(&K, &V)> elim result [ Some it ↦ Some (it.0.now, it.1.now) | None ↦ None ] ≡ specs.btree.get_elem? self.now.entries 0 }` [contract]
- `pub(crate) fn last_key_value(&self) -> Option<(&K, &V)> elim result [ Some it ↦ Some (it.0.now, it.1.now) | None ↦ None ] ≡ specs.btree.get_elem? self.now.entries (length self.now.entries - 1) }` [contract]
- `pub(super) fn hold_end(&mut self, is_first: bool) -> Option<Held<'_, K, V>>` [contract]
- `pub(crate) fn only_leaf(&self) -> Option<&Row<K, V>>` [contract]
- `pub(super) fn insert_and_lend(&mut self, gap: Position, key: K, value: V) -> &mut V self.new.entries ≡ inserted_at self.old.entries (self.old.rank gap.field-0) (key, result.new) } (cmp : _) → specs.cmp.IsTotalOrder cmp → IsValid cmp self.old → IsGap (cmp key) self.old gap.field-0 → IsValid cmp self.new }` [contract]
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn pop_first(&mut self) -> Option<(K, V)>` [contract]
- `pub(crate) fn pop_last(&mut self) -> Option<(K, V)>` [contract]
- `impl<K, V> Node<K, V>`
- `pub(super) fn least_in_leaf(&self) -> usize` [contract]
- `pub(super) fn end_index<K, V>(entries: &Row<K, V>, is_first: bool) -> usize` [contract]

### std/src/collections/btree_map/lending.rt
- `pub(super) struct EntriesMut<'a, K, V>`
- `unsafe impl<'a, K, V> Owns for EntriesMut<'a, K, V>`
- `unsafe impl<K: Send, V: Send> Send for EntriesMut<'_, K, V>`
- `unsafe impl<K: Sync, V: Sync> Sync for EntriesMut<'_, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K, #[may_dangle] V> Drop<m> for EntriesMut< 'a, K, V, >`
- `impl<'a, K, V> EntriesMut<'a, K, V>`
- `pub(super) fn new(map: &'a mut RawMap<K, V>) -> Self` [contract]
- `pub(super) fn between(map: &'a mut RawMap<K, V>, start: Position, end: Position) -> Self specs.slice.LendsBetween (lent map) (place map.old start.field-0) (place map.old end.field-0) result }` [contract]
- `pub(super) fn next(&mut self) -> Option<(&'a K, &'a mut V)>` [contract]
- `pub(super) fn next_back(&mut self) -> Option<(&'a K, &'a mut V)>` [contract]
- `unsafe impl Owns for Address`
- `unsafe impl Send for Address`
- `unsafe impl Sync for Address`

### std/src/collections/btree_map/merging.rt
- `impl<K: Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn append_by<O: Order<K>>(&mut self, other: &mut RawMap<K, V>, order: O) (cmp : _) → Compares O-Order.gives cmp → IsValid cmp other.old → Inserts cmp self.old self.new other.old.entries }` [contract]
- `impl<K, V> Model for Source<K, V>`
- `impl<K: Drop, V: Drop> Source<K, V>`

### std/src/collections/btree_map/methods.rt
- `pub(super) enum Place`
- `impl Model for Place`
- `impl<K, V> RawMap<K, V>`
- `pub(super) fn remove_from(&mut self, place: Place) -> (K, V) where K: Drop, V: Drop, specs.raw_tree.IsPlace self.old place → specs.entries.TakesAt self.old.entries self.new.entries (specs.raw_tree.index_of self.old place) result } panics_only_if` [contract]
- `impl<K: Ord, V> RawMap<K, V>`
- `pub(crate) fn get_key_value<Q: OrdQuery>(&self, key: Q) -> Option<(&K, &V)> where K: OrdKey<Q>, specs.raw_tree.IsValid K-Ord.cmp self.now → elim result [ Some it ↦ Some it.0.now | None ↦ None ] ≡ specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.now.entries } specs.raw_tree.IsValid K-Ord.cmp self.now → elim result [ Some it ↦ Some it.1.now | None ↦ None ] ≡ specs.btree.lookup (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.now.entries }` [contract]
- `impl<K: Ord + Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn remove_entry<Q: OrdQuery>(&mut self, key: Q) -> Option<(K, V)> where K: OrdKey<Q>, specs.raw_tree.IsValid K-Ord.cmp self.old → specs.nodes.key_of result ≡ specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.old.entries } let query = specs.against Q-Ord.cmp K-Borrow.borrowed key in specs.raw_tree.IsValid K-Ord.cmp self.old → specs.raw_tree.Alters K-Ord.cmp self.old self.new query None None × (specs.nodes.value_of result ≡ specs.btree.lookup query self.old.entries) }` [contract]
- `pub(crate) fn split_off<Q: OrdQuery>(&mut self, key: Q) -> RawMap<K, V> where K: OrdKey<Q>, let query = specs.against Q-Ord.cmp K-Borrow.borrowed key in specs.raw_tree.IsValid K-Ord.cmp self.old → (self.new.entries ≡ specs.key_ranges.below query self.old.entries) × (result.entries ≡ specs.key_ranges.not_below query self.old.entries) }` [contract]

### std/src/collections/btree_map/node.rt
- `pub(crate) const MOST: usize = 63`
- `pub(super) const LEAST: usize = 15`
- `pub(super) const HALF: usize = 32`
- `pub(super) struct Node<K, V>`
- `impl<K, V> Model for Node<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for Node<K, V>`
- `impl<K, V> Node<K, V>`
- `pub(super) const fn new() -> Node<K, V>` [contract]
- `pub(super) fn is_too_full(&self) -> bool` [contract]
- `pub(super) fn split(&mut self, most: usize, kept: usize) -> Option<((K, V), Node<K, V>)>` [contract]
- `pub(super) fn split_child(&mut self, index: usize, most: usize, kept: usize) -> bool result ≡ false → (shape_of self.new ≡ shape_of self.old) × HasAtMost index most (shape_of self.old) }` [contract]
- `pub(super) fn grow(&mut self, kept: usize)` [contract]
- `pub(super) fn add_level(&mut self, middle: (K, V), upper: Node<K, V>)` [contract]
- `impl<K: Drop, V: Drop> Node<K, V>`
- `pub(super) fn refill(&mut self, index: usize) -> usize` [contract]
- `pub(super) fn mend(&mut self, index: usize)` [contract]
- `pub(super) fn is_sparse(&self, index: usize) -> bool` [contract]
- `pub(super) fn shrink(&mut self) -> bool` [contract]
- `pub(super) fn pop_last(&mut self) -> Option<(K, V)>` [contract]
- `impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Node<K, V>`
- `pub(super) fn clear(&mut self) total_if` [contract]
- `pub(super) fn take_own<K: Drop, V: Drop>( entries: &mut Row<K, V>, children: &mut Vec<Node<K, V>>, index: usize, ) -> (K, V) specs.nodes.in_order entries.new children.new ≡ specs.nodes.replacing index None entries.old children.old } Dents index (shape_of (specs.nodes.node entries.old children.old)) (shape_of (specs.nodes.node entries.new children.new)) }` [contract]
- `pub(super) fn room_after(kept: usize) -> usize` [contract]

### std/src/collections/btree_map/position.rt
- `pub(crate) struct Position(pub(super) u64)`
- `impl Position`
- `pub(super) fn first() -> Position` [contract]
- `pub(crate) fn last() -> Position` [contract]
- `pub(crate) fn is_last(self) -> bool` [contract]
- `pub(super) fn before(self) -> Position` [contract]
- `pub(super) fn after(self) -> Position` [contract]
- `pub(super) fn split(self) -> (usize, Position)` [contract]
- `pub(super) fn join(digit: usize, rest: Position) -> Position` [contract]
- `pub(super) struct Path`
- `impl Path`
- `pub(super) fn root() -> Path` [contract]
- `pub(super) fn is_longest(self) -> bool` [contract]
- `pub(super) fn after(self, count: usize) -> Position self.shift ≤ 57 → count < 64 → result.field-0 ≡ specs.nodes.with_digit self.digits self.shift count }` [contract]
- `pub(super) fn first(self) -> Position` [contract]
- `pub(super) fn last(self) -> Position` [contract]
- `pub(super) fn digit_of(self, gap: Position) -> u64` [contract]
- `pub(super) fn index_of(self, gap: Position, count: usize) -> usize` [contract]
- `pub(super) fn to_child(self, index: usize) -> Path self.shift ≤ 57 → index < 64 → result.digits ≡ specs.nodes.with_digit self.digits self.shift index }` [contract]
- `impl<K, V> Node<K, V>`
- `pub(super) fn child(&self, path: Path, index: usize) -> Option<(&Node<K, V>, Path)> (below : _) → result ≡ Some below → (below.1.shift + 6 ≡ path.shift) × (specs.vec.get_elem? self.now.below index ≡ Some (shape_of below.0.now)) }` [contract]
- `pub(super) fn first_leaf(&self) -> (&Node<K, V>, Path)` [contract]

### std/src/collections/btree_map/ranges.rt
- `pub(super) struct Entries<'a, K, V>`
- `impl<'a, K, V> Model for Entries<'a, K, V>`
- `impl<'a, K, V> Entries<'a, K, V>`
- `pub(super) fn new(map: &'a RawMap<K, V>) -> Self` [contract]
- `pub(super) fn between(map: &'a RawMap<K, V>, start: Position, end: Position) -> Self` [contract]
- `pub(super) fn of_parts( front: Run<'a, K, V>, map: &'a RawMap<K, V>, start: Position, end: Position, back: Run<'a, K, V>, ) -> Self` [contract]
- `pub(super) fn next(&mut self) -> Option<(&'a K, &'a V)>` [contract]
- `pub(super) fn next_back(&mut self) -> Option<(&'a K, &'a V)>` [contract]
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn first_keys(&self) -> (&[K], Position)` [contract]
- `pub(crate) fn next_keys(&self, gap: Position) -> (&[K], Position)` [contract]
- `pub(super) fn refilled<'a>( &'a self, mut run: Run<'a, K, V>, mut gap: Position, ) -> (Run<'a, K, V>, Position)` [contract]
- `impl<K: Ord, V> RawMap<K, V>`
- `pub(crate) fn is_valid(&self) -> bool let is_valid = specs.raw_tree.IsValid K-Ord.cmp self.now in (result ≡ true → is_valid) × (is_valid → result ≡ true) }` [contract]

### std/src/collections/btree_map/raw.rt
- `pub(crate) struct RawMap<K, V>`
- `impl<K, V> Model for RawMap<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for RawMap<K, V>`
- `impl<K, V> RawMap<K, V>`
- `pub(crate) const fn new() -> RawMap<K, V>` [contract]
- `pub(crate) fn destroy_empty(self)` [contract]
- `pub(crate) fn len(&self) -> usize (cmp : _) → specs.raw_tree.IsValid cmp self.now → result ≡ length self.now.entries }` [contract]
- `pub(crate) fn is_empty(&self) -> bool` [contract]
- `pub(crate) fn clear(&mut self) where K: Drop, V: Drop,` [contract]
- `pub(crate) fn into_entries(self) -> IntoEntries<K, V>` [contract]
- `pub(super) fn into_root(mut self) -> Node<K, V>` [contract]
- `impl<K: Ord, V> RawMap<K, V>`
- `pub(crate) fn get<Q: OrdQuery>(&self, key: Q) -> Option<&V> where K: OrdKey<Q>, specs.raw_tree.IsValid K-Ord.cmp self.now → specs.btree.seen result ≡ specs.btree.lookup (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.now.entries }` [contract]
- `pub(crate) fn get_mut<Q: OrdQuery>(&mut self, key: Q) -> Option<&mut V> where K: OrdKey<Q>, specs.raw_tree.IsValid K-Ord.cmp self.old → specs.raw_tree.Lends K-Ord.cmp self.old self.new (specs.against Q-Ord.cmp K-Borrow.borrowed key) result }` [contract]
- `pub(super) fn hold(&mut self, key: &K, position: &mut Position) -> Option<Held<'_, K, V>> specs.raw_tree.IsValid K-Ord.cmp self.old → specs.raw_tree.IsValid K-Ord.cmp self.new × specs.raw_tree.Locates (K-Ord.cmp key.now) self.old self.new position.new.field-0 result }` [contract]
- `impl<K: Ord + Drop, V: Drop> RawMap<K, V>`
- `pub(crate) fn insert(&mut self, key: K, value: V) -> Option<V> specs.raw_tree.IsValid K-Ord.cmp self.old → (result ≡ specs.btree.lookup (K-Ord.cmp key) self.old.entries) × specs.raw_tree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, value)) (Some value) }` [contract]
- `pub(super) fn try_put(&mut self, key: K, value: V) -> Result<Option<V>, (K, V)> (old : _) → result ≡ Ok old → specs.raw_tree.IsValid K-Ord.cmp self.old → (old ≡ specs.btree.lookup (K-Ord.cmp key) self.old.entries) × specs.raw_tree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, value)) (Some value) } (entry : _) → result ≡ Err entry → (entry ≡ (key, value)) × (self.new.entries ≡ self.old.entries) × specs.raw_tree.KeepsValid self.old self.new } (entry : _) → result ≡ Err entry → specs.raw_tree.IsValid K-Ord.cmp self.old → specs.btree.lookup (K-Ord.cmp key) self.old.entries ≡ None }` [contract]
- `pub(crate) fn remove<Q: OrdQuery>(&mut self, key: Q) -> Option<V> where K: OrdKey<Q>, specs.raw_tree.IsValid K-Ord.cmp self.old → (result ≡ specs.btree.lookup (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.old.entries) × specs.raw_tree.Alters K-Ord.cmp self.old self.new (specs.against Q-Ord.cmp K-Borrow.borrowed key) None None } specs.raw_tree.IsValid K-Ord.cmp self.old → (stored : K) → specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.old.entries ≡ Some stored → K-Drop.dropped stored }` [contract]
- `pub(super) fn lose_one<K: Drop, V: Drop>(root: &mut Node<K, V>, len: &mut usize)` [contract]
- `pub(super) fn one_more(len: usize) -> usize` [contract]
- `pub(super) fn one_fewer(len: usize) -> usize` [contract]

### std/src/collections/btree_map/raw_entry.rt
- `pub enum Entry<'a, K, V>`
- `pub struct OccupiedEntry<'a, K, V>`
- `pub struct VacantEntry<'a, K, V>`
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn end_entry(&mut self, is_first: bool) -> Option<OccupiedEntry<'_, K, V>>`
- `pub(crate) fn entry_by<O: Order<K>>(&mut self, key: K, order: O) -> Entry<'_, K, V> where K: Drop,`
- `impl<'a, K, V> Entry<'a, K, V>`
- `pub fn or_insert(self, value: V) -> &'a mut V where V: Drop,`
- `pub fn or_insert_with<F: FnOnce() -> V + Unconditional + Drop>(self, make: F) -> &'a mut V`
- `pub fn key(&self) -> &K`
- `pub fn or_insert_with_key<F: FnOnce(&K) -> V + Unconditional + Drop>(self, make: F) -> &'a mut V`
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V> where V: Drop,`
- `pub fn or_default(self) -> &'a mut V where V: Default,`
- `pub fn and_modify<F: FnOnce(&mut V) + Unconditional + Drop>(mut self, modify: F) -> Self`
- `impl<'a, K, V> OccupiedEntry<'a, K, V>`
- `pub fn key(&self) -> &K`
- `pub fn get(&self) -> &V`
- `pub fn get_mut(&mut self) -> &mut V`
- `pub fn into_mut(self) -> &'a mut V`
- `pub fn insert(&mut self, value: V) -> V`
- `pub fn remove(self) -> V where K: Drop, V: Drop,`
- `pub fn remove_entry(self) -> (K, V) where K: Drop, V: Drop,`
- `impl<'a, K, V> VacantEntry<'a, K, V>`
- `pub fn key(&self) -> &K`
- `pub fn into_key(self) -> K`
- `pub fn insert(self, value: V) -> &'a mut V`
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V>`

### std/src/collections/btree_map/room.rt
- `pub(super) fn try_open<K, V>( block: &mut Block<K, V>, start: &mut u16, capacity: &mut u16, shortcut: &mut u16, len: usize, index: usize, ) -> bool` [contract]
- `pub(super) fn close<K, V>( block: &mut Block<K, V>, start: &mut u16, capacity: usize, shortcut: &mut u16, last: usize, index: usize, )` [contract]
- `pub(super) fn reserve<K, V>( block: &mut Block<K, V>, start: &mut u16, capacity: &mut u16, shortcut: &mut u16, len: usize, more: usize, )` [contract]
- `pub(super) fn transfer<T>( source: &mut [Slot<T>], from: usize, target: &mut [Slot<T>], to: usize, count: usize, )` [contract]
- `pub(super) fn step_for(needed: usize, size: usize) -> usize` [contract]
- `pub(super) fn rounded(count: usize, unit: usize) -> usize` [contract]
- `pub(super) fn checked(capacity: usize) -> u16` [contract]

### std/src/collections/btree_map/row.rt
- `pub(crate) struct Row<K, V>`
- `impl<K, V> Model for Row<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for Row<K, V>`
- `impl<#[may_dangle] K, #[may_dangle] V> Row<K, V>`
- `pub(super) const fn new() -> Row<K, V>` [contract]
- `pub(super) fn pop_first(&mut self) -> Option<(K, V)>` [contract]
- `impl<K, V> Row<K, V>`
- `pub(super) fn with_capacity(capacity: usize) -> Row<K, V>` [contract]
- `pub(super) fn destroy_empty(mut self)` [contract]
- `pub(crate) fn len(&self) -> usize` [contract]
- `pub(super) fn is_empty(&self) -> bool` [contract]
- `pub(super) fn keys(&self) -> &[K]` [contract]
- `pub(super) fn values(&self) -> &[V]` [contract]
- `pub(crate) fn at(&self, index: usize) -> (&K, &V)` [contract]
- `pub(super) fn at_mut(&mut self, index: usize) -> (&K, &mut V)` [contract]
- `pub(super) fn hold(&mut self, index: usize) -> Held<'_, K, V>` [contract]
- `pub(super) fn replace(&mut self, index: usize, entry: (K, V)) -> (K, V)` [contract]
- `pub(super) fn insert(&mut self, index: usize, key: K, value: V)` [contract]
- `pub(super) fn insert_seldom(&mut self, index: usize, entry: (K, V))` [contract]
- `pub(super) fn try_insert(&mut self, index: usize, key: K, value: V) -> Result<(), (K, V)> ((result ≡ Ok tt) × (self.new ≡ take index self.old ++ (key, value) ∷ drop index self.old)) ⊎ ((result ≡ Err (key, value)) × (self.new ≡ self.old)) }` [contract]
- `pub(super) fn remove(&mut self, index: usize) -> (K, V)` [contract]
- `pub(super) fn remove_seldom(&mut self, index: usize) -> (K, V)` [contract]
- `pub(super) fn push(&mut self, entry: (K, V))` [contract]
- `pub(super) fn pop_last(&mut self) -> Option<(K, V)>` [contract]
- `pub(super) fn append(&mut self, other: &mut Row<K, V>)` [contract]
- `pub(super) fn split_off(&mut self, start: usize, capacity: usize) -> Row<K, V>` [contract]
- `pub(super) fn try_split( &mut self, kept: usize, capacity: u16, parent: &mut Row<K, V>, index: usize, ) -> Option<Row<K, V>>` [contract]
- `impl<K: Clone, V: Clone> Row<K, V>`
- `pub(super) fn duplicate(&self) -> Row<K, V>` [contract]
- `impl<K: Drop, V: Drop> Row<K, V>`
- `pub(super) fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional>(&mut self, keep: &mut F)` [contract]
- `pub(super) fn collect(source: &mut IntoIter<(K, V)>, len: usize, capacity: usize) -> Row<K, V>` [contract]
- `pub(super) fn merge<O: Order<K>>( &mut self, old: &mut Taking<K, V>, new: &mut Taking<K, V>, room: usize, order: O, ) (cmp : _) → Compares O-Order.gives cmp → (done : _) → Advances cmp (done ++ self.old) (done ++ self.new) old new }` [contract]
- `pub(super) struct Taking<K, V>`
- `impl<K, V> Model for Taking<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for Taking<K, V>`
- `impl<#[may_dangle] K, #[may_dangle] V> Taking<K, V>`
- `pub(super) fn take_all(&mut self) -> Row<K, V>` [contract]
- `impl<K, V> Taking<K, V>`
- `pub(super) fn empty() -> Taking<K, V>` [contract]
- `pub(super) fn new(mut row: Row<K, V>) -> Taking<K, V>` [contract]
- `pub(super) fn is_empty(&self) -> bool` [contract]
- `pub(super) fn len(&self) -> usize` [contract]
- `pub(super) fn key(&self, index: usize) -> &K` [contract]
- `pub(super) fn take_first(&mut self) -> Option<(K, V)>` [contract]
- `pub(super) fn take_last(&mut self) -> Option<(K, V)>` [contract]

### std/src/collections/btree_map/runs.rt
- `pub(super) struct Run<'a, K, V>`
- `impl<'a, K, V> Model for Run<'a, K, V>`
- `impl<'a, K, V> Run<'a, K, V>`
- `pub(super) fn empty() -> Self` [contract]
- `pub(super) fn new(entries: &'a Row<K, V>, start: usize, end: usize) -> Self` [contract]
- `pub(super) fn is_empty(self) -> bool` [contract]
- `pub(super) fn give_half(&mut self) -> Self` [contract]
- `pub(super) fn len(self) -> usize` [contract]
- `pub(super) fn take(&mut self, count: usize) -> (&'a [K], &'a [V])` [contract]
- `pub(super) fn keys(self) -> &'a [K]` [contract]
- `pub(super) fn next(&mut self) -> Option<(&'a K, &'a V)>` [contract]
- `pub(super) fn next_back(&mut self) -> Option<(&'a K, &'a V)>` [contract]

### std/src/collections/btree_map/search.rt
- `pub(super) struct Trend(u16)`
- `pub(super) const NO_TREND: Trend = Trend(0)`
- `impl Trend`
- `pub(super) fn after(self, index: usize, last: usize) -> Trend`
- `pub(super) fn was_at_back(self) -> bool`
- `pub(super) fn search_by<K, V, S: Sought<K>>( entries: &Row<K, V>, total: usize, sought: S, ) -> Result<usize, usize> (cmp : _) (query : _) → specs.raw_tree.Searches (S-Sought.gives sought) cmp query → specs.btree.Ascends cmp entries.now → specs.nodes.IsPlace query entries.now result }` [contract]
- `pub(super) fn search_along<K, V, S: Sought<K>>( entries: &Row<K, V>, trend: Trend, total: usize, sought: S, ) -> Result<usize, usize> (cmp : _) (query : _) → specs.raw_tree.Searches (S-Sought.gives sought) cmp query → specs.btree.Ascends cmp entries.now → specs.nodes.IsPlace query entries.now result }` [contract]

### std/src/collections/btree_map/shifting.rt
- `pub(super) fn is_light<K, V>() -> bool`
- `pub(super) fn open<K, V>(keys: &mut [Slot<K>], values: &mut [Slot<V>], index: usize, len: usize)` [contract]
- `pub(super) fn close<K, V>(keys: &mut [Slot<K>], values: &mut [Slot<V>], index: usize, last: usize)` [contract]
- `pub(super) fn raise<K, V>( keys: &mut [Slot<K>], values: &mut [Slot<V>], start: usize, index: usize, end: usize, )` [contract]
- `pub(super) fn lower<K, V>( keys: &mut [Slot<K>], values: &mut [Slot<V>], start: usize, index: usize, end: usize, )` [contract]
- `pub(super) fn bring<T>( slots: &mut [Slot<T>], from: usize, to: usize, is_wanted: bool, is_steady: bool, ) (i : ℕ) → IsOutside i to 1 → IsOutside i from 1 → specs.slot.get_elem? slots.new i ≡ specs.slot.get_elem? slots.old i }` [contract]

### std/src/collections/btree_map/sifting.rt
- `pub(super) fn deduped<K: Ord + Drop, V: Drop>(entries: Vec<(K, V)>) -> Vec<(K, V)>` [contract]

### std/src/collections/btree_map/sorted.rt
- `pub(crate) struct Sorted<K: Ord, V>`
- `impl<K: Ord, V> Model for Sorted<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for Sorted<K, V> where K: Ord,`

### std/src/collections/btree_map/walks.rt
- `pub(crate) struct IntoEntries<K, V>`
- `impl<K, V> Model for IntoEntries<K, V>`
- `impl<K, V> IntoEntries<K, V>`
- `pub(super) fn new(root: Node<K, V>, len: usize) -> IntoEntries<K, V>` [contract]
- `pub(crate) fn len(&self) -> usize` [contract]
- `impl<K: Drop, V: Drop> IntoEntries<K, V>`
- `pub(crate) fn next(&mut self) -> Option<(K, V)>` [contract]
- `pub(crate) fn next_back(&mut self) -> Option<(K, V)>` [contract]
- `impl<K, V> Model for Remains<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for Remains<K, V>`
- `impl<K: Drop, V: Drop> Remains<K, V>`
- `pub(super) fn take_first<K: Drop, V: Drop>(node: &mut Node<K, V>, run: &mut Row<K, V>)` [contract]

### std/src/collections/btree_map.rt
- `pub(crate) mod raw_entry`
- `pub use entry::`
- `pub use extracting::ExtractIf`
- `pub(crate) use extracting::Untested`
- `pub use iter::`
- `pub use key_range::`
- `pub(crate) use leaves::`
- `pub(crate) use node::MOST`
- `pub(crate) use position::Position`
- `pub(crate) use raw::RawMap`
- `pub(crate) use sorted::Sorted`
- `pub(crate) use walks::IntoEntries`
- `pub type IntoKeys<K, V> = Firsts<IntoIter<K, V>>`
- `pub type IntoValues<K, V> = Seconds<IntoIter<K, V>>`
- `pub struct BTreeMap<K: Ord, V>`
- `impl<K: Ord, V> Model for BTreeMap<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for BTreeMap<K, V> where K: Ord,`
- `impl<K: Ord, V> BTreeMap<K, V>`
- `pub const fn new() -> BTreeMap<K, V>` [contract]
- `pub(crate) fn from_raw(raw: RawMap<K, V>) -> BTreeMap<K, V> panics_only_if` [contract]
- `pub(crate) fn into_raw(self) -> RawMap<K, V>` [contract]
- `pub fn destroy_empty(self)` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn first_key_value(&self) -> Option<(&K, &V)> elim result [ Some it ↦ Some (it.0.now, it.1.now) | None ↦ None ] ≡ specs.btree.get_elem? (specs.btree.entries self.now) 0 }` [contract]
- `pub fn last_key_value(&self) -> Option<(&K, &V)> let all = specs.btree.entries self.now in elim result [ Some it ↦ Some (it.0.now, it.1.now) | None ↦ None ] ≡ specs.btree.get_elem? all (length all - 1) }` [contract]
- `pub fn first_entry(&mut self) -> Option<OccupiedEntry<'_, K, V>>` [contract]
- `pub fn last_entry(&mut self) -> Option<OccupiedEntry<'_, K, V>>` [contract]
- `pub fn iter(&self) -> Iter<'_, K, V>` [contract]
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V> specs.btree.keys (specs.btree.entries self.new) ≡ specs.btree.keys (specs.btree.entries self.old) }` [contract]
- `pub fn keys(&self) -> Keys<'_, K, V>` [contract]
- `pub fn values(&self) -> Values<'_, K, V>` [contract]
- `pub fn values_mut(&mut self) -> ValuesMut<'_, K, V> specs.btree.keys (specs.btree.entries self.new) ≡ specs.btree.keys (specs.btree.entries self.old) }` [contract]
- `pub fn into_keys(self) -> IntoKeys<K, V>` [contract]
- `pub fn into_values(self) -> IntoValues<K, V>` [contract]
- `pub fn get<Q: OrdQuery>(&self, key: Q) -> Option<&V> where K: OrdKey<Q>, specs.btree.seen result ≡ specs.btree.lookup (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.now) }` [contract]
- `pub fn get_mut<Q: OrdQuery>(&mut self, key: Q) -> Option<&mut V> where K: OrdKey<Q>,` [contract]
- `pub fn get_key_value<Q: OrdQuery>(&self, key: Q) -> Option<(&K, &V)> where K: OrdKey<Q>, elim result [ Some it ↦ Some it.0.now | None ↦ None ] ≡ specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.now) } elim result [ Some it ↦ Some it.1.now | None ↦ None ] ≡ specs.btree.lookup (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.now) }` [contract]
- `pub fn contains_key<Q: OrdQuery>(&self, key: Q) -> bool where K: OrdKey<Q>,` [contract]
- `pub fn range<R: KeyRange<K> + Drop>(&self, range: R) -> Range<'_, K, V> result ≡ specs.key_ranges.in_range K-Ord.cmp (specs.btree.entries self.now) (R-KeyRange.start range) (R-KeyRange.end range) } panics_only_if` [contract]
- `pub fn range_mut<R: KeyRange<K> + Drop>(&mut self, range: R) -> RangeMut<'_, K, V> specs.key_ranges.LendsRange K-Ord.cmp self (R-KeyRange.start range) (R-KeyRange.end range) result.rest } specs.btree.keys (specs.btree.entries self.new) ≡ specs.btree.keys (specs.btree.entries self.old) } panics_only_if` [contract]
- `impl<K: Ord + Drop, V: Drop> BTreeMap<K, V>`
- `pub(crate) fn from_entries(entries: Vec<(K, V)>) -> BTreeMap<K, V>` [contract]
- `pub fn insert(&mut self, key: K, value: V) -> Option<V> (result ≡ specs.btree.lookup (K-Ord.cmp key) (specs.btree.entries self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, value)) (Some value) }` [contract]
- `pub fn try_put(&mut self, key: K, value: V) -> Result<Option<V>, (K, V)> (old : _) → result ≡ Ok old → (old ≡ specs.btree.lookup (K-Ord.cmp key) (specs.btree.entries self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, value)) (Some value) }` [contract]
- `pub fn remove<Q: OrdQuery>(&mut self, key: Q) -> Option<V> where K: OrdKey<Q>, let query = specs.against Q-Ord.cmp K-Borrow.borrowed key in (result ≡ specs.btree.lookup query (specs.btree.entries self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new query None None } (stored : K) → specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.old ≡ Some stored → K-Drop.dropped stored }` [contract]
- `pub fn remove_entry<Q: OrdQuery>(&mut self, key: Q) -> Option<(K, V)> where K: OrdKey<Q>, elim result [ Some it ↦ Some it.0 | None ↦ None ] ≡ specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.old) } let query = specs.against Q-Ord.cmp K-Borrow.borrowed key in (elim result [ Some it ↦ Some it.1 | None ↦ None ] ≡ specs.btree.lookup query (specs.btree.entries self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new query None None }` [contract]
- `pub fn pop_first(&mut self) -> Option<(K, V)>` [contract]
- `pub fn pop_last(&mut self) -> Option<(K, V)>` [contract]
- `pub fn clear(&mut self)` [contract]
- `pub fn entry(&mut self, key: K) -> Entry<'_, K, V>` [contract]
- `pub fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>(&mut self, keep: F) (after : F) × specs.sifting.Sifts F-FnMut.post keep self.old self.new after × F-Drop.dropped after }` [contract]
- `pub fn append(&mut self, other: &mut BTreeMap<K, V>) specs.btree.entries self.new ≡ specs.merging.all_inserted K-Ord.cmp (specs.btree.entries self.old) (specs.btree.entries other.old) }` [contract]
- `pub fn split_off<Q: OrdQuery>(&mut self, key: Q) -> BTreeMap<K, V> where K: OrdKey<Q>, specs.btree.entries self.new ≡ specs.key_ranges.below (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.old) } specs.btree.entries result ≡ specs.key_ranges.not_below (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.old) }` [contract]
- `impl<K: Ord + Clone + ExactClone, V: Clone> Clone for BTreeMap<K, V>`
- `impl<K: Ord, V: PartialEq> PartialEq for BTreeMap<K, V>`
- `impl<K: Ord, V: Eq> Eq for BTreeMap<K, V>`
- `impl<K: Ord, V: PartialOrd> PartialOrd for BTreeMap<K, V>`
- `impl<K: Ord, V: Ord> Ord for BTreeMap<K, V>`
- `impl<K: Ord + Hash, V: Hash> Hash for BTreeMap<K, V>`
- `impl<K: Ord + Debug, V: Debug> Debug for BTreeMap<K, V>`
- `impl<K: Ord, V> Default for BTreeMap<K, V>`
- `impl<K: Ord + Drop, V: Drop, const N: usize> From<[(K, V)`
- `impl<K: Ord + Drop, V: Drop> Extend<(K, V)> for BTreeMap<K, V>`
- `impl<K: Ord + Drop, V: Drop> FromIterator<(K, V)> for BTreeMap<K, V>`
- `impl<K: Ord + OrdKey<Q>, V, Q: OrdQuery> Index<Q> for BTreeMap<K, V>`
- `impl<'a, K: Ord, V> IntoIterator for &'a mut BTreeMap<K, V>`
- `impl<'a, K: Ord, V> IntoIterator for &'a BTreeMap<K, V>`
- `pub struct IntoIter<K, V>`
- `impl<K, V> Model for IntoIter<K, V>`
- `impl<K: Drop, V: Drop> Iterator for IntoIter<K, V>`
- `impl<K: Drop, V: Drop> FusedIterator for IntoIter<K, V>`
- `impl<K: Drop, V: Drop> DoubleEndedIterator for IntoIter<K, V>`
- `impl<K: Drop, V: Drop> ExactSizeIterator for IntoIter<K, V>`
- `impl<K: Ord + Drop, V: Drop> IntoIterator for BTreeMap<K, V>`

### std/src/collections/btree_set/merge.rt
- `pub(crate) struct Merge<'a, K>`
- `impl<'a, K> Model for Merge<'a, K>`
- `impl<'a, K> Merge<'a, K>`
- `pub(crate) fn new(left: &'a RawMap<K, ()>, right: &'a RawMap<K, ()>, kept: Kept) -> Self (cmp : _) → specs.cmp.IsTotalOrder cmp → IsValid cmp left.now → IsValid cmp right.now → AreSorted cmp result × Picks cmp (rule kept.left kept.both kept.right) left.now.entries right.now.entries (picked cmp (merging_of result)) }` [contract]
- `pub(crate) fn next<F>(&mut self, compare: &F) -> Option<&'a K> where F: Fn(&K, &K) -> Ordering + Unconditional, (cmp : _) → Compares (F-Fn.post compare.now) cmp → AreSorted cmp self.old → AreSorted cmp self.new × Merges cmp (merging_of self.old) result (merging_of self.new) } total_if` [contract]
- `pub(crate) fn first_room(&self) -> usize`
- `pub(crate) fn size_hint(&self) -> (usize, Option<usize>)`
- `impl<K> RawMap<K, ()>`
- `pub(crate) fn is_subset_by<F>(&self, other: &Self, compare: &F) -> bool where F: Fn(&K, &K) -> Ordering + Unconditional, (cmp : _) → Compares (F-Fn.post compare.now) cmp → IsValid cmp self.now → IsValid cmp other.now → (result ≡ true) ↔ IsSubset cmp self.now.entries other.now.entries }` [contract]
- `impl<'a, K> Model for Side<'a, K>`
- `impl<'a, K> Side<'a, K>`

### std/src/collections/btree_set/methods.rt
- `impl<K: Ord> BTreeSet<K>`
- `pub fn get<Q: OrdQuery>(&self, key: Q) -> Option<&K> where K: OrdKey<Q>, specs.btree.seen result ≡ specs.btree.lookup_key (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.now) }` [contract]
- `impl<K: Ord + Drop> BTreeSet<K>`
- `pub fn take<Q: OrdQuery>(&mut self, key: Q) -> Option<K> where K: OrdKey<Q>, let query = specs.against Q-Ord.cmp K-Borrow.borrowed key in (result ≡ specs.btree.lookup_key query (specs.btree.entries self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new query None None }` [contract]
- `pub fn extract_if<F, R>(&mut self, range: R, test: F) -> ExtractIf<'_, K, R, F> where F: FnMut(&K) -> bool + Unconditional, R: RangeBounds<K> + Drop,` [contract]
- `pub fn replace(&mut self, key: K) -> Option<K> let query = K-Ord.cmp key in (result ≡ specs.btree.lookup_key query (specs.btree.entries self.old)) × (without : _) × specs.btree.Alters K-Ord.cmp self.old without query None None × specs.btree.Alters K-Ord.cmp without self.new query (Some (key, tt)) (Some tt) }` [contract]
- `pub fn append(&mut self, other: &mut BTreeSet<K>) specs.btree.entries self.new ≡ specs.merging.all_inserted K-Ord.cmp (specs.btree.entries self.old) (specs.btree.entries other.old) }` [contract]
- `pub fn split_off<Q: OrdQuery>(&mut self, key: Q) -> BTreeSet<K> where K: OrdKey<Q>, specs.btree.entries self.new ≡ specs.key_ranges.below (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.old) } specs.btree.entries result ≡ specs.key_ranges.not_below (specs.against Q-Ord.cmp K-Borrow.borrowed key) (specs.btree.entries self.old) }` [contract]
- `pub struct ExtractIf<'a, K: Ord, R: RangeBounds<K>, F>`
- `impl<'a, K: Ord, R: RangeBounds<K>, F> Model for ExtractIf<'a, K, R, F>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] K: Ord, #[may_dangle] R: RangeBounds<K> + Drop, #[may_dangle] F: Drop> Drop for ExtractIf<'a, K, R, F>`
- `impl<K: Ord + Drop, R, F> Iterator for ExtractIf<'_, K, R, F> where R: RangeBounds<K>, F: FnMut(&K) -> bool + Unconditional,`

### std/src/collections/btree_set.rt
- `pub(crate) use merge::Merge`
- `pub use methods::ExtractIf`
- `pub use crate::collections::set_operations::`
- `pub struct BTreeSet<K: Ord>`
- `impl<K: Ord> Model for BTreeSet<K>`
- `unsafe impl<#[may_dangle] K: Drop + Ord> Drop for BTreeSet<K>`
- `impl<K: Ord> BTreeSet<K>`
- `pub const fn new() -> BTreeSet<K>` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn first(&self) -> Option<&K> specs.btree.seen result ≡ specs.btree.get_elem? (specs.btree.keys (specs.btree.entries self.now)) 0 }` [contract]
- `pub fn last(&self) -> Option<&K> let all = specs.btree.keys (specs.btree.entries self.now) in specs.btree.seen result ≡ specs.btree.get_elem? all (length all - 1) }` [contract]
- `pub fn pop_first(&mut self) -> Option<K> where K: Drop, specs.iter.YieldsFirst (specs.btree.keys (specs.btree.entries self.old)) result (specs.btree.keys (specs.btree.entries self.new)) }` [contract]
- `pub fn pop_last(&mut self) -> Option<K> where K: Drop, specs.iter.YieldsLast (specs.btree.keys (specs.btree.entries self.old)) result (specs.btree.keys (specs.btree.entries self.new)) }` [contract]
- `pub fn clear(&mut self) where K: Drop,` [contract]
- `pub fn iter(&self) -> Iter<'_, K>` [contract]
- `impl<K: Ord> BTreeSet<K>`
- `pub fn contains<Q: OrdQuery>(&self, key: Q) -> bool where K: OrdKey<Q>, result ≡ specs.btree.has (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.now }` [contract]
- `pub fn range<R: KeyRange<K> + Drop>(&self, range: R) -> Range<'_, K> result ≡ specs.btree.keys (specs.key_ranges.in_range K-Ord.cmp (specs.btree.entries self.now) (R-KeyRange.start range) (R-KeyRange.end range)) } panics_only_if` [contract]
- `pub fn is_subset(&self, other: &BTreeSet<K>) -> bool` [contract]
- `pub fn is_superset(&self, other: &BTreeSet<K>) -> bool` [contract]
- `pub fn is_disjoint(&self, other: &BTreeSet<K>) -> bool` [contract]
- `impl<K: Ord + Drop> BTreeSet<K>`
- `pub fn insert(&mut self, key: K) -> bool (result ≡ not (specs.btree.has (K-Ord.cmp key) self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, tt)) (Some tt) }` [contract]
- `pub fn try_put(&mut self, key: K) -> Result<bool, K> (is_new : _) → result ≡ Ok is_new → (is_new ≡ not (specs.btree.has (K-Ord.cmp key) self.old)) × specs.btree.Alters K-Ord.cmp self.old self.new (K-Ord.cmp key) (Some (key, tt)) (Some tt) }` [contract]
- `pub fn remove<Q: OrdQuery>(&mut self, key: Q) -> bool where K: OrdKey<Q>, (result ≡ specs.btree.has (specs.against Q-Ord.cmp K-Borrow.borrowed key) self.old) × specs.btree.Alters K-Ord.cmp self.old self.new (specs.against Q-Ord.cmp K-Borrow.borrowed key) None None }` [contract]
- `pub fn retain<F: FnMut(&K) -> bool + Unconditional + Drop>(&mut self, mut keep: F) specs.vec.Retains F-FnMut.post keep (specs.btree.keys (specs.btree.entries self.old)) (specs.btree.keys (specs.btree.entries self.new)) }` [contract]
- `impl<K: Ord + Debug> Debug for BTreeSet<K>`
- `impl<K: Ord + Clone + ExactClone> Clone for BTreeSet<K>`
- `impl<K: Ord> Default for BTreeSet<K>`
- `impl<K: Ord + Drop, const N: usize> From<[K`
- `impl<K: Ord + Drop> Extend<K> for BTreeSet<K>`
- `impl<K: Ord + Drop> FromIterator<K> for BTreeSet<K>`
- `impl<K: Ord> PartialEq for BTreeSet<K>`
- `impl<K: Ord> Eq for BTreeSet<K>`
- `impl<K: Ord> PartialOrd for BTreeSet<K>`
- `impl<K: Ord> Ord for BTreeSet<K>`
- `impl<K: Ord + Hash> Hash for BTreeSet<K>`
- `pub struct Iter<'a, K>`
- `impl<'a, K> Model for Iter<'a, K>`
- `impl<'a, K> Iterator for Iter<'a, K>`
- `impl<'a, K> FusedIterator for Iter<'a, K>`
- `impl<'a, K> Clone for Iter<'a, K>`
- `impl<'a, K> DoubleEndedIterator for Iter<'a, K>`
- `impl<K> ExactSizeIterator for Iter<'_, K>`
- `impl<K: Debug> Debug for Iter<'_, K>`
- `pub struct Range<'a, K>`
- `impl<'a, K> Model for Range<'a, K>`
- `impl<'a, K> Clone for Range<'a, K>`
- `impl<'a, K> Iterator for Range<'a, K>`
- `impl<'a, K> FusedIterator for Range<'a, K>`
- `impl<'a, K> DoubleEndedIterator for Range<'a, K>`
- `impl<K: Debug> Debug for Range<'_, K>`
- `impl<'a, K: Ord> IntoIterator for &'a BTreeSet<K>`
- `pub struct IntoIter<K>`
- `impl<K> Model for IntoIter<K>`
- `impl<K: Drop> Iterator for IntoIter<K>`
- `impl<K: Drop> FusedIterator for IntoIter<K>`
- `impl<K: Drop> DoubleEndedIterator for IntoIter<K>`
- `impl<K: Drop> ExactSizeIterator for IntoIter<K>`
- `impl<K: Ord + Drop> IntoIterator for BTreeSet<K>`
- `impl<'b, K: Ord + Clone + Drop> BitOr<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: Ord + Clone + Drop> BitAnd<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: Ord + Clone + Drop> Sub<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: Ord + Clone + Drop> BitXor<&'b BTreeSet<K>> for &BTreeSet<K>`

### std/src/collections/focus.rt
- `pub(crate) struct Unshared<'a, K>`
- `unsafe impl<'a, K> Owns for Unshared<'a, K>`
- `unsafe impl<K: Send> Send for Unshared<'_, K>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K> Drop<m> for Unshared<'a, K>`
- `impl<'a, K> Unshared<'a, K>`
- `pub(crate) fn new(target: &'a mut K) -> Self` [contract]
- `pub(crate) type Held<'a, K, V> = (Unshared<'a, K>, &'a mut V)`
- `pub(crate) struct Focus<'a, T, K, V>`
- `unsafe impl<'a, T, K, V> Owns for Focus<'a, T, K, V>`
- `unsafe impl<T: Send, K: Send, V: Send> Send for Focus<'_, T, K, V>`
- `unsafe impl<T: Sync, K: Sync, V: Sync> Sync for Focus<'_, T, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] K, #[may_dangle] V> Drop< m, > for Focus<'a, T, K, V>`
- `impl<'a, T, K, V> Focus<'a, T, K, V>`
- `pub(crate) fn new<F>(whole: &'a mut T, find: F) -> Result<Self, &'a mut T> where F: FnOnce(&mut T) -> Option<Held<'_, K, V>> + Unconditional,` [contract]
- `pub(crate) fn get(&self) -> (&K, &V)` [contract]
- `pub(crate) fn get_mut(&mut self) -> &mut V` [contract]
- `pub(crate) fn into_mut(self) -> &'a mut V` [contract]
- `pub(crate) fn into_whole(self) -> &'a mut T` [contract]

### std/src/collections/halves.rt
- `pub struct Firsts<I>(pub(super) I)`
- `impl<I> Model for Firsts<I>`
- `impl<K, V: Drop, I: Iterator<Item = (K, V)>> Iterator for Firsts<I>`
- `impl<K, V: Drop, I: Iterator<Item = (K, V)> + DoubleEndedIterator> DoubleEndedIterator for Firsts<I>`
- `impl<K, V: Drop, I: Iterator<Item = (K, V)> + ExactSizeIterator> ExactSizeIterator for Firsts<I>`
- `impl<K, V: Drop, I: Iterator<Item = (K, V)> + FusedIterator> FusedIterator for Firsts<I>`
- `pub struct Seconds<I>(pub(super) I)`
- `impl<I> Model for Seconds<I>`
- `unsafe impl<#[may_dangle] I: Drop> Drop for Seconds<I>`
- `impl<K: Drop, V, I: Iterator<Item = (K, V)>> Iterator for Seconds<I>`
- `impl<K: Drop, V, I: Iterator<Item = (K, V)> + DoubleEndedIterator> DoubleEndedIterator for Seconds<I>`
- `impl<K: Drop, V, I: Iterator<Item = (K, V)> + ExactSizeIterator> ExactSizeIterator for Seconds<I>`
- `impl<K: Drop, V, I: Iterator<Item = (K, V)> + FusedIterator> FusedIterator for Seconds<I>`

### std/src/collections/hash_key.rt
- `pub trait HashQuery: Reference + Hash`
- `pub trait HashKey<R: HashQuery>: Borrow<R> + Hash`
- `pub(crate) fn is_match<K: HashKey<Q>, Q: HashQuery>(query: Q, key: &K) -> bool` [contract]
- `impl<'q, T: Hash> HashQuery for &'q T`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for T`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for &T`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for &mut T`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for Arc<T>`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for Box<T>`
- `impl<'q, T: Hash + Eq> HashKey<&'q T> for Rc<T>`
- `impl<'q> HashQuery for &'q str`
- `impl<'q> HashKey<&'q str> for &str`
- `impl<'q> HashKey<&'q str> for String`
- `impl<'q> HashKey<&'q str> for BoxStr`
- `impl<'q> HashKey<&'q str> for ArcStr`
- `impl<'q> HashKey<&'q str> for RcStr`
- `impl<'q> HashKey<&'q str> for CowStr<'_>`
- `impl<'q, T: Hash> HashQuery for &'q [T]`
- `impl<'q, T: Hash + Eq> HashKey<&'q [T]> for &[T]`
- `impl<'q, T: Hash + Eq, const N: usize> HashKey<&'q [T]> for [T`
- `impl<'q, T: Hash + Eq> HashKey<&'q [T]> for Vec<T>`
- `impl<'q, T: Clone + Hash + Eq> HashKey<&'q [T]> for CowSlice<'_, T>`
- `impl<'q> HashQuery for RefPath<'q>`
- `impl<'q> HashKey<RefPath<'q>> for RefPath<'_>`
- `impl<'q> HashKey<RefPath<'q>> for PathBuf`
- `impl<'q> HashKey<RefPath<'q>> for BoxPath`
- `impl<'q> HashKey<RefPath<'q>> for CowPath<'_>`
- `impl<'q> HashKey<RefPath<'q>> for ArcPath`
- `impl<'q> HashKey<RefPath<'q>> for RcPath`

### std/src/collections/hash_map/by_position.rt
- `impl<K, V> RawMap<K, V>`
- `pub(super) fn find_by<F: Fn(&K) -> bool + Unconditional + Drop>(&self, hash: u64, test: F) -> Option<usize> (slot : ℕ) → result ≡ Some slot → (entry : K × V) × specs.raw.Finds (F-Fn.post test) self.now slot entry } result ≡ None → (slot : ℕ) (entry : K × V) → specs.raw.Holds self.now slot entry → specs.raw.Leads self.now hash slot → F-Fn.post test (record` [contract]
- `pub(crate) fn get_by<F: Fn(&K) -> bool + Unconditional + Drop>(&self, hash: u64, test: F) -> Option<(&K, &V)> elim result [ | Some it ↦ (slot : ℕ) × specs.raw.Finds (F-Fn.post test) self.now slot (it.0.now, it.1.now) | None ↦ specs.raw.Misses (F-Fn.post test) self.now hash ] }` [contract]
- `pub(crate) fn get_mut_by<F: Fn(&K) -> bool + Unconditional + Drop>(&mut self, hash: u64, test: F) -> Option<&mut V> elim result [ | Some value ↦ (slot : ℕ) × (key : K) × specs.raw.Finds (F-Fn.post test) self.old slot (key, value.old) × specs.raw.Writes slot (key, value.old) (key, value.new) self.old self.new | None ↦ specs.raw.Misses (F-Fn.post test) self.old hash × (self.new ≡ self.old) ] }` [contract]
- `pub(crate) fn remove_by<F: Fn(&K) -> bool + Unconditional + Drop>(&mut self, hash: u64, test: F) -> Option<(K, V)> elim result [ | Some entry ↦ (slot : ℕ) × specs.raw.Finds (F-Fn.post test) self.old slot entry × specs.raw.Takes slot entry self.old self.new | None ↦ specs.raw.Misses (F-Fn.post test) self.old hash × (self.new ≡ self.old) ] }` [contract]
- `pub(crate) fn entry_by<F, H>(&mut self, key: K, is_equal: F, hash_of: H) -> Entry<'_, K, V> where K: Drop, F: Fn(&K, &K) -> bool + Unconditional + Drop, H: Fn(&K) -> u64 + Unconditional + Drop, specs.raw.IsEntry (λ own. F-Fn.post is_equal (record` [contract]
- `pub(crate) fn replace_by<F, H>(&mut self, key: K, value: V, is_equal: F, hash_of: H) -> Option<(K, V)> where K: Drop, V: Drop, F: Fn(&K, &K) -> bool + Unconditional + Drop, H: Fn(&K) -> u64 + Unconditional + Drop, let gives = λ (own : specs.RefValue K). F-Fn.post is_equal (record` [contract]

### std/src/collections/hash_map/cloning.rt
- `impl<K: Clone, V: Clone> RawMap<K, V>`
- `pub(super) fn duplicate(&self) -> RawMap<K, V> specs.clone.IsEquality K-Clone.is_clone → specs.clone.IsEquality V-Clone.is_clone → specs.raw.entries result ≡ specs.raw.entries self.now }` [contract]

### std/src/collections/hash_map/disjoint.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn get_disjoint_mut<Q, S, const N: usize>(&mut self, keys: [Q`
- `pub(crate) fn get_disjoint_mut_by<Q, H, F, const N: usize>( &mut self, keys: [Q`

### std/src/collections/hash_map/entry.rt
- `pub enum Entry<'a, K: Hash, V, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, V, S: BuildHasher> Model for Entry<'a, K, V, S>`
- `unsafe impl< #[may_dangle] 'a, level m, #[may_dangle] K: Hash + Drop<m>, #[may_dangle] V, #[may_dangle] S: BuildHasher, > Drop<m> for Entry<'a, K, V, S>`
- `pub struct OccupiedEntry<'a, K: Hash, V, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, V, S: BuildHasher> Model for OccupiedEntry<'a, K, V, S>`
- `unsafe impl< #[may_dangle] 'a, level m, #[may_dangle] K: Hash, #[may_dangle] V, #[may_dangle] S: BuildHasher, > Drop<m> for OccupiedEntry<'a, K, V, S>`
- `pub struct VacantEntry<'a, K: Hash, V, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, V, S: BuildHasher> Model for VacantEntry<'a, K, V, S>`
- `unsafe impl< #[may_dangle] 'a, level m, #[may_dangle] K: Hash + Drop<m>, #[may_dangle] V, #[may_dangle] S: BuildHasher, > Drop<m> for VacantEntry<'a, K, V, S>`
- `impl<'a, K: Hash, V, S: BuildHasher> Entry<'a, K, V, S>`
- `pub fn or_insert(self, value: V) -> &'a mut V where V: Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Gives K-PartialEq.eq hashes key (λ it. it ≡ value) self.map.old self.map.new result }` [contract]
- `pub fn or_insert_with<F: FnOnce() -> V + Unconditional + Drop>(self, make: F) -> &'a mut V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Gives K-PartialEq.eq hashes key (λ _. ⊤) self.map.old self.map.new result × (specs.hashed.lookup self.map.old (K-PartialEq.eq key) ≡ None → F-FnOnce.post make tt result.old) }` [contract]
- `pub fn or_default(self) -> &'a mut V where V: Default, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Gives K-PartialEq.eq hashes key V-Default.is_default self.map.old self.map.new result }` [contract]
- `pub fn and_modify<F: FnOnce(&mut V) + Unconditional + Drop>(mut self, modify: F) -> Self let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Modifies K-PartialEq.eq hashes key (λ it. F-FnOnce.post modify it tt) self result }` [contract]
- `impl<'a, K: Hash, V, S: BuildHasher> OccupiedEntry<'a, K, V, S>`
- `pub fn key(&self) -> &K specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self.now → specs.hashed.lookup_key self.now.map.old (K-PartialEq.eq key) ≡ Some result.now }` [contract]
- `pub fn get(&self) -> &V specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self.now → specs.hashed.lookup self.now.map.old (K-PartialEq.eq key) ≡ Some result.now }` [contract]
- `pub fn get_mut(&mut self) -> &mut V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self.old → specs.hashed.Gives K-PartialEq.eq hashes key (λ _. ⊥) self.old.map.old self.new.map.old result } specs.hashed.GoesOn K-PartialEq.eq (specs.hashed.occupied self.old) (specs.hashed.occupied self.new) }` [contract]
- `pub fn insert(&mut self, value: V) -> V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self.old → (specs.hashed.lookup self.old.map.old (K-PartialEq.eq key) ≡ Some result) × specs.hashed.Assigns K-PartialEq.eq hashes (K-PartialEq.eq key) (Some value) self.old.map.old self.new.map.old } specs.hashed.GoesOn K-PartialEq.eq (specs.hashed.occupied self.old) (specs.hashed.occupied self.new) }` [contract]
- `pub fn remove(self) -> V where K: Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self → (specs.hashed.lookup self.map.old (K-PartialEq.eq key) ≡ Some result) × specs.hashed.Assigns K-PartialEq.eq hashes (K-PartialEq.eq key) None self.map.old self.map.new }` [contract]
- `pub fn remove_entry(self) -> (K, V) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self → (specs.hashed.lookup_key self.map.old (K-PartialEq.eq key) ≡ Some result.0) × (specs.hashed.lookup self.map.old (K-PartialEq.eq key) ≡ Some result.1) × specs.hashed.Assigns K-PartialEq.eq hashes (K-PartialEq.eq key) None self.map.old self.map.new }` [contract]
- `pub fn into_mut(self) -> &'a mut V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsOf K-PartialEq.eq key self → specs.hashed.Gives K-PartialEq.eq hashes key (λ _. ⊥) self.map.old self.map.new result }` [contract]
- `impl<'a, K: Hash, V, S: BuildHasher> VacantEntry<'a, K, V, S>`
- `pub fn key(&self) -> &K specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.lookup_key self.now.map.old (K-PartialEq.eq self.now.key) ≡ None }` [contract]
- `pub fn insert(self, value: V) -> &'a mut V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.Gives K-PartialEq.eq hashes self.key (λ it. it ≡ value) self.map.old self.map.new result }` [contract]
- `pub struct ExtractIf<'a, K: Hash, V, F, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, V, F, S: BuildHasher> Model for ExtractIf<'a, K, V, F, S>`
- `unsafe impl< #[may_dangle] 'a, level m, #[may_dangle] K: Hash, #[may_dangle] V, #[may_dangle] F: Drop<m>, #[may_dangle] S: BuildHasher, > Drop<m> for ExtractIf<'a, K, V, F, S>`
- `impl< K: Hash, V, F: FnMut(&K, &mut V) -> bool + Unconditional, S: BuildHasher, > Iterator for ExtractIf<'_, K, V, F, S>`
- `impl<'a, K: Hash, V, S: BuildHasher> Entry<'a, K, V, S>`
- `pub fn key(&self) -> &K specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self.now → result.now ≡ elim (specs.hashed.lookup_key self.now.map.old (K-PartialEq.eq key)) [ Some own ↦ own | None ↦ key ] }` [contract]
- `pub fn or_insert_with_key<F: FnOnce(&K) -> V + Unconditional + Drop>(self, make: F) -> &'a mut V let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Gives K-PartialEq.eq hashes key (λ _. ⊤) self.map.old self.map.new result × (specs.hashed.lookup self.map.old (K-PartialEq.eq key) ≡ None → F-FnOnce.post make (record` [contract]
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V, S> where V: Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (key : K) → specs.hashed.IsFor K-PartialEq.eq key self → specs.hashed.Inserts K-PartialEq.eq hashes (key, value) self.map.old result.map.old }` [contract]
- `impl<'a, K: Hash, V, S: BuildHasher> VacantEntry<'a, K, V, S>`
- `pub fn into_key(self) -> K` [contract]
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V, S> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.Inserts K-PartialEq.eq hashes (self.key, value) self.map.old result.map.old }` [contract]

### std/src/collections/hash_map/equality.rt
- `pub(super) fn match_each<K: Hash, V: PartialEq, S: BuildHasher>( whole: &RawMap<K, V>, part: &RawMap<K, V>, hasher: &S, ) -> Option<Vec<bool>> elim result [ | None ↦ specs.hashed.includes K-PartialEq.eq V-PartialEq.eq (specs.raw.entries whole.now) (specs.raw.entries part.now) ≡ false | Some marks ↦ (specs.hashed.includes K-PartialEq.eq V-PartialEq.eq (specs.raw.entries whole.now) (specs.raw.entries part.now) ≡ true) × specs.hash_layout.Marks K-PartialEq.eq V-PartialEq.eq part.now whole.now marks ] }` [contract]
- `pub(super) fn has_the_rest<K: Hash, V: PartialEq, S: BuildHasher>( whole: &RawMap<K, V>, part: &RawMap<K, V>, marks: &[bool], hasher: &S, ) -> bool result ≡ specs.hashed.includes K-PartialEq.eq V-PartialEq.eq (specs.raw.entries whole.now) (specs.raw.entries part.now) }` [contract]
- `impl<K: Hash + Eq, V: PartialEq> RawMap<K, V>`
- `pub(super) fn equals_valid<S: BuildHasher>(&self, other: &RawMap<K, V>, hasher: &S) -> bool specs.raw.IsValid K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) other.now } result ≡ specs.hashed.map_eq K-PartialEq.eq V-PartialEq.eq (specs.raw.entries self.now) (specs.raw.entries other.now) }` [contract]

### std/src/collections/hash_map/growing.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn reserve_by<H: Fn(&K) -> u64 + Unconditional + Drop>( &mut self, additional: usize, hash_of: H, )` [contract]
- `pub(crate) fn try_reserve_by<H>( &mut self, additional: usize, hash_of: H, ) -> Result<(), AllocError> where H: Fn(&K) -> u64 + Unconditional + Drop,` [contract]
- `pub(crate) fn shrink_by<H: Fn(&K) -> u64 + Unconditional + Drop>( &mut self, capacity: usize, hash_of: H, )` [contract]

### std/src/collections/hash_map/iter.rt
- `pub struct Iter<'a, K, V>`
- `impl<'a, K, V> Model for Iter<'a, K, V>`
- `pub struct IterMut<'a, K, V>`
- `impl<'a, K, V> Model for IterMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K, #[may_dangle] V> Drop<m> for IterMut<'a, K, V>`
- `pub struct IntoIter<K, V>(pub(super) Remains<(K, V)>)`
- `impl<K, V> Model for IntoIter<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for IntoIter<K, V>`
- `impl<K, V> RawMap<K, V>`
- `pub fn iter(&self) -> Iter<'_, K, V>` [contract]
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V>` [contract]
- `impl<'a, K, V> Iterator for Iter<'a, K, V>`
- `impl<'a, K, V> Iterator for IterMut<'a, K, V>`
- `impl<K, V> Iterator for IntoIter<K, V>`
- `impl<K, V> FusedIterator for IntoIter<K, V>`
- `impl<K, V> ExactSizeIterator for IntoIter<K, V>`
- `impl<K, V> FusedIterator for Iter<'_, K, V>`
- `impl<K, V> ExactSizeIterator for Iter<'_, K, V>`
- `impl<K, V> FusedIterator for IterMut<'_, K, V>`
- `impl<K, V> ExactSizeIterator for IterMut<'_, K, V>`
- `impl<K: Debug, V: Debug> Debug for Iter<'_, K, V>`
- `pub struct Keys<'a, K, V>(pub(super) Iter<'a, K, V>)`
- `pub struct Values<'a, K, V>(pub(super) Iter<'a, K, V>)`
- `pub struct ValuesMut<'a, K, V>(pub(super) IterMut<'a, K, V>)`
- `impl<'a, K, V> Model for Keys<'a, K, V>`
- `impl<'a, K, V> Iterator for Keys<'a, K, V>`
- `impl<K, V> FusedIterator for Keys<'_, K, V>`
- `impl<K, V> ExactSizeIterator for Keys<'_, K, V>`
- `impl<'a, K, V> Model for Values<'a, K, V>`
- `impl<'a, K, V> Iterator for Values<'a, K, V>`
- `impl<K, V> FusedIterator for Values<'_, K, V>`
- `impl<K, V> ExactSizeIterator for Values<'_, K, V>`
- `impl<'a, K, V> Model for ValuesMut<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] K, #[may_dangle] V> Drop<m> for ValuesMut<'a, K, V>`
- `impl<'a, K, V> Iterator for ValuesMut<'a, K, V>`
- `impl<K, V> FusedIterator for ValuesMut<'_, K, V>`
- `impl<K, V> ExactSizeIterator for ValuesMut<'_, K, V>`
- `impl<K: Debug, V> Debug for Keys<'_, K, V>`
- `impl<K, V: Debug> Debug for Values<'_, K, V>`

### std/src/collections/hash_map/lawful.rt
- `pub(crate) struct LawfulMap<K: Hash, V, S: BuildHasher>`
- `impl<K: Hash, V, S: BuildHasher> Model for LawfulMap<K, V, S>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop, #[may_dangle] S: Drop> Drop for LawfulMap< K, V, S, > where K: Hash, S: BuildHasher,`
- `impl<K: Hash, V, S: BuildHasher> LawfulMap<K, V, S>`
- `pub(super) fn take(&mut self, slot: usize) -> (K, V) specs.raw.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old }` [contract]
- `pub(super) fn make_room(&mut self, hash: u64, key: &K) specs.raw.IsNew K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old key.now hash } specs.raw.IsNew K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.new key.now hash } let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes (specs.raw.entries self.old) (specs.raw.entries self.new) }` [contract]
- `pub(super) fn put(&mut self, hash: u64, entry: (K, V)) -> usize specs.raw.IsNew K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old entry.0 hash } let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.Inserts K-PartialEq.eq hashes entry (specs.raw.entries self.old) (specs.raw.entries self.new) }` [contract]
- `pub(super) fn value_at(&mut self, slot: usize) -> &mut V specs.raw.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old }` [contract]
- `impl<K: Hash, S: BuildHasher> LawfulMap<K, (), S>`
- `pub(crate) fn replace_key(&mut self, key: K) -> Option<K> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (result ≡ specs.hashed.lookup_key (specs.raw.entries self.old) (K-PartialEq.eq key)) × specs.hashed.Renews K-PartialEq.eq hashes key (specs.raw.entries self.old) (specs.raw.entries self.new) }` [contract]

### std/src/collections/hash_map/lent.rt
- `pub(super) struct Lent<'a, T, K, V>`
- `unsafe impl<'a, T, K, V> Owns for Lent<'a, T, K, V>`
- `unsafe impl<T: Send, K: Send, V: Send> Send for Lent<'_, T, K, V>`
- `unsafe impl<T: Sync, K: Sync, V: Sync> Sync for Lent<'_, T, K, V>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T, #[may_dangle] K, #[may_dangle] V> Drop< m, > for Lent<'a, T, K, V>`
- `impl<'a, K, V> Lent<'a, (K, V), K, V>`
- `pub(super) fn new(slots: &'a mut [Slot<(K, V)>]) -> Self` [contract]
- `pub(super) fn take(&mut self, slot: usize) -> (&'a K, &'a mut V)` [contract]

### std/src/collections/hash_map/loose.rt
- `pub use super::methods::ExtractIf`
- `pub(crate) struct LooseMap<K, V, S>`
- `impl<K, V, S> LooseMap<K, V, S>`
- `pub const fn with_hasher(hasher: S) -> Self` [contract]
- `pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> Self` [contract]
- `pub fn hasher(&self) -> &S`
- `pub fn capacity(&self) -> usize`
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn iter(&self) -> Iter<'_, K, V>`
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V>`
- `pub fn keys(&self) -> Keys<'_, K, V>`
- `pub fn values(&self) -> Values<'_, K, V>`
- `pub fn values_mut(&mut self) -> ValuesMut<'_, K, V>`
- `pub fn into_keys(self) -> IntoKeys<K, V> where K: Drop, S: Drop,`
- `pub(crate) fn into_firsts(self) -> Firsts<IntoIter<K, V>> where S: Drop,`
- `pub(crate) fn drain_firsts(&mut self) -> Firsts<IntoIter<K, V>>`
- `pub fn into_values(self) -> IntoValues<K, V> where K: Drop, S: Drop,`
- `pub fn clear(&mut self) where K: Drop, V: Drop,`
- `pub fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>(&mut self, keep: F) where K: Drop, V: Drop,`
- `pub fn drain(&mut self) -> IntoIter<K, V> where K: Drop,`
- `pub fn extract_if<F: FnMut(&K, &mut V) -> bool + Unconditional>(&mut self, test: F) -> ExtractIf<'_, K, V, F>`
- `impl<K, V, S: Drop> IntoIterator for LooseMap<K, V, S>`
- `pub enum Entry<'a, K, V>`
- `impl<'a, K, V> Model for Entry<'a, K, V>`
- `pub struct OccupiedEntry<'a, K, V>`
- `impl<'a, K, V> Model for OccupiedEntry<'a, K, V>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] K, #[may_dangle] V> Drop for OccupiedEntry<'a, K, V>`
- `pub struct VacantEntry<'a, K, V>`
- `impl<'a, K, V> Model for VacantEntry<'a, K, V>`
- `impl<'a, K, V> Entry<'a, K, V>`
- `pub fn or_insert(self, value: V) -> &'a mut V where V: Drop,`
- `pub fn or_insert_with<F: FnOnce() -> V + Unconditional + Drop>(self, make: F) -> &'a mut V`
- `pub fn or_default(self) -> &'a mut V where V: Default,`
- `pub fn and_modify<F: FnOnce(&mut V) + Unconditional + Drop>(mut self, modify: F) -> Self`
- `impl<'a, K, V> OccupiedEntry<'a, K, V>`
- `pub fn key(&self) -> &K`
- `pub fn get(&self) -> &V`
- `pub fn get_mut(&mut self) -> &mut V`
- `pub fn insert(&mut self, value: V) -> V`
- `pub fn remove(self) -> V where K: Drop,`
- `pub fn remove_entry(self) -> (K, V)` [contract]
- `pub fn into_mut(self) -> &'a mut V` [contract]
- `impl<'a, K, V> VacantEntry<'a, K, V>`
- `pub fn key(&self) -> &K`
- `pub fn insert(self, value: V) -> &'a mut V`

### std/src/collections/hash_map/map.rt
- `pub struct HashMap<K: Hash, V, S: BuildHasher = FoldState>(pub(crate) LawfulMap<K, V, S>)`
- `impl<K: Hash, V, S: BuildHasher> Model for HashMap<K, V, S>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop, #[may_dangle] S: Drop> Drop for HashMap< K, V, S, > where K: Hash, S: BuildHasher,`
- `impl<K: Hash, V> HashMap<K, V>`
- `pub fn new() -> Self` [contract]
- `pub fn with_capacity(capacity: usize) -> Self` [contract]
- `impl<K: Hash, V, S: BuildHasher> HashMap<K, V, S>`
- `pub const fn with_hasher(hasher: S) -> Self` [contract]
- `pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> Self` [contract]
- `pub fn hasher(&self) -> &S`
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn len(&self) -> usize specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.size self.now ≡ length (specs.hashed.entries self.now) } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.now }` [contract]
- `pub fn is_empty(&self) -> bool specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.size self.now ≡ length (specs.hashed.entries self.now) } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.now }` [contract]
- `pub fn destroy_empty(self) where S: Drop,` [contract]
- `pub fn iter(&self) -> Iter<'_, K, V>` [contract]
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V>` [contract]
- `pub fn keys(&self) -> Keys<'_, K, V>` [contract]
- `pub fn values(&self) -> Values<'_, K, V>` [contract]
- `pub fn values_mut(&mut self) -> ValuesMut<'_, K, V>` [contract]
- `pub fn into_keys(self) -> IntoKeys<K, V> where K: Drop, S: Drop,` [contract]
- `pub fn into_values(self) -> IntoValues<K, V> where K: Drop, S: Drop,` [contract]
- `pub fn clear(&mut self) where K: Drop, V: Drop,` [contract]
- `pub fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>(&mut self, mut keep: F) where K: Drop, V: Drop, specs.visiting.InAnyOrder (specs.sifting.Retains F-FnMut.post keep) self.old self.new } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.new }` [contract]
- `pub fn drain(&mut self) -> IntoIter<K, V> where K: Drop,` [contract]
- `pub fn extract_if<F: FnMut(&K, &mut V) -> bool + Unconditional>( &mut self, test: F, ) -> ExtractIf<'_, K, V, F, S>` [contract]
- `impl<K: Hash, V, S: BuildHasher> HashMap<K, V, S>`
- `pub fn contains_key<Q: HashQuery>(&self, key: Q) -> bool where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → result ≡ specs.hashed.is_some (specs.hashed.lookup self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key)) }` [contract]
- `pub fn get<Q: HashQuery>(&self, key: Q) -> Option<&V> where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.referent result ≡ specs.hashed.lookup self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key) }` [contract]
- `pub fn get_mut<Q: HashQuery>(&mut self, key: Q) -> Option<&mut V> where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.hash.IsFunction hashes → specs.hashed.Lends K-PartialEq.eq hashes test self.old self.new result }` [contract]
- `pub fn get_disjoint_mut<Q: HashQuery, const N: usize>( &mut self, keys: [Q`
- `pub fn remove<Q: HashQuery>(&mut self, key: Q) -> Option<V> where K: HashKey<Q> + Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.hash.IsFunction hashes → (result ≡ specs.hashed.lookup self.old test) × specs.hashed.Assigns K-PartialEq.eq hashes test None self.old self.new }` [contract]
- `pub fn get_key_value<Q: HashQuery>(&self, key: Q) -> Option<(&K, &V)> where K: HashKey<Q>, specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → elim result [ Some it ↦ Some it.0.now | None ↦ None ] ≡ specs.hashed.lookup_key self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key) } specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → elim result [ Some it ↦ Some it.1.now | None ↦ None ] ≡ specs.hashed.lookup self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key) }` [contract]
- `pub fn remove_entry<Q: HashQuery>(&mut self, key: Q) -> Option<(K, V)> where K: HashKey<Q>, specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → elim result [ Some it ↦ Some it.0 | None ↦ None ] ≡ specs.hashed.lookup_key self.old (specs.against Q-PartialEq.eq K-Borrow.borrowed key) } let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.hash.IsFunction hashes → (elim result [ Some it ↦ Some it.1 | None ↦ None ] ≡ specs.hashed.lookup self.old test) × specs.hashed.Assigns K-PartialEq.eq hashes test None self.old self.new }` [contract]
- `impl<K: Hash + Eq, V, S: BuildHasher> HashMap<K, V, S>`
- `pub fn reserve(&mut self, additional: usize) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `impl<K: Hash + Eq + Drop, V, S: BuildHasher> HashMap<K, V, S>`
- `pub fn insert(&mut self, key: K, value: V) -> Option<V> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = K-PartialEq.eq key in specs.hash.IsFunction hashes → (result ≡ specs.hashed.lookup self.old test) × specs.hashed.Assigns K-PartialEq.eq hashes test (Some value) self.old self.new × specs.hashed.StoresIfNew K-PartialEq.eq key self.old self.new }` [contract]
- `pub fn entry(&mut self, key: K) -> Entry<'_, K, V, S> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old result.map.old } specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.is_occupied result ≡ specs.hashed.is_some (specs.hashed.lookup self.old (K-PartialEq.eq key)) }` [contract]
- `pub fn shrink_to_fit(&mut self) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub fn shrink_to(&mut self, capacity: usize) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `impl<K: Hash + Eq, V: PartialEq, S: BuildHasher> PartialEq for HashMap<K, V, S>`
- `impl<K: Hash + Eq, V: Eq, S: BuildHasher> Eq for HashMap<K, V, S>`
- `impl<K: Hash + HashKey<Q>, V, S: BuildHasher, Q: HashQuery> Index<Q> for HashMap<K, V, S>`
- `impl<K: Hash + Debug, V: Debug, S: BuildHasher> Debug for HashMap<K, V, S>`
- `impl<K: Hash, V, S: BuildHasher + Default> Default for HashMap<K, V, S>`
- `impl<K: Hash + Eq + Drop, V: Drop, const N: usize> From<[(K, V)`
- `impl<K: Hash + Eq + Drop, V: Drop, S: BuildHasher> Extend<(K, V)> for HashMap<K, V, S>`
- `impl<K: Hash + Eq + Drop, V: Drop, S: BuildHasher + Default> FromIterator<(K, V)> for HashMap< K, V, S, >`
- `impl<'a, K: Hash, V, S: BuildHasher> IntoIterator for &'a HashMap<K, V, S>`
- `impl<'a, K: Hash, V, S: BuildHasher> IntoIterator for &'a mut HashMap<K, V, S>`
- `impl<K: Hash, V, S: BuildHasher + Drop> IntoIterator for HashMap<K, V, S>`
- `impl<K: Hash, V, S: BuildHasher> HashMap<K, V, S>`
- `pub(crate) fn into_loose(self) -> LooseMap<K, V, S>`
- `pub(crate) fn drain_keys(&mut self) -> IntoKeys<K, V>` [contract]
- `impl<K: Hash + Clone + ExactClone, V: Clone, S: BuildHasher + Clone> Clone for HashMap<K, V, S>`

### std/src/collections/hash_map/methods.rt
- `impl<K, V> RawMap<K, V>`
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn get_key_value<Q: HashQuery, S: BuildHasher>(&self, key: Q, hasher: &S) -> Option<(&K, &V)> where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.raw.IsValid K-PartialEq.eq hashes self.now → (elim result [ Some it ↦ Some it.0.now | None ↦ None ] ≡ specs.hashed.lookup_key (specs.raw.entries self.now) test) × (elim result [ Some it ↦ Some it.1.now | None ↦ None ] ≡ specs.hashed.lookup (specs.raw.entries self.now) test) }` [contract]
- `pub fn extract_if<F: FnMut(&K, &mut V) -> bool + Unconditional>(&mut self, test: F) -> ExtractIf<'_, K, V, F>`
- `pub struct ExtractIf<'a, K, V, F>`
- `impl<K, V, F: FnMut(&K, &mut V) -> bool + Unconditional> Iterator for ExtractIf<'_, K, V, F>`
- `impl<'a, K, V> Entry<'a, K, V>`
- `pub fn key(&self) -> &K`
- `pub fn or_insert_with_key<F: FnOnce(&K) -> V + Unconditional + Drop>(self, make: F) -> &'a mut V`
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V> where V: Drop,`
- `impl<'a, K, V> VacantEntry<'a, K, V>`
- `pub fn into_key(self) -> K`
- `pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V>` [contract]

### std/src/collections/hash_map/random_state.rt
- `pub struct RandomState`
- `impl RandomState`
- `pub fn new() -> RandomState`
- `impl Default for RandomState`
- `impl BuildHasher for RandomState`
- `impl Debug for RandomState`
- `impl<H> Debug for BuildHasherDefault<H>`
- `impl Debug for FoldState`

### std/src/collections/hash_map/remains.rt
- `pub(crate) struct Remains<T>`
- `impl<T> Model for Remains<T>`
- `impl<#[may_dangle] T> Remains<T>`
- `pub(super) fn clear(&mut self) where T: Drop, total_if` [contract]
- `pub(super) fn len(&self) -> usize` [contract]
- `pub(crate) fn next(&mut self) -> Option<T> elim result [ None ↦ (self.old ≡ []) × (self.new ≡ []) | Some first ↦ self.old ≡ first ∷ self.new ] }` [contract]

### std/src/collections/hash_map/sifting.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>( &mut self, mut keep: F, ) where K: Drop, V: Drop, specs.visiting.InAnyOrder (specs.sifting.Retains F-FnMut.post keep) (specs.raw.entries self.old) (specs.raw.entries self.new) }` [contract]
- `pub(crate) fn extract<F>(&mut self, next: &mut usize, test: &mut F) -> Option<(K, V)> where F: FnMut(&K, &mut V) -> bool + Unconditional, specs.visiting.Seeks F-FnMut.post (specs.raw.progress self.old next.old test.old) result (specs.raw.progress self.new next.new test.new) }` [contract]
- `impl<K> RawMap<K, ()>`
- `pub(crate) fn extract_key<F>(&mut self, next: &mut usize, test: &mut F) -> Option<K> where F: FnMut(&K) -> bool + Unconditional, specs.visiting.Seeks (specs.visiting.OnKeys F-FnMut.post) (specs.raw.progress self.old next.old test.old) (specs.visiting.as_entry result) (specs.raw.progress self.new next.new test.new) }` [contract]

### std/src/collections/hash_map/slots.rt
- `impl<K, V> RawMap<K, V>`
- `pub(crate) fn find<Q: HashQuery, S: BuildHasher>(&self, hash: u64, key: Q) -> Option<usize> where K: HashKey<Q>, (slot : ℕ) → result ≡ Some slot → specs.raw.IsUsed self.now slot } (slot : ℕ) → result ≡ Some slot → specs.hashed.Passes (specs.raw.entries self.now) (specs.against Q-PartialEq.eq K-Borrow.borrowed key) (specs.raw.index_of self.now slot) } let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.raw.IsValid K-PartialEq.eq hashes self.now → specs.hash.Hashes S-BuildHasher.starts Q-Hash.hash key hash → result ≡ None → specs.hashed.lookup (specs.raw.entries self.now) (specs.against Q-PartialEq.eq K-Borrow.borrowed key) ≡ None }` [contract]
- `pub(crate) fn put(&mut self, hash: u64, entry: (K, V)) -> usize` [contract]
- `pub(crate) fn take(&mut self, slot: usize) -> (K, V) (other : ℕ) → other ≢ slot → specs.table.is_used self.new.table other ≡ specs.table.is_used self.old.table other }` [contract]
- `pub(super) fn slot_count(&self) -> usize` [contract]
- `pub(crate) fn at(&self, slot: usize) -> Option<&(K, V)>` [contract]
- `pub(super) fn is_used(&self, slot: usize) -> bool` [contract]
- `pub(super) fn used(&self, slot: usize) -> &(K, V)` [contract]
- `pub(super) fn at_mut(&mut self, slot: usize) -> (&K, &mut V) specs.raw.Writes slot (result.0.now, result.1.old) (result.0.now, result.1.new) self.old self.new } specs.hash_layout.Overwrites slot (result.0.now, result.1.old) (result.0.now, result.1.new) self.old self.new }` [contract]
- `pub(super) fn exchange(&mut self, slot: usize, entry: (K, V)) -> (K, V)` [contract]
- `impl<#[may_dangle] K, #[may_dangle] V> RawMap<K, V>`
- `pub(super) fn take_entries(&mut self, table: HashTable) -> Remains<(K, V)>` [contract]
- `pub(super) fn swap_entries(&mut self, table: HashTable, slots: Slots<(K, V)>) -> Remains<(K, V)>` [contract]
- `pub(super) fn key_at<K, V>(slots: &[Slot<(K, V)>], slot: usize) -> &K` [contract]

### std/src/collections/hash_map.rt
- `pub(crate) mod lawful`
- `pub(crate) mod loose`
- `pub use core::hash::DefaultHasher`
- `pub use entry::`
- `pub use iter::`
- `pub use map::HashMap`
- `pub use random_state::RandomState`
- `pub type Drain<'a, K, V> = IntoIter<K, V>`
- `pub type IntoKeys<K, V> = Firsts<IntoIter<K, V>>`
- `pub type IntoValues<K, V> = Seconds<IntoIter<K, V>>`
- `pub(crate) struct RawMap<K, V>`
- `impl<K, V> Model for RawMap<K, V>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] V: Drop> Drop for RawMap<K, V>`
- `impl<K: Clone, V: Clone> Clone for RawMap<K, V>`
- `impl<K, V> RawMap<K, V>`
- `pub(crate) const fn new() -> RawMap<K, V>` [contract]
- `pub(crate) fn with_capacity(capacity: usize) -> RawMap<K, V>` [contract]
- `pub(crate) fn len(&self) -> usize` [contract]
- `pub(crate) fn destroy_empty(mut self)` [contract]
- `pub(crate) fn clear(&mut self) where K: Drop, V: Drop,` [contract]
- `pub(crate) fn contains_key<Q: HashQuery, S: BuildHasher>(&self, key: Q, hasher: &S) -> bool where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.raw.IsValid K-PartialEq.eq hashes self.now → result ≡ specs.hashed.is_some (specs.hashed.lookup (specs.raw.entries self.now) (specs.against Q-PartialEq.eq K-Borrow.borrowed key)) }` [contract]
- `pub(crate) fn get<Q: HashQuery, S: BuildHasher>(&self, key: Q, hasher: &S) -> Option<&V> where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.raw.IsValid K-PartialEq.eq hashes self.now → specs.hashed.referent result ≡ specs.hashed.lookup (specs.raw.entries self.now) (specs.against Q-PartialEq.eq K-Borrow.borrowed key) }` [contract]
- `pub(crate) fn get_mut<Q: HashQuery, S: BuildHasher>(&mut self, key: Q, hasher: &S) -> Option<&mut V> where K: HashKey<Q>, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.raw.IsValid K-PartialEq.eq hashes self.old → specs.hashed.Lends K-PartialEq.eq hashes test (specs.raw.entries self.old) (specs.raw.entries self.new) result }` [contract]
- `pub(crate) fn remove<Q: HashQuery, S: BuildHasher>(&mut self, key: Q, hasher: &S) -> Option<V> where K: HashKey<Q> + Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.raw.IsValid K-PartialEq.eq hashes self.old → (result ≡ specs.hashed.lookup (specs.raw.entries self.old) test) × specs.hashed.Assigns K-PartialEq.eq hashes test None (specs.raw.entries self.old) (specs.raw.entries self.new) }` [contract]
- `pub(crate) fn drain(&mut self) -> IntoIter<K, V>` [contract]
- `impl<K: Hash + Eq, V> RawMap<K, V>`
- `impl<K: Hash + Eq + Drop, V> RawMap<K, V>`
- `pub(crate) fn insert<S: BuildHasher>(&mut self, key: K, value: V, hasher: &S) -> Option<V> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = K-PartialEq.eq key in specs.raw.IsValid K-PartialEq.eq hashes self.old → (result ≡ specs.hashed.lookup (specs.raw.entries self.old) test) × specs.hashed.Assigns K-PartialEq.eq hashes test (Some value) (specs.raw.entries self.old) (specs.raw.entries self.new) × specs.hashed.StoresIfNew K-PartialEq.eq key (specs.raw.entries self.old) (specs.raw.entries self.new) } let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.raw.IsHashed hashes self.old → specs.raw.IsHashed hashes self.new }` [contract]
- `impl<K: Hash + Eq, V: PartialEq> RawMap<K, V>`
- `impl<K, V> IntoIterator for RawMap<K, V>`
- `pub(crate) fn likely_new(items: usize, is_empty: bool) -> usize`
- `pub(super) fn forget<T>(value: T)`

### std/src/collections/hash_set/methods.rt
- `impl<K: Hash, S: BuildHasher> HashSet<K, S>`
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn take<Q: HashQuery>(&mut self, key: Q) -> Option<K> where K: HashKey<Q>, S: BuildHasher, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.hash.IsFunction hashes → (result ≡ specs.hashed.lookup_key self.old test) × specs.hashed.Deletes K-PartialEq.eq hashes test self.old self.new }` [contract]
- `pub fn extract_if<F: FnMut(&K) -> bool + Unconditional>( &mut self, test: F, ) -> ExtractIf<'_, K, F, S>` [contract]
- `impl<K: Hash + Eq + Drop, S: BuildHasher> HashSet<K, S>`
- `pub fn replace(&mut self, key: K) -> Option<K> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (result ≡ specs.hashed.lookup_key self.old (K-PartialEq.eq key)) × specs.hashed.Renews K-PartialEq.eq hashes key self.old self.new }` [contract]
- `pub fn shrink_to_fit(&mut self) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub fn shrink_to(&mut self, capacity: usize) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub struct ExtractIf<'a, K: Hash, F, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, F, S: BuildHasher> Model for ExtractIf<'a, K, F, S>`
- `unsafe impl< #[may_dangle] 'a, level m, #[may_dangle] K: Hash, #[may_dangle] F: Drop<m>, #[may_dangle] S: BuildHasher, > Drop<m> for ExtractIf<'a, K, F, S>`
- `impl<K: Hash, F: FnMut(&K) -> bool + Unconditional, S: BuildHasher> Iterator for ExtractIf< '_, K, F, S, >`

### std/src/collections/hash_set.rt
- `pub use crate::collections::set_operations::`
- `pub use methods::ExtractIf`
- `pub type Iter<'a, K> = hash_map::Keys<'a, K, ()>`
- `pub type IntoIter<K> = hash_map::IntoKeys<K, ()>`
- `pub type Drain<'a, K> = IntoIter<K>`
- `pub struct HashSet<K: Hash, S: BuildHasher = FoldState>`
- `impl<K: Hash, S: BuildHasher> Model for HashSet<K, S>`
- `unsafe impl<#[may_dangle] K: Drop, #[may_dangle] S: Drop> Drop for HashSet<K, S> where K: Hash, S: BuildHasher,`
- `impl<K: Hash + Clone + ExactClone, S: BuildHasher + Clone> Clone for HashSet<K, S>`
- `impl<K: Hash> HashSet<K>`
- `pub fn new() -> Self` [contract]
- `pub fn with_capacity(capacity: usize) -> Self` [contract]
- `impl<K: Hash, S: BuildHasher> HashSet<K, S>`
- `pub const fn with_hasher(hasher: S) -> Self` [contract]
- `pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> Self` [contract]
- `pub fn hasher(&self) -> &S`
- `pub fn len(&self) -> usize specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.size self.now ≡ length (specs.hashed.entries self.now) } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.now }` [contract]
- `pub fn is_empty(&self) -> bool specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.size self.now ≡ length (specs.hashed.entries self.now) } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.now }` [contract]
- `pub fn iter(&self) -> Iter<'_, K>` [contract]
- `pub fn clear(&mut self) where K: Drop,` [contract]
- `pub fn contains<Q: HashQuery>(&self, key: Q) -> bool where K: HashKey<Q>, S: BuildHasher, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → result ≡ specs.hashed.has self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key) }` [contract]
- `pub fn get<Q: HashQuery>(&self, key: Q) -> Option<&K> where K: HashKey<Q>, S: BuildHasher, specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.hashed.referent result ≡ specs.hashed.lookup_key self.now (specs.against Q-PartialEq.eq K-Borrow.borrowed key) }` [contract]
- `pub fn remove<Q: HashQuery>(&mut self, key: Q) -> bool where K: HashKey<Q>, S: BuildHasher, K: Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in let test = specs.against Q-PartialEq.eq K-Borrow.borrowed key in specs.hash.IsFunction hashes → (result ≡ specs.hashed.has self.old test) × specs.hashed.Deletes K-PartialEq.eq hashes test self.old self.new }` [contract]
- `pub fn retain<F: FnMut(&K) -> bool + Unconditional + Drop>(&mut self, mut keep: F) where K: Drop, specs.visiting.InAnyOrder (specs.vec.Retains F-FnMut.post keep) (specs.counted.firsts self.old) (specs.counted.firsts self.new) } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.old } specs.hashed.IsKept K-PartialEq.eq (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) self.new }` [contract]
- `pub fn drain(&mut self) -> Drain<'_, K>` [contract]
- `impl<K: Hash + Eq, S: BuildHasher> HashSet<K, S>`
- `pub fn reserve(&mut self, additional: usize) let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError> let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → specs.hashed.IsSameMap K-PartialEq.eq hashes self.old self.new }` [contract]
- `pub fn insert(&mut self, key: K) -> bool where K: Drop, let hashes = specs.hash.Hashes S-BuildHasher.starts K-Hash.hash in specs.hash.IsFunction hashes → (result ≡ not (specs.hashed.has self.old (K-PartialEq.eq key))) × specs.hashed.Adds K-PartialEq.eq hashes key self.old self.new }` [contract]
- `pub fn is_subset(&self, other: &HashSet<K, S>) -> bool specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → ((result ≡ true) ↔ specs.set_operations.IsSubset K-PartialEq.eq self.now other.now) }` [contract]
- `pub fn is_superset(&self, other: &HashSet<K, S>) -> bool specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → ((result ≡ true) ↔ specs.set_operations.IsSubset K-PartialEq.eq other.now self.now) }` [contract]
- `pub fn is_disjoint(&self, other: &HashSet<K, S>) -> bool specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → ((result ≡ true) ↔ specs.set_operations.AreDisjoint K-PartialEq.eq self.now other.now) }` [contract]
- `impl<K: Hash + Eq, S: BuildHasher> PartialEq for HashSet<K, S>`
- `impl<K: Hash + Eq, S: BuildHasher> Eq for HashSet<K, S>`
- `impl<K: Hash + Debug, S: BuildHasher> Debug for HashSet<K, S>`
- `impl<K: Hash, S: BuildHasher + Default> Default for HashSet<K, S>`
- `impl<K: Hash + Eq + Drop, const N: usize> From<[K`
- `impl<'a, K: Hash + Eq + Copy + 'a, S: BuildHasher> Extend<&'a K> for HashSet<K, S>`
- `impl<K: Hash + Eq + Drop, S: BuildHasher> Extend<K> for HashSet<K, S>`
- `impl<K: Hash + Eq + Drop, S: BuildHasher + Default> FromIterator<K> for HashSet<K, S>`
- `impl<K: Hash, S: BuildHasher + Drop> IntoIterator for HashSet<K, S>`
- `impl<'a, K: Hash, S: BuildHasher> IntoIterator for &'a HashSet<K, S>`
- `impl<'b, K: Hash + Eq + Clone + Drop, S: BuildHasher + Default> BitOr<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: Hash + Eq + Clone + Drop, S: BuildHasher + Default> BitAnd<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: Hash + Eq + Clone + Drop, S: BuildHasher + Default> Sub<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: Hash + Eq + Clone + Drop, S: BuildHasher + Default> BitXor<&'b HashSet<K, S>> for &HashSet<K, S>`

### std/src/collections/hash_table/block.rt
- `pub(super) struct Counts`
- `pub(super) struct Block`
- `impl Model for Block`
- `impl Drop for Block`
- `impl Clone for Block`
- `impl Block`
- `pub(super) const fn none() -> Block` [contract]
- `pub(super) fn try_zeroed(mask: usize) -> Result<Block, AllocError> (block : _) → result ≡ Ok block → block ≡ record` [contract]
- `pub(super) fn is_none(&self) -> bool` [contract]
- `pub(super) fn bytes(&self) -> &[u8]` [contract]
- `pub(super) fn mask(&self) -> usize` [contract]
- `pub(super) fn zero(&mut self)` [contract]
- `pub(super) fn counts(&self) -> &Counts` [contract]
- `pub(super) fn parts_mut(&mut self) -> (&mut Counts, &mut [u8]) self.new ≡ record self.old` [contract]

### std/src/collections/hash_table/cursor.rt
- `pub(crate) struct Cursor`
- `impl Model for Cursor`
- `impl Cursor`
- `pub(crate) fn new(table: &HashTable) -> Cursor` [contract]
- `pub(crate) fn next(&mut self, table: &HashTable) -> Option<usize> result ≡ None → (i : ℕ) → (specs.table.is_ahead table.now self.old i ≡ false) × (specs.table.is_ahead table.now self.new i ≡ false) }` [contract]
- `pub(crate) fn next_of(&mut self, table: &HashTable, left: usize) -> Option<usize> result ≡ None → (i : ℕ) → (specs.table.is_ahead table.now self.old i ≡ false) × (specs.table.is_ahead table.now self.new i ≡ false) }` [contract]

### std/src/collections/hash_table/growing.rt
- `pub(crate) const FEWEST_SLOTS: usize = 4`
- `impl HashTable`
- `pub(crate) fn with_capacity(capacity: usize) -> HashTable` [contract]
- `pub(crate) fn smallest() -> HashTable` [contract]
- `pub(crate) fn try_with_slots(slots: usize) -> Result<HashTable, AllocError> (table : _) → result ≡ Ok table → specs.table.IsUnused table × (specs.table.slot_count table ≡ slots) × (table.capacity ≡ specs.table.room_in slots) }` [contract]
- `pub(crate) fn clear(&mut self)` [contract]
- `pub(crate) fn full_capacity(&self) -> usize`
- `pub(crate) fn next_slots(&self, additional: usize) -> Result<usize, AllocError> (slots : ℕ) → result ≡ Ok slots → specs.table.IsPower slots × specs.table.slot_count self.now ≤ slots × self.now.len + additional ≤ specs.table.room_in slots }` [contract]
- `pub(crate) fn can_widen(&self, slots: usize) -> bool` [contract]
- `pub(crate) fn widen(&mut self, slots: usize)` [contract]
- `pub(crate) fn set_len(&mut self, len: usize)` [contract]
- `pub(crate) fn adopt(&mut self, hash: u64, old_slot: usize, old_slots: usize) -> usize` [contract]
- `pub(crate) fn next_pending(&self, start: usize) -> Option<usize> (other : ℕ) → start ≤ other → other < specs.table.slot_count self.now → specs.table.IsPending self.now other → (slot : ℕ) × (result ≡ Some slot) × slot ≤ other }` [contract]
- `pub(crate) fn settle(&mut self, hash: u64, slot: usize) -> usize` [contract]

### std/src/collections/hash_table/headed.rt
- `pub(super) struct Headed<H>`
- `unsafe impl<H> Owns for Headed<H>`
- `unsafe impl<H: Send> Send for Headed<H>`
- `unsafe impl<H: Sync> Sync for Headed<H>`
- `unsafe impl<#[may_dangle] H> Drop for Headed<H>`
- `impl<#[may_dangle] H> Headed<H>`
- `pub(super) const fn none() -> Headed<H>` [contract]
- `pub(super) fn zeroed(header: H, len: usize) -> Headed<H> where H: Copy,` [contract]
- `pub(super) fn free(self, len: usize)` [contract]
- `pub(super) fn is_none(&self) -> bool` [contract]
- `pub(super) fn header(&self) -> &H` [contract]
- `pub(super) fn bytes(&self, len: usize) -> &[u8]` [contract]
- `pub(super) fn parts_mut(&mut self, len: usize) -> (&mut H, &mut [u8])` [contract]

### std/src/collections/hash_table/probe.rt
- `pub(crate) struct Windows<'a>`
- `impl<'a> Model for Windows<'a>`
- `pub(crate) struct Probe`
- `impl Model for Probe`
- `impl HashTable`
- `pub(crate) fn windows(&self) -> Windows<'_>` [contract]
- `impl Windows<'_>`
- `pub(crate) fn probe(self, hash: u64) -> Probe` [contract]
- `pub(crate) fn matches(self, probe: Probe, tags: u8x16) -> u64 specs.window.AreLanes 16 (λ lane. eqb (specs.window.byte self.bytes (probe.home + lane)) (specs.window.byte tags lane)) result }` [contract]
- `pub(crate) fn goes_on(self, probe: Probe) -> bool` [contract]
- `pub(crate) fn advance(self, probe: Probe) -> Probe` [contract]
- `pub(super) fn vacancy(bytes: &mut [u8], mask: usize, hash: u64) -> (usize, usize)` [contract]
- `pub(super) fn home(mask: usize, hash: u64) -> usize` [contract]

### std/src/collections/hash_table/window.rt
- `pub(super) fn tag(hash: u64, lane: usize) -> u8` [contract]
- `pub(crate) fn tags(hash: u64) -> u8x16` [contract]
- `pub(super) fn matching(bytes: &[u8], home: usize, wanted: u8x16) -> u64 specs.window.AreLanes 16 (λ lane. eqb (specs.window.byte bytes.now (home + lane)) (specs.window.byte wanted lane)) result }` [contract]
- `pub(super) fn having(bytes: &[u8], home: usize, byte: u8) -> u64` [contract]
- `pub(crate) fn first_lane(lanes: u64) -> usize` [contract]
- `pub(crate) fn other_lanes(lanes: u64) -> u64` [contract]
- `pub(super) fn set_end(bytes: &mut [u8], mask: usize, byte: u8) (at : ℕ) → at < mask + 16 → specs.window.byte bytes.new at ≡ cond (ltb mask at) byte (specs.window.byte bytes.old at) }` [contract]
- `pub(super) fn is_marked(bytes: &[u8], mask: usize, home: usize) -> bool` [contract]
- `pub(super) fn mark_count(bytes: &[u8], mask: usize) -> u64` [contract]
- `pub(super) fn mark(bytes: &mut [u8], mask: usize, home: usize)` [contract]
- `pub(super) fn used_of_16(bytes: &[u8]) -> u64` [contract]
- `pub(super) fn used_of_32(bytes: &[u8], start: usize) -> u64` [contract]
- `pub(super) fn set_lane(bytes: &mut [u8], lane: usize, byte: u8)` [contract]

### std/src/collections/hash_table.rt
- `pub(crate) use cursor::Cursor`
- `pub(crate) use growing::FEWEST_SLOTS`
- `pub(crate) use window::`
- `pub(crate) const WINDOW: usize = 16`
- `pub(crate) struct HashTable`
- `impl Model for HashTable`
- `impl HashTable`
- `pub(crate) const fn new() -> HashTable` [contract]
- `pub(crate) fn has_slots(&self) -> bool` [contract]
- `pub(crate) fn slots(&self) -> usize` [contract]
- `pub(crate) fn len(&self) -> usize` [contract]
- `pub(crate) fn capacity(&self) -> usize` [contract]
- `pub(crate) fn room(&self) -> usize` [contract]
- `pub(crate) fn is_used(&self, slot: usize) -> bool` [contract]
- `pub(crate) fn claim(&mut self, hash: u64) -> usize` [contract]
- `pub(crate) fn release(&mut self, slot: usize)` [contract]

### std/src/collections/linked_list/blocks.rt
- `pub(super) type Address = *mut u8`
- `pub(super) struct Node<L, T>`
- `impl<L, T> Model for Node<L, T>`
- `pub(super) struct Links`
- `impl Model for Links`
- `unsafe impl Send for Links`
- `unsafe impl Sync for Links`
- `pub(super) struct Blocks<T>(PhantomData<T>)`
- `unsafe impl<T> Owns for Blocks<T>`
- `unsafe impl<T: Sync> Sync for Blocks<T>`
- `pub(super) struct Lent<'a, L, T>(PhantomData<(&'a L, &'a mut Node<L, T>)>)`
- `unsafe impl<'a, L, T> Owns for Lent<'a, L, T>`
- `unsafe impl<L: Sync, T: Sync> Sync for Lent<'_, L, T>`
- `impl<T> Blocks<T>`
- `pub(super) const fn new() -> Blocks<T>` [contract]
- `pub(super) fn get(&self, index: usize, at: Address) -> &T` [contract]
- `pub(super) fn get_mut(&mut self, index: usize, at: Address) -> &mut T` [contract]
- `pub(super) fn take_from(&mut self, other: &mut Blocks<T>, start: usize)` [contract]
- `impl<#[may_dangle] T> Blocks<T>`
- `pub(super) fn remove(&mut self, index: usize, at: Address) -> T` [contract]
- `impl<T> Blocks<Node<Links, T>>`
- `pub(super) fn insert(&mut self, index: usize, node: Node<Links, T>) -> Address` [contract]
- `impl<L, T> Blocks<Node<L, T>>`
- `pub(super) fn lend(&mut self) -> Lent<'_, L, T>` [contract]
- `impl<'a, L, T> Lent<'a, L, T>`
- `pub(super) fn take(&mut self, index: usize, at: Address) -> (&'a L, &'a mut T)` [contract]
- `unsafe impl<#[may_dangle] T> Drop for Blocks<T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] L, #[may_dangle] T> Drop<m> for Lent<'a, L, T>`

### std/src/collections/linked_list/extracting.rt
- `impl<T: Drop> LinkedList<T>`
- `pub fn extract_if<F: FnMut(&mut T) -> bool + Unconditional>(&mut self, test: F) -> ExtractIf<'_, T, F>`
- `pub struct ExtractIf<'a, T, F>`
- `impl<T: Drop, F: FnMut(&mut T) -> bool + Unconditional> Iterator for ExtractIf<'_, T, F>`
- `impl<T: Drop, F: Drop> Drop for ExtractIf<'_, T, F>`

### std/src/collections/linked_list/iter.rt
- `pub struct Iter<'a, T>`
- `impl<'a, T> Model for Iter<'a, T>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] T> Drop for Iter<'a, T>`
- `pub struct IterMut<'a, T>`
- `impl<'a, T> Model for IterMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for IterMut<'a, T>`
- `pub struct IntoIter<T>`
- `impl<T> Model for IntoIter<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for IntoIter<T>`
- `impl<T> IntoIter<T>`
- `pub(super) fn new(list: LinkedList<T>) -> IntoIter<T>` [contract]
- `impl<T> LinkedList<T>`
- `pub fn iter(&self) -> Iter<'_, T>` [contract]
- `pub fn iter_mut(&mut self) -> IterMut<'_, T>` [contract]
- `impl<'a, T> Iterator for Iter<'a, T>`
- `impl<'a, T> DoubleEndedIterator for Iter<'a, T>`
- `impl<T> ExactSizeIterator for Iter<'_, T>`
- `impl<T> FusedIterator for Iter<'_, T>`
- `impl<T> Clone for Iter<'_, T>`
- `impl<T: Debug> Debug for Iter<'_, T>`
- `impl<'a, T> Iterator for IterMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for IterMut<'a, T>`
- `impl<T> ExactSizeIterator for IterMut<'_, T>`
- `impl<T> FusedIterator for IterMut<'_, T>`
- `impl<T> Iterator for IntoIter<T>`
- `impl<T> DoubleEndedIterator for IntoIter<T>`
- `impl<T> ExactSizeIterator for IntoIter<T>`
- `impl<T> FusedIterator for IntoIter<T>`
- `impl<T: Debug> Debug for IntoIter<T>`

### std/src/collections/linked_list/traits.rt
- `impl<T: Clone> Clone for LinkedList<T>`
- `impl<T: Debug> Debug for LinkedList<T>`
- `impl<T> Default for LinkedList<T>`
- `impl<T: Drop> Extend<T> for LinkedList<T>`
- `impl<'a, T: Copy + 'a> Extend<&'a T> for LinkedList<T>`
- `impl<T: Drop, const N: usize> From<[T`
- `impl<T> FromIterator<T> for LinkedList<T>`
- `impl<T> IntoIterator for LinkedList<T>`
- `impl<'a, T> IntoIterator for &'a LinkedList<T>`
- `impl<'a, T> IntoIterator for &'a mut LinkedList<T>`
- `impl<T: PartialEq> PartialEq for LinkedList<T>`
- `impl<T: Eq> Eq for LinkedList<T>`
- `impl<T: PartialOrd> PartialOrd for LinkedList<T>`
- `impl<T: Ord> Ord for LinkedList<T>`
- `impl<T: Hash> Hash for LinkedList<T>`

### std/src/collections/linked_list.rt
- `pub use extracting::ExtractIf`
- `pub use iter::`
- `pub struct LinkedList<T>`
- `impl<T> Model for LinkedList<T>`
- `impl<T> LinkedList<T>`
- `pub const fn new() -> LinkedList<T>` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn destroy_empty(self)` [contract]
- `pub fn front(&self) -> Option<&T>` [contract]
- `pub fn front_mut(&mut self) -> Option<&mut T> specs.slice.GetsOr (0 < length self.old) (specs.slice.LendsAt self 0) (specs.slice.IsKept self) result }` [contract]
- `pub fn back(&self) -> Option<&T> let len = length self.now in specs.slice.Gets (0 < len) (λ it. specs.slice.HasAt self.now (len - 1) it.now) result }` [contract]
- `pub fn back_mut(&mut self) -> Option<&mut T> let len = length self.old in specs.slice.GetsOr (0 < len) (specs.slice.LendsAt self (len - 1)) (specs.slice.IsKept self) result }` [contract]
- `pub fn contains(&self, value: &T) -> bool where T: PartialEq,` [contract]
- `pub fn push_front(&mut self, value: T)` [contract]
- `pub fn push_back(&mut self, value: T)` [contract]
- `pub fn pop_back(&mut self) -> Option<T>` [contract]
- `pub fn append(&mut self, other: &mut LinkedList<T>)` [contract]
- `pub fn split_off(&mut self, start: usize) -> LinkedList<T> panics_only_if` [contract]
- `impl<#[may_dangle] T> LinkedList<T>`
- `pub fn clear(&mut self) where T: Drop, total_if` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn pop_front(&mut self) -> Option<T>` [contract]
- `unsafe impl<#[may_dangle] T: Drop> Drop for LinkedList<T>`

### std/src/collections/ord_key.rt
- `pub trait OrdQuery: Reference + Ord`
- `pub trait OrdKey<R: OrdQuery>: Borrow<R> + Ord`
- `pub(crate) fn against<K: OrdKey<Q>, Q: OrdQuery>(query: Q, key: &K) -> Ordering` [contract]
- `pub(crate) trait Sought<level l, K>: Copy logic l`
- `pub(crate) trait Order<level l, K>: Copy logic l`
- `impl<K, F: Fn(&K) -> Ordering + Unconditional> Sought<K> for &F`
- `pub(crate) struct Query<Q>(pub(crate) Q)`
- `impl<K: OrdKey<Q>, Q: OrdQuery> Sought<K> for Query<Q>`
- `pub(crate) struct Key<R, O>(pub(crate) R, pub(crate) O)`
- `impl<K, O: Order<K>> Sought<K> for Key<&K, O>`
- `pub(crate) struct ByOrd`
- `impl<K: Ord> Order<K> for ByOrd`
- `impl<'q, T: Ord> OrdQuery for &'q T`
- `impl<'q, T: Ord> OrdKey<&'q T> for T`
- `impl<'q, T: Ord> OrdKey<&'q T> for &T`
- `impl<'q, T: Ord> OrdKey<&'q T> for &mut T`
- `impl<'q, T: Ord> OrdKey<&'q T> for Arc<T>`
- `impl<'q, T: Ord> OrdKey<&'q T> for Box<T>`
- `impl<'q, T: Ord> OrdKey<&'q T> for Rc<T>`
- `impl<'q> OrdQuery for &'q str`
- `impl<'q> OrdKey<&'q str> for &str`
- `impl<'q> OrdKey<&'q str> for String`
- `impl<'q> OrdKey<&'q str> for BoxStr`
- `impl<'q> OrdKey<&'q str> for ArcStr`
- `impl<'q> OrdKey<&'q str> for RcStr`
- `impl<'q> OrdKey<&'q str> for CowStr<'_>`
- `impl<'q, T: Ord> OrdQuery for &'q [T]`
- `impl<'q, T: Ord> OrdKey<&'q [T]> for &[T]`
- `impl<'q, T: Ord, const N: usize> OrdKey<&'q [T]> for [T`
- `impl<'q, T: Ord> OrdKey<&'q [T]> for Vec<T>`
- `impl<'q, T: Clone + Ord> OrdKey<&'q [T]> for CowSlice<'_, T>`
- `impl<'q> OrdQuery for RefPath<'q>`
- `impl<'q> OrdKey<RefPath<'q>> for RefPath<'_>`
- `impl<'q> OrdKey<RefPath<'q>> for PathBuf`
- `impl<'q> OrdKey<RefPath<'q>> for BoxPath`
- `impl<'q> OrdKey<RefPath<'q>> for CowPath<'_>`
- `impl<'q> OrdKey<RefPath<'q>> for ArcPath`
- `impl<'q> OrdKey<RefPath<'q>> for RcPath`

### std/src/collections/set_operations.rt
- `pub(crate) struct Kept`
- `impl Kept`
- `pub(crate) fn merged_hint(self, left: usize, right: usize) -> (usize, Option<usize>)`
- `pub(crate) fn selected_hint(self, left: usize, right: usize) -> (usize, Option<usize>)`
- macro `operation!`
- `impl<K: Ord> BTreeSet<K>`
- `pub fn $method<'a>(&'a self, other: &'a BTreeSet<K>) -> Merged<'a, K> specs.ordered_sets.Picks K-Ord.cmp ( $rule ) self.now other.now (specs.ordered_sets.picked K-Ord.cmp result) }` [contract]
- `impl<K: Hash + Eq, S: BuildHasher> HashSet<K, S>`
- `pub fn $method<'a>(&'a self, other: &'a HashSet<K, S>) -> Selected<'a, K, S> specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.set_operations.Picks K-PartialEq.eq ( $rule ) self.now other.now (specs.set_operations.selected K-PartialEq.eq result) }` [contract]
- `pub struct Merged<'a, K: Ord>`
- `impl<'a, K: Ord> Model for Merged<'a, K>`
- `impl<'a, K: Ord> Merged<'a, K>`
- `pub(super) fn into_set(self) -> BTreeSet<K> where K: Ord + Clone + Drop, specs.clone.IsEquality K-Clone.is_clone → (key : K) → specs.btree.has (K-Ord.cmp key) result ≡ specs.ordered_sets.is_among K-Ord.cmp key (specs.ordered_sets.picked K-Ord.cmp self) }` [contract]
- `impl<'a, K: Ord> Iterator for Merged<'a, K>`
- `impl<'a, K: Ord> FusedIterator for Merged<'a, K>`
- `impl<K: Ord + Debug> Debug for Merged<'_, K>`
- `pub struct Selected<'a, K: Hash, S: BuildHasher = FoldState>`
- `impl<'a, K: Hash, S: BuildHasher> Model for Selected<'a, K, S>`
- `impl<'a, K: Hash, S: BuildHasher> Selected<'a, K, S>`
- `pub(super) fn into_set(self) -> HashSet<K, S> where K: Clone + Drop, S: Default, specs.hash.IsFunction (specs.hash.Hashes S-BuildHasher.starts K-Hash.hash) → specs.clone.IsEquality K-Clone.is_clone → (key : K) → specs.hashed.has result (K-PartialEq.eq key) ≡ specs.set_operations.any (K-PartialEq.eq key) (specs.set_operations.selected K-PartialEq.eq self) }` [contract]
- `impl<'a, K: Hash + Eq, S: BuildHasher> Iterator for Selected<'a, K, S>`
- `impl<'a, K: Hash + Eq, S: BuildHasher> FusedIterator for Selected<'a, K, S>`
- `impl<K: Hash + Eq + Debug, S: BuildHasher> Debug for Selected<'_, K, S>`

### std/src/collections/vec_deque/capacity.rt
- `impl<T> VecDeque<T>`
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn reserve_exact(&mut self, additional: usize)` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>` [contract]
- `pub fn try_reserve_exact(&mut self, additional: usize) -> Result<(), AllocError>` [contract]
- `pub fn shrink_to(&mut self, capacity: usize)` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `pub(super) fn make_room<T>(slots: &mut Slots<T>, head: &mut usize, len: usize, additional: usize)` [contract]

### std/src/collections/vec_deque/drain.rt
- `pub struct Drain<'a, T>`
- `impl<T> Model for Parts<T>`
- `impl<'a, T> Model for Drain<'a, T>`
- `impl<T: Drop> VecDeque<T>`
- `pub fn drain<R: RangeBounds<usize> + Drop>(&mut self, range: R) -> Drain<'_, T> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. (result.left ≡ specs.slice.between self.old start end) × (result.others ≡ take start self.old ++ drop end self.old) } panics_only_if` [contract]
- `impl<T> Parts<T>`
- `impl<'a, level l, T: Drop<l>> Drop<l> for Drain<'a, T> logic l`
- `impl<T> Iterator for Drain<'_, T>`
- `impl<T> DoubleEndedIterator for Drain<'_, T>`
- `impl<T> ExactSizeIterator for Drain<'_, T>`
- `impl<T> FusedIterator for Drain<'_, T>`
- `impl<T> Debug for Drain<'_, T>`

### std/src/collections/vec_deque/editing.rt
- `impl<T> VecDeque<T>`
- `pub fn insert(&mut self, index: usize, value: T) panics_only_if` [contract]
- `pub fn remove(&mut self, index: usize) -> Option<T>` [contract]
- `pub fn swap(&mut self, one: usize, other: usize) panics_only_if` [contract]
- `pub fn swap_remove_front(&mut self, index: usize) -> Option<T> (first : T) → specs.slice.HasAt self.old 0 first → index < length self.old → self.new ≡ drop 1 (specs.slot.set self.old index first) }` [contract]
- `pub fn swap_remove_back(&mut self, index: usize) -> Option<T> (last : T) → specs.slice.HasAt self.old (length self.old - 1) last → index < length self.old → self.new ≡ take (length self.old - 1) (specs.slot.set self.old index last) }` [contract]
- `pub fn append(&mut self, other: &mut VecDeque<T>)` [contract]
- `pub(crate) fn skip_front(&mut self, count: usize) where T: Copy,` [contract]
- `pub fn split_off(&mut self, start: usize) -> VecDeque<T> panics_only_if` [contract]
- `pub fn rotate_left(&mut self, count: usize) panics_only_if` [contract]
- `pub fn rotate_right(&mut self, count: usize) let others = length self.old - count in self.new ≡ drop others self.old ++ take others self.old } panics_only_if` [contract]
- `pub fn make_contiguous(&mut self) -> &mut [T]` [contract]
- `impl<T: Drop> VecDeque<T>`
- `pub fn retain<F: FnMut(&T) -> bool + Unconditional + Drop>(&mut self, mut keep: F)` [contract]
- `pub fn retain_mut<F: FnMut(&mut T) -> bool + Unconditional + Drop>(&mut self, mut keep: F)` [contract]
- `pub fn resize(&mut self, len: usize, value: T) where T: Clone, specs.clone.Appends (specs.clone.or_itself T-Clone.is_clone) (take len self.old) (specs.vec.replicate (len - length self.old) value) self.new }` [contract]
- `pub fn resize_with<F: FnMut() -> T + Unconditional + Drop>(&mut self, len: usize, mut make: F) (made : List T) × specs.vec.Makes F-FnMut.post make made × (self.new ≡ take len self.old ++ made) }` [contract]
- `pub(super) fn drop_range<#[may_dangle] T: Drop>(slots: &mut [Slot<T>], head: usize, start: usize, end: usize) total_if` [contract]
- `pub(super) fn close_gap<T>(slots: &mut [Slot<T>], head: usize, start: usize, end: usize, len: usize) -> usize` [contract]

### std/src/collections/vec_deque/extending.rt
- `impl<T> VecDeque<T>`
- `pub(super) fn push_all<I: Iterator<Item = T> + Drop>(&mut self, mut items: I) (added : List T) × specs.iter.Drains I-Iterator.next_gives items added × (self.new ≡ self.old ++ added) }` [contract]
- `pub(super) fn push_clones(&mut self, most: usize, value: &T) -> usize where T: Clone, specs.clone.Appends (specs.clone.or_itself T-Clone.is_clone) self.old (specs.vec.replicate result value.now) self.new }` [contract]
- `pub(crate) fn extend_from_copies(&mut self, items: &[T]) where T: Copy,` [contract]

### std/src/collections/vec_deque/iter.rt
- `pub struct Iter<'a, T>`
- `impl<'a, T> Model for Iter<'a, T>`
- `pub struct IterMut<'a, T>`
- `impl<'a, T> Model for IterMut<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for IterMut<'a, T>`
- `pub struct IntoIter<T>`
- `impl<T> Model for IntoIter<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for IntoIter<T>`
- `impl<T> VecDeque<T>`
- `pub fn iter(&self) -> Iter<'_, T>` [contract]
- `pub fn iter_mut(&mut self) -> IterMut<'_, T>` [contract]
- `pub fn range<R: RangeBounds<usize> + Drop>(&self, range: R) -> Iter<'_, T> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.now) λ start end. result ≡ specs.slice.between self.now start end } panics_only_if` [contract]
- `pub fn range_mut<R: RangeBounds<usize> + Drop>(&mut self, range: R) -> IterMut<'_, T> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. specs.slice.LendsBetween self start end result.rest } panics_only_if` [contract]
- `impl<T> Clone for Iter<'_, T>`
- `impl<'a, T> Iterator for Iter<'a, T>`
- `impl<'a, T> DoubleEndedIterator for Iter<'a, T>`
- `impl<T> ExactSizeIterator for Iter<'_, T>`
- `impl<T> FusedIterator for Iter<'_, T>`
- `impl<T: Debug> Debug for Iter<'_, T>`
- `impl<'a, T> Iterator for IterMut<'a, T>`
- `impl<'a, T> DoubleEndedIterator for IterMut<'a, T>`
- `impl<T> ExactSizeIterator for IterMut<'_, T>`
- `impl<T> FusedIterator for IterMut<'_, T>`
- `impl<T> IntoIter<T>`
- `pub(super) fn new(queue: VecDeque<T>) -> IntoIter<T>` [contract]
- `impl<T: Debug> Debug for IterMut<'_, T>`
- `impl<T> Iterator for IntoIter<T>`
- `impl<T> DoubleEndedIterator for IntoIter<T>`
- `impl<T> ExactSizeIterator for IntoIter<T>`
- `impl<T> FusedIterator for IntoIter<T>`
- `impl<T: Debug> Debug for IntoIter<T>`

### std/src/collections/vec_deque/ring.rt
- `pub(super) fn position(capacity: usize, head: usize, index: usize) -> usize` [contract]
- `pub(super) fn next(capacity: usize, head: usize) -> usize` [contract]
- `pub(super) fn previous(capacity: usize, head: usize) -> usize` [contract]
- `pub(super) fn least(one: usize, other: usize) -> usize` [contract]
- `pub(super) fn halves<T>(slots: &[Slot<T>], head: usize, len: usize) -> (&[T], &[T])` [contract]
- `pub(super) fn halves_mut<T>(slots: &mut [Slot<T>], head: usize, len: usize) -> (&mut [T], &mut [T]) (start i : ℕ) → specs.ring.slot slots.new start i ≡ Some None → specs.ring.slot slots.old start i ≡ Some None } (i : ℕ) → len ≤ i → i < length slots.old → specs.ring.slot slots.new head i ≡ specs.ring.slot slots.old head i }` [contract]
- `pub(super) fn move_down<T>(slots: &mut [Slot<T>], head: usize, from: usize, to: usize, count: usize)` [contract]
- `pub(super) fn move_up<T>(slots: &mut [Slot<T>], head: usize, from: usize, to: usize, count: usize)` [contract]
- `pub(super) fn move_in<T>( slots: &mut [Slot<T>], head: usize, to: usize, other: &mut [Slot<T>], other_head: usize, count: usize, ) -> usize` [contract]
- `pub(super) fn part<T>(slots: &mut [Slot<T>], start: usize, count: usize) -> &mut [Slot<T>]` [contract]
- `pub(super) fn straighten<T>(slots: &mut [Slot<T>], head: usize, len: usize) -> usize` [contract]
- `pub(super) fn to_start<T>(slots: &mut [Slot<T>], head: usize, len: usize)` [contract]

### std/src/collections/vec_deque/search.rt
- `impl<T> VecDeque<T>`
- `pub fn binary_search(&self, value: &T) -> Result<usize, usize> where T: Ord, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } specs.cmp.IsSorted T-Ord.cmp self.now → specs.deque.FindsOne (λ x. T-Ord.cmp x value.now) self.now result }` [contract]
- `pub fn binary_search_by<'a, F>(&'a self, mut compare: F) -> Result<usize, usize> where F: FnMut(&'a T) -> Ordering + Unconditional + Drop, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } (order : T → specs.cmp.Ordering) → specs.search.Computes F-FnMut.post compare order → specs.search.IsOrdered order self.now → specs.deque.FindsOne order self.now result }` [contract]
- `pub fn binary_search_by_key<'a, K, F>(&'a self, key: &K, mut key_of: F) -> Result<usize, usize> where K: Ord + Drop, F: FnMut(&'a T) -> K + Unconditional + Drop, elim result [ Ok index ↦ index < length self.now | Err index ↦ index ≤ length self.now ] } (part : T → K) → specs.search.Computes F-FnMut.post key_of part → specs.cmp.IsSorted (λ x y. K-Ord.cmp (part x) (part y)) self.now → specs.deque.FindsOne (λ x. K-Ord.cmp (part x) key.now) self.now result }` [contract]
- `pub fn partition_point<P: FnMut(&T) -> bool + Unconditional + Drop>(&self, mut predicate: P) -> usize (test : T → Bool) → specs.search.Computes P-FnMut.post predicate test → specs.search.IsPartitioned test self.now → specs.search.SplitsAt test self.now result }` [contract]

### std/src/collections/vec_deque.rt
- `pub use drain::Drain`
- `pub use iter::`
- `pub struct VecDeque<T>`
- `impl<T> Model for VecDeque<T>`
- `impl<T> VecDeque<T>`
- `pub const fn new() -> VecDeque<T>` [contract]
- `pub fn with_capacity(capacity: usize) -> VecDeque<T>` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn get(&self, index: usize) -> Option<&T> specs.slice.Gets (index < length self.now) (λ it. specs.slice.HasAt self.now index it.now) result }` [contract]
- `pub fn get_mut(&mut self, index: usize) -> Option<&mut T> specs.slice.GetsOr (index < length self.old) (specs.slice.LendsAt self index) (specs.slice.IsKept self) result }` [contract]
- `pub fn front(&self) -> Option<&T>` [contract]
- `pub fn front_mut(&mut self) -> Option<&mut T> specs.slice.GetsOr (0 < length self.old) (specs.slice.LendsAt self 0) (specs.slice.IsKept self) result }` [contract]
- `pub fn back(&self) -> Option<&T> let len = length self.now in specs.slice.Gets (0 < len) (λ it. specs.slice.HasAt self.now (len - 1) it.now) result }` [contract]
- `pub fn back_mut(&mut self) -> Option<&mut T> let len = length self.old in specs.slice.GetsOr (0 < len) (specs.slice.LendsAt self (len - 1)) (specs.slice.IsKept self) result }` [contract]
- `pub fn as_slices(&self) -> (&[T], &[T])` [contract]
- `pub fn as_mut_slices(&mut self) -> (&mut [T], &mut [T])` [contract]
- `pub fn contains(&self, value: &T) -> bool where T: PartialEq,` [contract]
- `pub fn push_front(&mut self, value: T)` [contract]
- `pub fn push_back(&mut self, value: T)` [contract]
- `pub fn pop_front(&mut self) -> Option<T>` [contract]
- `pub fn pop_back(&mut self) -> Option<T>` [contract]
- `pub fn pop_front_if<F: FnOnce(&mut T) -> bool + Unconditional + Drop>( &mut self, test: F, ) -> Option<T> (passes : T → Bool) → specs.vec.Tests (F-FnOnce.post test) passes → (first : T) → specs.slice.HasAt self.old 0 first → (result ≡ cond (passes first) (Some first) None) × (self.new ≡ cond (passes first) (drop 1 self.old) self.old) }` [contract]
- `pub fn pop_back_if<F: FnOnce(&mut T) -> bool + Unconditional + Drop>( &mut self, test: F, ) -> Option<T> (passes : T → Bool) → specs.vec.Tests (F-FnOnce.post test) passes → specs.vec.PopsIf passes self.old result self.new }` [contract]
- `pub fn truncate(&mut self, len: usize) where T: Drop,` [contract]
- `pub fn destroy_empty(mut self)` [contract]
- `impl<#[may_dangle] T> VecDeque<T>`
- `pub fn clear(&mut self) where T: Drop, total_if` [contract]
- `unsafe impl<#[may_dangle] T: Drop> Drop for VecDeque<T>`
- `impl<T: Clone> Clone for VecDeque<T>`
- `impl<T> FromIterator<T> for VecDeque<T>`
- `impl<T: Debug> Debug for VecDeque<T>`
- `impl<T> Default for VecDeque<T>`
- `impl<'a, T: Copy + 'a> Extend<&'a T> for VecDeque<T>`
- `impl<T: Drop> Extend<T> for VecDeque<T>`
- `impl<T: Drop, const N: usize> From<[T`
- `impl<T> From<Vec<T>> for VecDeque<T>`
- `impl<T: Drop> From<VecDeque<T>> for Vec<T>`
- `impl<T> Index<usize> for VecDeque<T>`
- `impl<T> IndexMut<usize> for VecDeque<T>`
- `impl<T> IntoIterator for VecDeque<T>`
- `impl<'a, T> IntoIterator for &'a VecDeque<T>`
- `impl<'a, T> IntoIterator for &'a mut VecDeque<T>`
- `impl<T> VecDeque<T>`
- `pub(crate) fn cut_alike<'a>(&'a self, other: &'a VecDeque<T>) -> (Thirds<'a, T>, Thirds<'a, T>) (length result.0.0.now ≡ length result.1.0.now) × (length result.0.1.now ≡ length result.1.1.now) }` [contract]
- `impl<T: PartialEq> PartialEq for VecDeque<T>`
- `impl<T: Eq> Eq for VecDeque<T>`
- `impl<T: PartialOrd> PartialOrd for VecDeque<T>`
- `impl<T: Ord> Ord for VecDeque<T>`
- `impl<T: Hash> Hash for VecDeque<T>`

### std/src/collections.rt
- `pub mod binary_heap`
- `pub mod btree_map`
- `pub mod btree_set`
- `pub mod halves`
- `pub(crate) mod hash_key`
- `pub mod hash_map`
- `pub mod hash_set`
- `pub mod linked_list`
- `pub(crate) mod ord_key`
- `pub mod set_operations`
- `pub mod vec_deque`
- `pub use binary_heap::BinaryHeap`
- `pub use btree_map::BTreeMap`
- `pub use btree_set::BTreeSet`
- `pub use core::ops::Bound`
- `pub use crate::alloc::AllocError as TryReserveError`
- `pub use hash_key::`
- `pub use hash_map::HashMap`
- `pub use hash_set::HashSet`
- `pub use linked_list::LinkedList`
- `pub use ord_key::`
- `pub use vec_deque::VecDeque`

### std/src/env/strings.rt
- `pub fn args_os() -> ArgsOs` [contract]
- `pub struct ArgsOs(Args)`
- `impl Model for ArgsOs`
- `impl Iterator for ArgsOs`
- `impl DoubleEndedIterator for ArgsOs`
- `impl ExactSizeIterator for ArgsOs`
- `pub fn var_os<K: AsOsStr + Drop>(name: K) -> Option<OsString> (bytes : List ℕ) × K-AsOsStr.as_ref_gives name bytes × (result ≡ specs.env.first_value bytes (specs.env.environment this-call.ends)) }` [contract]
- `pub fn vars_os() -> VarsOs` [contract]
- `pub struct VarsOs(Args)`
- `impl Model for VarsOs`
- `impl Iterator for VarsOs`
- `pub fn vars() -> Vars` [contract]
- `pub struct Vars(VarsOs)`
- `impl Model for Vars`
- `impl Iterator for Vars`
- `pub fn temp_dir() -> PathBuf`
- `pub fn home_dir() -> Option<PathBuf>`
- `pub fn split_paths<'a, S: IntoOsStr<'a>>(list: S) -> SplitPaths<'a>` [contract]
- `pub struct SplitPaths<'a>`
- `impl<'a> Model for SplitPaths<'a>`
- `impl Iterator for SplitPaths<'_>`
- `pub fn join_paths<I, P>(paths: I) -> Result<OsString, JoinPathsError> where I: IntoIterator<Item = P>, I::IntoIter: Drop, P: AsOsStr + Drop,`
- `pub struct JoinPathsError(())`
- `impl Display for JoinPathsError`
- `impl Error for JoinPathsError`

### std/src/env.rt
- `pub use crate::fs::working::`
- `pub use strings::home_dir`
- `pub use strings::`
- `pub mod consts`
- `pub const ARCH: &str = "x86_64"`
- `pub const FAMILY: &str = "unix"`
- `pub const OS: &str = "linux"`
- `pub const DLL_EXTENSION: &str = "so"`
- `pub const DLL_PREFIX: &str = "lib"`
- `pub const DLL_SUFFIX: &str = ".so"`
- `pub const EXE_EXTENSION: &str = ""`
- `pub const EXE_SUFFIX: &str = ""`
- `pub fn args() -> Args` [contract]
- `pub fn try_args() -> Result<IntoIter<String>, FromUtf8Error>`
- `pub fn var<K: AsOsStr + Drop>(name: K) -> Result<String, VarError> (bytes : List ℕ) × K-AsOsStr.as_ref_gives name bytes × (specs.env.found result ≡ specs.env.first_value bytes (specs.env.environment this-call.ends)) }` [contract]
- `pub fn var_bytes(name: &[u8]) -> Option<&'static [u8]>` [contract]
- `pub struct Args`
- `impl Model for Args`
- `impl Args`
- `pub fn next_bytes(&mut self) -> Option<&'static [u8]>` [contract]
- `pub(crate) fn next_bytes_back(&mut self) -> Option<&'static [u8]>` [contract]
- `impl Iterator for Args`
- `impl DoubleEndedIterator for Args`
- `impl ExactSizeIterator for Args`
- `pub enum VarError`
- `impl Model for VarError`
- `impl Debug for VarError`
- `impl Display for VarError`
- `impl Error for VarError`

### std/src/error/unproved.rt
- `pub trait DowncastRef<'a>`
- `pub trait DowncastMut<'a>`
- `pub trait Downcast`
- macro `downcasts!`
- `impl<'a> DowncastRef<'a> for &'a (dyn Error $(+ $bound)* + 'static)`
- `impl<'a> DowncastMut<'a> for &'a mut (dyn Error $(+ $bound)* + 'static)`
- `impl Downcast for Box<dyn Error $(+ $bound)*>`

### std/src/error.rt
- `pub(crate) mod unproved`
- `pub trait Error: Debug + Display`
- `pub struct Private`
- `pub trait DynError`
- `impl<D: DynDebug + DynDisplay + DynError> Error for RefDyn<'_, D>`
- `impl Error for fmt::Error`
- `impl Error for io::Error`
- `impl Error for AllocError`
- `impl Error for CharTryFromError`
- `impl Error for DecodeUtf16Error`
- `impl Error for BorrowError`
- `impl Error for BorrowMutError`
- `impl Error for FromUtf8Error`
- `impl Error for FromUtf16Error`
- `impl Error for GetDisjointMutError`
- `impl Error for ParseBoolError`
- `impl Error for ParseCharError`
- `impl Error for LayoutError`
- `impl Error for ParseFloatError`
- `impl Error for ParseIntError`
- `impl Error for Infallible`
- `impl Error for TryFromCharError`
- `impl Error for TryFromFloatSecsError`
- `impl Error for TryFromIntError`
- `impl Error for TryFromSliceError`
- `impl Error for Utf8Error`
- `impl<E: Error> Error for Box<E>`
- `impl<E: Error> Error for &E`
- `impl<E: Error> Error for Arc<E>`
- `impl<D: DynDebug + DynDisplay + DynError> Error for ArcDyn<D>`
- `impl<E: Error + Drop + 'static> From<E> for Box<dyn Error + Drop>`
- `impl<E: Error + Drop + Send + Sync + 'static> From<E> for Box<dyn Error + Drop + Send + Sync>`
- macro `from_text!`
- `impl From<String> for $boxed`
- `impl From<&str> for $boxed`
- `impl From<CowStr<'_>> for $boxed`
- `impl Error for Message`
- `impl Debug for Message`
- `impl Display for Message`

### std/src/ffi/c_string.rt
- `pub enum CStr`
- `pub type CowCStr<'a> = Cow<RefCStr<'a>, CString>`
- `impl<'a> RefCStr<'a>`
- `pub fn from_bytes_with_nul(bytes: &'a [u8]) -> Result<RefCStr<'a>, FromBytesWithNulError> elim result [ | Ok text ↦ (text.now ≡ bytes.now) × specs.c_strings.IsTerminated bytes.now | Err (Some position) ↦ specs.bytes.IsFirstPlace bytes.now 0 0 (Some position) × (position + 1 < length bytes.now) | Err None ↦ specs.bytes.IsFirstPlace bytes.now 0 0 None ] }` [contract]
- `pub fn from_bytes_until_nul(bytes: &'a [u8]) -> Result<RefCStr<'a>, FromBytesUntilNulError> elim result [ | Ok text ↦ (position : ℕ) × specs.bytes.IsFirstPlace bytes.now 0 0 (Some position) × (text.now ≡ take (position + 1) bytes.now) | Err _ ↦ specs.bytes.IsFirstPlace bytes.now 0 0 None ] }` [contract]
- `pub const unsafe fn from_bytes_with_nul_unchecked(bytes: &'a [u8]) -> RefCStr<'a>` [contract]
- `pub unsafe fn from_ptr(start: *const c_char) -> RefCStr<'a> ghost bytes:`
- `pub struct RefCStr<'a>`
- `impl<'a> Model for RefCStr<'a>`
- `impl<'a> RefCStr<'a>`
- `pub const fn as_ptr(self) -> *const c_char`
- `pub fn to_bytes(self) -> &'a [u8]` [contract]
- `pub const fn to_bytes_with_nul(self) -> &'a [u8]` [contract]
- `pub fn count_bytes(self) -> usize` [contract]
- `pub fn is_empty(self) -> bool` [contract]
- `pub fn to_str(self) -> Result<&'a str, Utf8Error>`
- `pub fn to_string_lossy(self) -> CowStr<'a>`
- `pub fn to_owned(self) -> CString` [contract]
- `impl<'a> Default for RefCStr<'a>`
- `pub struct CString`
- `impl Model for CString`
- `impl Clone for CString`
- `impl CString`
- `pub fn new<T: Into<Vec<u8>>>(text: T) -> Result<CString, NulError>` [contract]
- `pub fn as_c_str(&self) -> RefCStr<'_>` [contract]
- `pub fn as_bytes(&self) -> &[u8]` [contract]
- `pub fn as_bytes_with_nul(&self) -> &[u8]` [contract]
- `pub fn into_bytes(self) -> Vec<u8>` [contract]
- `pub fn into_bytes_with_nul(self) -> Vec<u8>` [contract]
- `pub unsafe fn from_vec_unchecked(mut bytes: Vec<u8>) -> CString` [contract]
- `pub unsafe fn from_vec_with_nul_unchecked(bytes: Vec<u8>) -> CString` [contract]
- `pub fn from_vec_with_nul(bytes: Vec<u8>) -> Result<CString, FromVecWithNulError> elim result [ | Ok text ↦ (text ≡ bytes) × specs.c_strings.IsTerminated bytes | Err error ↦ (error.bytes ≡ bytes) × specs.bytes.IsFirstPlace bytes 0 0 error.cause × elim error.cause [ Some position ↦ position + 1 < length bytes | None ↦ Unit ] ] }` [contract]
- `pub fn into_raw(self) -> *mut c_char` [contract]
- `pub unsafe fn from_raw(start: *mut c_char) -> CString ghost bytes:`
- `pub fn into_string(self) -> Result<String, IntoStringError>`
- `impl Default for CString`
- `impl From<RefCStr<'_>> for CString`
- `impl From<CString> for Vec<u8>`
- `impl<'a> DerefUnsized<'a> for CString`
- `impl<'a, 'b> DerefUnsized<'a> for RefCStr<'b>`
- `impl<'a, 'q> Like<RefCStr<'q>> for RefCStr<'a>`
- `impl<'q> Reference for RefCStr<'q>`
- `impl<'q> Borrow<RefCStr<'q>> for CString`
- `impl IntoOwned for RefCStr<'_>`
- `impl<'a, 'b: 'a> DerefUnsized<'a> for CowCStr<'b>`
- `impl<'a> From<RefCStr<'a>> for CowCStr<'a>`
- `impl<'a> From<&'a CString> for CowCStr<'a>`
- `impl From<CString> for CowCStr<'_>`
- `impl<'a> From<CowCStr<'a>> for CString`
- `impl<'a> ToTarget for &'a CString`
- `impl Debug for RefCStr<'_>`
- `impl Debug for CString`
- `pub struct NulError(usize, Vec<u8>)`
- `impl Model for NulError`
- `impl NulError`
- `pub fn nul_position(&self) -> usize` [contract]
- `pub fn into_vec(self) -> Vec<u8>` [contract]
- `impl Display for NulError`
- `impl From<NulError> for crate::io::Error`
- `pub enum FromBytesWithNulError`
- `impl Model for FromBytesWithNulError`
- `impl Display for FromBytesWithNulError`
- `pub struct FromBytesUntilNulError(())`
- `impl Display for FromBytesUntilNulError`
- `pub struct IntoStringError`
- `impl IntoStringError`
- `pub fn into_cstring(self) -> CString`
- `pub fn utf8_error(&self) -> Utf8Error`
- `impl Debug for IntoStringError`
- `impl Display for IntoStringError`
- `pub struct FromVecWithNulError`
- `impl FromVecWithNulError`
- `pub fn as_bytes(&self) -> &[u8]` [contract]
- `pub fn into_bytes(self) -> Vec<u8>` [contract]
- `impl Debug for FromVecWithNulError`
- `impl Display for FromVecWithNulError`
- `impl Error for NulError`
- `impl Error for FromBytesWithNulError`
- `impl Error for FromBytesUntilNulError`
- `impl Error for FromVecWithNulError`
- `impl Error for IntoStringError`

### std/src/ffi/os_string.rt
- `pub enum OsStr`
- `impl<'a> RefOsStr<'a>`
- `pub fn new<S: IntoOsStr<'a>>(text: S) -> RefOsStr<'a>` [contract]
- `pub fn from_bytes(bytes: &'a [u8]) -> RefOsStr<'a>` [contract]
- `pub struct RefOsStr<'a>`
- `impl<'a> RefOsStr<'a>`
- `pub fn as_bytes(self) -> &'a [u8]` [contract]
- `pub fn as_encoded_bytes(self) -> &'a [u8]` [contract]
- `pub fn len(self) -> usize` [contract]
- `pub fn is_empty(self) -> bool` [contract]
- `pub fn to_str(self) -> Option<&'a str> elim result [ Some text ↦ text.now ≡ self.bytes.now | None ↦ ¬ (specs.utf8.IsUtf8 self.bytes.now) ] }` [contract]
- `pub fn to_string_lossy(self) -> CowStr<'a>`
- `pub fn to_os_string(self) -> OsString` [contract]
- `pub fn to_owned(self) -> OsString` [contract]
- `pub fn eq_ignore_ascii_case<S: AsOsStr + Drop>(self, other: S) -> bool (bytes : List ℕ) × S-AsOsStr.as_ref_gives other bytes × (result ≡ true ↔ specs.str.SameButCase self.bytes.now bytes) }` [contract]
- `pub fn to_ascii_lowercase(self) -> OsString` [contract]
- `pub fn to_ascii_uppercase(self) -> OsString` [contract]
- `pub fn display(self) -> Display<'a>`
- `impl<'a> Default for RefOsStr<'a>`
- `pub struct OsString`
- `impl Model for OsString`
- `impl Default for OsString`
- `impl OsString`
- `pub const fn new() -> OsString` [contract]
- `pub fn with_capacity(capacity: usize) -> OsString` [contract]
- `pub fn from_vec(bytes: Vec<u8>) -> OsString` [contract]
- `pub fn into_vec(self) -> Vec<u8>` [contract]
- `pub fn into_encoded_bytes(self) -> Vec<u8>` [contract]
- `pub fn as_os_str(&self) -> RefOsStr<'_>` [contract]
- `pub fn into_string(self) -> Result<String, OsString> elim result [ Ok text ↦ text ≡ self | Err back ↦ (back ≡ self) × ¬ (specs.utf8.IsUtf8 self) ] }` [contract]
- `pub fn push<S: AsOsStr + Drop>(&mut self, text: S)` [contract]
- `pub fn clear(&mut self)` [contract]
- `pub fn capacity(&self) -> usize`
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `pub trait IntoOsStr<'a>`
- `impl<'a> IntoOsStr<'a> for RefOsStr<'a>`
- `impl<'a> IntoOsStr<'a> for &'a str`
- `impl<'a, S: AsOsStr> IntoOsStr<'a> for &'a S`
- `impl From<String> for OsString`
- `impl From<&str> for OsString`
- `impl From<RefOsStr<'_>> for OsString`
- `impl From<PathBuf> for OsString`
- `impl From<RefPath<'_>> for OsString`
- `impl<S: AsOsStr> From<&S> for OsString`
- `impl fmt::Write for OsString`
- `pub type CowOsStr<'a> = Cow<RefOsStr<'a>, OsString>`
- `impl<'a, 'q> Like<RefOsStr<'q>> for RefOsStr<'a>`
- `impl<'q> Reference for RefOsStr<'q>`
- `impl IntoOwned for RefOsStr<'_>`
- `impl<'q> Borrow<RefOsStr<'q>> for RefOsStr<'_>`
- `impl<'q> Borrow<RefOsStr<'q>> for OsString`
- `impl FromStr for OsString`
- `impl<'a> DerefUnsized<'a> for OsString`
- `impl<'a, 'b> DerefUnsized<'a> for RefOsStr<'b>`
- `impl<'a> From<&'a str> for RefOsStr<'a>`
- `impl<'a> ToTarget for &'a OsString`
- `pub struct Display<'a>(RefOsStr<'a>)`
- `impl fmt::Display for Display<'_>`
- `impl Debug for Display<'_>`
- `impl Debug for RefOsStr<'_>`
- `impl Debug for OsString`

### std/src/ffi/views.rt
- `pub trait AsOsStr`
- `impl AsOsStr for &str`
- `impl AsOsStr for String`
- `impl AsOsStr for RefOsStr<'_>`
- `impl AsOsStr for OsString`
- `impl AsOsStr for CowOsStr<'_>`
- `impl AsOsStr for RefPath<'_>`
- `impl AsOsStr for PathBuf`
- `impl AsOsStr for Component<'_>`
- `impl<S: AsOsStr> AsOsStr for &S`
- `impl<S: AsOsStr> AsOsStr for &mut S`

### std/src/ffi.rt
- `pub use c_string::`
- `pub use core::ffi::`
- `pub use os_string::`
- `pub use views::AsOsStr`
- `pub mod os_str`
- `pub use crate::ffi::os_string::Display`

### std/src/fmt/builders.rt
- `impl<'b> Formatter<'b>`
- `pub fn debug_struct<'a>(&'a mut self, name: &str) -> DebugStruct<'a, 'b>` [contract]
- `pub fn debug_tuple<'a>(&'a mut self, name: &str) -> DebugTuple<'a, 'b>` [contract]
- `pub(super) fn debug_fields<'a>(&'a mut self, is_start: bool) -> DebugTuple<'a, 'b>`
- `pub fn debug_list<'a>(&'a mut self) -> DebugList<'a, 'b>` [contract]
- `pub fn debug_set<'a>(&'a mut self) -> DebugSet<'a, 'b>` [contract]
- `pub fn debug_map<'a>(&'a mut self) -> DebugMap<'a, 'b>`
- `pub struct DebugStruct<'a, 'b>`
- `impl<'a, 'b> Model for DebugStruct<'a, 'b>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] 'b, level m> Drop<m> for DebugStruct<'a, 'b>`
- `impl DebugStruct<'_, '_>`
- `pub fn field<T: Debug>(&mut self, name: &str, value: &T) -> &mut Self let start = specs.debug.lead self.old.is_empty [ 32, 123, 32 ] ++ (name.now ++ [ 58, 32 ]) in specs.debug.Adds (specs.fmt.join (specs.debug.just start) (T-Debug.shows.text value.now)) self.old result.old }` [contract]
- `pub fn finish(&mut self) -> Result` [contract]
- `pub fn finish_non_exhaustive(&mut self) -> Result`
- `pub struct DebugTuple<'a, 'b>`
- `impl<'a, 'b> Model for DebugTuple<'a, 'b>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] 'b, level m> Drop<m> for DebugTuple<'a, 'b>`
- `impl DebugTuple<'_, '_>`
- `pub fn field<T: Debug>(&mut self, value: &T) -> &mut Self let start = specs.debug.lead self.old.0.is_empty [ 40 ] in specs.debug.Adds (specs.fmt.join (specs.debug.just start) (T-Debug.shows.text value.now)) self.old.0 result.old.0 }` [contract]
- `pub fn finish(&mut self) -> Result let closer : List ℕ = cond self.old.0.is_empty [] (cond self.old.1 [ 44, 41 ] [ 41 ]) in specs.debug.Adds (specs.debug.just closer) self.old.0 self.new.0 }` [contract]
- `pub fn finish_non_exhaustive(&mut self) -> Result`
- `pub(super) fn unfinished(&self) -> Result`
- `pub struct DebugList<'a, 'b>`
- `impl<'a, 'b> Model for DebugList<'a, 'b>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] 'b, level m> Drop<m> for DebugList<'a, 'b>`
- `pub type DebugSet<'a, 'b> = DebugList<'a, 'b>`
- `impl DebugList<'_, '_>`
- `pub fn entry<T: Debug>(&mut self, value: &T) -> &mut Self let start = specs.debug.lead self.old.0.is_empty [] in specs.debug.Adds (specs.fmt.join (specs.debug.just start) (T-Debug.shows.text value.now)) self.old.0 result.old.0 }` [contract]
- `pub fn entries<T: Debug + Drop, I: IntoIterator<Item = T>>(&mut self, values: I) -> &mut Self where I::IntoIter: Drop, total_if`
- `pub fn finish(&mut self) -> Result` [contract]
- `pub fn finish_non_exhaustive(&mut self) -> Result`
- `pub struct DebugMap<'a, 'b>`
- `impl DebugMap<'_, '_>`
- `pub fn entry<K: Debug, V: Debug>(&mut self, key: &K, value: &V) -> &mut Self`
- `pub fn key<K: Debug>(&mut self, key: &K) -> &mut Self`
- `pub fn value<V: Debug>(&mut self, value: &V) -> &mut Self`
- `pub fn entries<K: Debug + Drop, V: Debug + Drop, I>(&mut self, pairs: I) -> &mut Self where I: IntoIterator<Item = (K, V)>, I::IntoIter: Drop, total_if`
- `pub fn finish(&mut self) -> Result`
- `pub fn finish_non_exhaustive(&mut self) -> Result`
- `impl<'a, 'b> Model for Entries<'a, 'b>`
- `unsafe impl<#[may_dangle] 'a, #[may_dangle] 'b, level m> Drop<m> for Entries<'a, 'b>`
- `impl<'a, 'b> Entries<'a, 'b>`

### std/src/fmt/derived.rt
- `pub fn first<T: Debug>(f: &mut Formatter<'_>, name: &str, label: &str, value: &T) -> Result specs.debug.Told (Ok tt) (specs.debug.first_field name.now label.now (T-Debug.shows.text value.now)) f.old result f.new }` [contract]
- `pub fn next<T: Debug>(so_far: Result, f: &mut Formatter<'_>, label: &str, value: &T) -> Result specs.debug.Told so_far (specs.debug.next_field label.now (T-Debug.shows.text value.now)) f.old result f.new }` [contract]
- `pub fn last(so_far: Result, f: &mut Formatter<'_>, is_named: bool) -> Result` [contract]

### std/src/fmt/duration.rt
- `pub(super) fn show(duration: Duration, f: &mut Formatter<'_>) -> fmt::Result` [contract]
- `impl Decimal`
- `pub(super) fn debug_error(error: &TryFromFloatSecsError, f: &mut Formatter<'_>) -> fmt::Result`
- `pub(super) fn message(error: &TryFromFloatSecsError) -> &'static str`

### std/src/fmt/eager.rt
- `pub use crate::fmt::Alignment`
- `pub struct Arguments<'a>`
- `impl<'a> Model for Arguments<'a>`
- `impl<'a> Arguments<'a>`
- `pub fn display<T: Display>(mut self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn debug<T: Debug>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn binary<T: Binary>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn octal<T: Octal>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn lower_hex<T: LowerHex>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn upper_hex<T: UpperHex>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn lower_exp<T: LowerExp>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn upper_exp<T: UpperExp>(self, value: &T, after: &'a str) -> Self` [contract]
- `pub fn pointer<T: Pointer>(self, value: &T, after: &'a str) -> Self`
- `impl<'a> Arguments<'a>`
- `pub fn new(start: &'a str) -> Self` [contract]
- macro `option_methods!`
- `impl $type`
- `pub fn align($($receiver)* self, fill: char, alignment: Alignment) -> $result $(ensures`
- `pub fn flags($($receiver)* self, has_plus: bool, is_alternate: bool, has_zero: bool) -> $result $(ensures`
- `pub fn width($($receiver)* self, width: usize) -> $result $(ensures`
- `pub fn width_from($($receiver)* self, width: &usize) -> $result $(ensures`
- `pub fn precision($($receiver)* self, precision: usize) -> $result $(ensures`
- `pub fn precision_from($($receiver)* self, precision: &usize) -> $result $(ensures`
- `pub fn in_lower_hex($($receiver)* self) -> $result $(ensures`
- `pub fn in_upper_hex($($receiver)* self) -> $result $(ensures`
- `pub(super) use option_methods`
- `impl<'a> Arguments<'a>`
- `pub(crate) fn finish(self) -> (String, Result)` [contract]
- `pub fn format(arguments: Arguments<'_>) -> String panics_only_if` [contract]
- `pub(crate) fn spell<T: Display>(value: &T) -> String total_if` [contract]
- `impl Display for Arguments<'_>`

### std/src/fmt/errors.rt
- `impl Display for Error`
- `impl Display for Infallible`
- `impl Debug for Infallible`
- `impl Display for TryFromIntError`
- `impl Debug for TryFromIntError`
- `impl Display for TryFromSliceError`
- `impl Debug for TryFromSliceError`
- `impl Display for ParseFloatError`
- `impl Debug for ParseFloatError`
- `impl Debug for FloatErrorKind`
- `impl Debug for FpCategory`
- `impl Display for ParseIntError`
- `impl Debug for ParseIntError`
- `impl Debug for IntErrorKind`
- `impl Display for Utf8Error`
- `impl Debug for Utf8Error`
- `impl Display for FromUtf8Error`
- `impl Debug for FromUtf8Error`

### std/src/fmt/float/plain.rt
- `pub(super) fn show_f32<W: Write>(f: &mut Formatter<'_, W>, value: f32) -> Result specs.fmt.Writes W-Write.written W-Write.failed (specs.float_digits.text specs.float_digits.binary32 (specs.bits.of_f32 value)) f.old f.new result }` [contract]
- `pub(super) fn show_f64<W: Write>(f: &mut Formatter<'_, W>, value: f64) -> Result specs.fmt.Writes W-Write.written W-Write.failed (specs.float_digits.text specs.float_digits.binary64 (specs.f64.to_bits value)) f.old f.new result }` [contract]
- `pub(crate) fn write_zeros<W: Write>(f: &mut Formatter<'_, W>, mut count: usize) -> Result specs.fmt.Writes W-Write.written W-Write.failed (specs.str.repeated count [ specs.decimal.digit 0 ]) f.old f.new result }` [contract]

### std/src/fmt/float.rt
- `pub(super) mod plain`
- `pub(super) fn show_f32<W: Write>(f: &mut Formatter<'_, W>, value: f32) -> Result specs.fmt.Writes W-Write.written W-Write.failed (specs.float_digits.text specs.float_digits.binary32 (specs.bits.of_f32 value)) f.old f.new result }` [contract]
- `pub(super) fn show_f64<W: Write>(f: &mut Formatter<'_, W>, value: f64) -> Result specs.fmt.Writes W-Write.written W-Write.failed (specs.float_digits.text specs.float_digits.binary64 (specs.f64.to_bits value)) f.old f.new result }` [contract]
- `pub(super) enum Float`
- `impl Float`
- `pub(super) fn show<W: Write>(self, f: &mut Formatter<'_, W>, notation: Notation) -> Result` [contract]
- `pub(super) enum Notation`
- `impl Notation`

### std/src/fmt/formatter.rt
- `pub(super) const GATHERED_BYTES: usize = 128`
- `pub enum Alignment`
- `pub struct Options`
- `impl Options`
- `pub(super) fn new() -> Options specs.fmt.has_no_options result.width result.precision result.debug_radix (result.has_plus || result.is_alternate) ≡ true }` [contract]
- `pub struct Formatter<'a, W = String>`
- `impl<'a, W> Model for Formatter<'a, W>`
- `impl<'a, W> Formatter<'a, W>`
- `pub(super) fn new(out: &'a mut W, options: Options) -> Self result.is_plain ≡ specs.fmt.has_no_options options.width options.precision options.debug_radix (options.has_plus || options.is_alternate) }` [contract]
- `pub(crate) fn plain(out: &'a mut W) -> Self`
- `pub(super) fn close(self)` [contract]
- `pub(super) fn is_plain(&self) -> bool` [contract]
- `pub fn fill(&self) -> char`
- `pub fn align(&self) -> Option<Alignment>`
- `pub fn sign_plus(&self) -> bool` [contract]
- `pub fn alternate(&self) -> bool` [contract]
- `pub fn sign_aware_zero_pad(&self) -> bool`
- `pub fn width(&self) -> Option<usize>` [contract]
- `pub fn precision(&self) -> Option<usize>` [contract]
- `pub(super) fn debug_radix(&self) -> Radix` [contract]
- `pub(super) fn options(&self) -> Options self.now.is_plain ≡ true → specs.fmt.has_no_options result.width result.precision result.debug_radix (result.has_plus || result.is_alternate) ≡ true }` [contract]
- `pub(super) fn replace_options(&mut self, options: Options) -> Options self.old.is_plain ≡ true → (specs.fmt.has_no_options result.width result.precision result.debug_radix (result.has_plus || result.is_alternate) ≡ true) × (self.new.is_plain ≡ specs.fmt.has_no_options options.width options.precision options.debug_radix (options.has_plus || options.is_alternate)) }` [contract]
- `pub fn write_fmt<A: Drop>(&mut self, arguments: A) -> Result where W: Takes<A>, specs.fmt.is_stated (W-Takes.shows arguments) ≡ true → specs.fmt.WritesSome W-Write.written W-Write.failed (specs.fmt.Fits (W-Takes.shows arguments)) self.old self.new result }` [contract]
- `pub(super) fn sign(&self, is_nonnegative: bool) -> &'static str`
- `pub(super) fn indent(&mut self)` [contract]
- `pub(super) fn outdent(&mut self)` [contract]
- `impl<W: Write> Formatter<'_, W>`
- `pub fn write_str(&mut self, text: &str) -> Result` [contract]
- `pub(crate) fn call_fmt<T: Display>(&mut self, value: &T) -> Result specs.fmt.is_stated (T-Display.shows value.now) ≡ true → specs.fmt.WritesSome W-Write.written W-Write.failed (specs.fmt.Fits (T-Display.shows value.now)) self.old self.new result }` [contract]
- `pub(super) fn write_any(&mut self, text: &str) -> Result` [contract]
- `pub(crate) fn write_message(&mut self, text: &str) -> Result` [contract]
- `pub(crate) fn pad_message(&mut self, text: &str) -> Result` [contract]
- `pub fn pad(&mut self, text: &str) -> Result` [contract]
- `pub fn pad_integral(&mut self, is_nonnegative: bool, prefix: &str, digits: &str) -> Result specs.fmt.Writes W-Write.written W-Write.failed (cond is_nonnegative digits.now (specs.decimal.minus ∷ digits.now)) self.old self.new result }` [contract]
- `pub(super) fn pad_number(&mut self, sign: &str, prefix: &str, digits: &str) -> Result specs.fmt.Writes W-Write.written W-Write.failed (sign.now ++ (prefix.now ++ digits.now)) self.old self.new result }` [contract]
- `pub(super) fn pad_before(&mut self, count: usize, default: Alignment) -> core::result::Result<usize, super::Error>` [contract]
- `pub(super) fn repeat(&mut self, character: char, mut count: usize) -> Result` [contract]
- `impl<W: Write> Write for Formatter<'_, W>`
- `impl Formatter<'_>`
- `pub(super) fn push_str(&mut self, text: &str) specs.fmt.Writes` [contract]
- `pub(super) fn push(&mut self, character: char)`

### std/src/fmt/functions.rt
- `pub fn write<'a, A: Drop>(mut out: &'a mut dyn Write, arguments: A) -> Result where &'a mut dyn Write: Takes<A>,`
- `pub struct FromFn<F>(F)`
- `pub fn from_fn<F: Fn(&mut Formatter<'_>) -> Result>(function: F) -> FromFn<F>`
- `impl<F: Fn(&mut Formatter<'_>) -> Result + Unconditional> Display for FromFn<F>`
- `impl<F: Fn(&mut Formatter<'_>) -> Result + Unconditional> Debug for FromFn<F>`

### std/src/fmt/integer/exponent.rt
- macro `with_exponent!`
- `impl $name for $unsigned`
- `impl $name for $signed`
- `pub(crate) fn significand(digits: &[u8], precision: Option<usize>) -> String` [contract]
- `pub(crate) fn push_digits(text: &mut String, digits: &[u8])` [contract]
- `pub(crate) fn push_zeros(text: &mut String, mut count: usize)` [contract]

### std/src/fmt/integer/wide.rt
- `pub(crate) fn show_signed<W: Write>(f: &mut Formatter<'_, W>, value: i128, mask: u128, radix: Radix) -> Result radix ≡ types.fmt-integer-Radix.Decimal → specs.fmt.Writes W-Write.written W-Write.failed (specs.decimal.of_integer value) f.old f.new result } let writes = λ (is_upper : Bool) (bits : ℕ). specs.fmt.WritesSome W-Write.written W-Write.failed (specs.fmt.signed (specs.writing.in_bits is_upper bits) value) f.old f.new result in elim radix [ | types.fmt-integer-Radix.Binary ↦ writes false 1 | types.fmt-integer-Radix.Octal ↦ writes false 3 | types.fmt-integer-Radix.Decimal ↦ ⊤ | types.fmt-integer-Radix.LowerHex ↦ writes false 4 | types.fmt-integer-Radix.UpperHex ↦ writes true 4 ] }` [contract]
- `pub(crate) fn show<W: Write>(f: &mut Formatter<'_, W>, is_nonnegative: bool, magnitude: u128, radix: Radix) -> Result let digits = specs.decimal.of_natural magnitude in radix ≡ types.fmt-integer-Radix.Decimal → specs.fmt.Writes W-Write.written W-Write.failed (cond is_nonnegative digits (specs.decimal.minus ∷ digits)) f.old f.new result } let writes = λ (is_upper : Bool) (bits : ℕ). is_nonnegative ≡ true → specs.fmt.Writes W-Write.written W-Write.failed (specs.writing.in_bits is_upper bits magnitude) f.old f.new result in elim radix [ | types.fmt-integer-Radix.Binary ↦ writes false 1 | types.fmt-integer-Radix.Octal ↦ writes false 3 | types.fmt-integer-Radix.Decimal ↦ ⊤ | types.fmt-integer-Radix.LowerHex ↦ writes false 4 | types.fmt-integer-Radix.UpperHex ↦ writes true 4 ] }` [contract]
- `pub(super) fn spell_decimal(buffer: &mut [u8`

### std/src/fmt/integer.rt
- `pub(super) mod exponent`
- `pub(super) mod wide`
- `pub(super) enum Radix`
- `pub(super) fn show_signed<W: Write>(f: &mut Formatter<'_, W>, value: i64, mask: u64, radix: Radix) -> Result radix ≡ types.fmt-integer-Radix.Decimal → specs.fmt.Writes W-Write.written W-Write.failed (specs.decimal.of_integer value) f.old f.new result } let writes = λ (is_upper : Bool) (bits : ℕ). specs.fmt.WritesSome W-Write.written W-Write.failed (specs.fmt.signed (specs.writing.in_bits is_upper bits) value) f.old f.new result in elim radix [ | types.fmt-integer-Radix.Binary ↦ writes false 1 | types.fmt-integer-Radix.Octal ↦ writes false 3 | types.fmt-integer-Radix.Decimal ↦ ⊤ | types.fmt-integer-Radix.LowerHex ↦ writes false 4 | types.fmt-integer-Radix.UpperHex ↦ writes true 4 ] }` [contract]
- `pub(super) fn show<W: Write>(f: &mut Formatter<'_, W>, is_nonnegative: bool, magnitude: u64, radix: Radix) -> Result let digits = specs.decimal.of_natural magnitude in radix ≡ types.fmt-integer-Radix.Decimal → specs.fmt.Writes W-Write.written W-Write.failed (cond is_nonnegative digits (specs.decimal.minus ∷ digits)) f.old f.new result } let writes = λ (is_upper : Bool) (bits : ℕ). is_nonnegative ≡ true → specs.fmt.Writes W-Write.written W-Write.failed (specs.writing.in_bits is_upper bits magnitude) f.old f.new result in elim radix [ | types.fmt-integer-Radix.Binary ↦ writes false 1 | types.fmt-integer-Radix.Octal ↦ writes false 3 | types.fmt-integer-Radix.Decimal ↦ ⊤ | types.fmt-integer-Radix.LowerHex ↦ writes false 4 | types.fmt-integer-Radix.UpperHex ↦ writes true 4 ] }` [contract]
- `impl Radix`

### std/src/fmt/iterators.rt
- macro `by_fields!`
- `impl<$($parameter),*> Debug for $Type<$($parameter),*> where $($shown: Debug,)*`
- `impl<I: Debug> Debug for StepBy<I>`
- `impl<I: Debug, U: Debug> Debug for Flatten<I, U>`
- `impl<I: Debug, U: Debug> Debug for Flattening<'_, I, U>`
- `impl<T: Debug> Debug for Wrapped<'_, T>`
- `impl<F> Debug for OnceWith<F>`
- `impl<T: Debug> Debug for option::IntoIter<T>`
- `impl<T: Debug, const N: usize> Debug for array::IntoIter<T, N>`
- `impl Debug for Bytes<'_>`
- `impl<T: Debug, const N: usize> Debug for ArrayWindows<'_, T, N>`
- macro `cutting!`
- `impl<T: Debug> Debug for $Type<'_, T>`
- macro `splitting!`
- `impl<T: Debug, P> Debug for $Type<'_, T, P>`
- `impl<T: Debug, P> Debug for ChunkBy<'_, T, P>`

### std/src/fmt/numbers.rt
- macro `in_bits!`
- `impl $name for $type`
- macro `integers!`
- macro `decimals!`
- `impl Display for $unsigned`
- `impl Display for $signed`
- `impl Debug for $unsigned`
- `impl Debug for $signed`
- `impl Display for f32`
- `impl Debug for f32`
- `impl Display for f64`
- `impl Debug for f64`
- macro `with_exponent!`
- `impl $name for $float`

### std/src/fmt/packed.rt
- `pub(super) struct Count`
- `impl Model for Count`
- `impl Count`
- `pub(super) fn none() -> Count` [contract]
- `pub(super) fn of(count: usize) -> Count`
- `pub(super) fn get(self) -> Option<usize>` [contract]
- `pub(super) struct Placing`
- `impl Placing`
- `pub(super) fn new() -> Placing`
- `pub(super) fn alignment(self) -> Option<Alignment>`
- `pub(super) fn has_zero(self) -> bool`
- `pub(super) fn with_alignment(self, alignment: Alignment) -> Placing`
- `pub(super) fn with_zero(self, has_zero: bool) -> Placing`

### std/src/fmt/pieces.rt
- `pub use crate::fmt::Alignment`
- `pub trait Takes<P>: Write`
- `pub trait Pieces`
- `pub struct Start`
- `impl<W: Write> Takes<Start> for W`
- `impl Pieces for Start`
- `pub struct Hole<P, T, O = ()>`
- `impl<P, T: Display, W: Takes<P>> Takes<Hole<P, T>> for W`
- `impl<P, T: Display, W: Takes<P>> Takes<Hole<P, T, Options>> for W`
- `impl<P, T, O> Pieces for Hole<P, T, O>`
- `pub struct Arguments<P, O = ()>`
- `impl<'a, P, W: Takes<P>> Takes<&'a Arguments<P>> for W`
- `impl<P> Display for Arguments<P> where String: Takes<P>,`
- `impl<P> Debug for Arguments<P> where String: Takes<P>,`
- `pub fn format<A: Drop>(arguments: A) -> String where String: Takes<A>, specs.fmt.is_stated (String-Takes.shows arguments) ≡ true → specs.fmt.is_stated (String-Write.failed []) ≡ true → specs.fmt.AppendsSome String-Write.written (specs.fmt.Fits (String-Takes.shows arguments)) [] result }` [contract]
- `pub trait AnyArguments`
- `impl<P: Pieces> AnyArguments for Arguments<P> where String: Takes<P>,`
- `impl<'a, W: Write> Takes<&'a dyn AnyArguments> for W`
- `impl Display for &dyn AnyArguments`
- `impl Debug for &dyn AnyArguments`
- `impl Arguments<Start>`
- `pub fn new(start: &'static str) -> Self` [contract]
- macro `hole_for!`
- `pub struct $wrapper<'a, T>`
- `unsafe impl<#[may_dangle] 'a, level m, #[may_dangle] T> Drop<m> for $wrapper<'a, T>`
- `impl<P, O> Arguments<P, O>`
- `pub fn $method<'a, T: $trait_name>( self, value: &'a T, after: &'static str, ) -> Arguments<Hole<P, $wrapper<'a, T>, O>> (result.pieces.before ≡ self.pieces) × (result.pieces.value.value.now ≡ value.now) × (result.pieces.options ≡ self.options) × (result.pieces.after.now ≡ after.now) }` [contract]
- `impl<T: Debug> Display for ByDebug<'_, T>`
- `impl<T: Binary> Display for ByBinary<'_, T>`
- `impl<T: Octal> Display for ByOctal<'_, T>`
- `impl<T: LowerHex> Display for ByLowerHex<'_, T>`
- `impl<T: UpperHex> Display for ByUpperHex<'_, T>`
- `impl<T: LowerExp> Display for ByLowerExp<'_, T>`
- `impl<T: UpperExp> Display for ByUpperExp<'_, T>`
- `impl<T: Pointer> Display for ByPointer<'_, T>`
- `impl<P, O> Arguments<P, O>`
- `pub fn display<'a, T: Display>( self, value: &'a T, after: &'static str, ) -> Arguments<Hole<P, &'a T, O>> (result.pieces.before ≡ self.pieces) × (result.pieces.value.now ≡ value.now) × (result.pieces.options ≡ self.options) × (result.pieces.after.now ≡ after.now) }` [contract]
- `impl<P> Arguments<P>`
- `pub fn as_str(&self) -> Option<&'static str> where P: Pieces,` [contract]
- `pub fn to_string(&self) -> String where String: Takes<P>, specs.fmt.is_stated (String-Takes.shows self.now.pieces) ≡ true → specs.fmt.is_stated (String-Write.failed []) ≡ true → specs.fmt.AppendsSome String-Write.written (specs.fmt.Fits (String-Takes.shows self.now.pieces)) [] result }` [contract]
- `impl<P> Arguments<P, Options>`
- macro `option_methods!`
- `impl<P> Arguments<P, $O>`
- `pub fn align(self, fill: char, alignment: Alignment) -> Arguments<P, Options>` [contract]
- `pub fn flags(self, has_plus: bool, is_alternate: bool, has_zero: bool) -> Arguments<P, Options>` [contract]
- `pub fn width(self, width: usize) -> Arguments<P, Options>` [contract]
- `pub fn width_from(self, width: &usize) -> Arguments<P, Options>` [contract]
- `pub fn precision(self, precision: usize) -> Arguments<P, Options>` [contract]
- `pub fn precision_from(self, precision: &usize) -> Arguments<P, Options>` [contract]
- `pub fn in_lower_hex(self) -> Arguments<P, Options>` [contract]
- `pub fn in_upper_hex(self) -> Arguments<P, Options>` [contract]

### std/src/fmt/pointers.rt
- `pub trait Pointer`
- macro `raw_pointers!`
- `impl<T> $name for *const T`
- `impl<T> $name for *mut T`
- `impl<T> $name for NonNull<T>`
- `impl<T> $name for AtomicPtr<T>`
- macro `to_their_value!`
- `impl<$($generics)*> Pointer for $type`
- `impl<F: FnPtr + Copy> Pointer for F`
- `impl<F: FnPtr + Copy> Debug for F`
- `impl<T> Pointer for &[T]`
- `impl<T> Pointer for &mut [T]`
- `impl Pointer for &str`

### std/src/fmt/printing.rt
- macro `start!`
- `pub mod $module`
- `pub use crate::fmt::Alignment`
- `pub use core::option::Option`
- `pub struct Arguments`
- `impl Arguments`
- `pub fn begin<'a>(room: &'a mut Option<super::Printer>, start: &str) -> &'a mut super::Printer`
- `pub struct Printer`
- `impl Printer`
- `pub(crate) fn new(stream: &'static Stream) -> Printer`
- `pub fn print(&mut self)`
- `pub(crate) fn finish(&mut self) -> shared_stream::Result<()>` [contract]
- `impl Write for Printer`
- `impl Printer`
- `pub fn display<T: Display>(&mut self, value: &T, after: &str) -> &mut Printer`
- macro `show_by!`
- `impl Printer`
- `pub fn $method<T: $trait_name>(&mut self, value: &T, after: &str) -> &mut Printer`

### std/src/fmt/quoted.rt
- `pub(super) fn show(f: &mut Formatter<'_>, text: &str) -> Result` [contract]
- `pub(crate) fn show_inside(f: &mut Formatter<'_>, mut rest: &str) -> Result specs.fmt.Shows (λ bytes. (characters : List ℕ) × specs.utf8.Encodes characters rest.now × specs.debug.all_escaped characters bytes) f.old f.new result }` [contract]

### std/src/fmt/slices.rt
- `impl<T: Debug> Debug for core::slice::Iter<'_, T>`
- `impl<T: Debug> Debug for core::slice::IterMut<'_, T>`
- `impl Debug for core::slice::GetDisjointMutError`
- `impl Display for core::slice::GetDisjointMutError`
- `impl Debug for core::alloc::AllocError`
- `impl Display for core::alloc::AllocError`

### std/src/fmt/targets.rt
- `impl<T: Display> Display for &T`
- `impl<T: Display> Display for &mut T`
- `impl<T: Display, A: Allocator> Display for Box<T, A>`
- `impl<T: Debug> Debug for &T`
- `impl<T: Debug> Debug for &mut T`
- `impl<T: Debug, A: Allocator> Debug for Box<T, A>`
- `impl<T: Display> Display for PinBox<T>`
- `impl<T: Debug> Debug for PinBox<T>`
- `impl<T: Display> Display for &pin const T`
- `impl<T: Debug> Debug for &pin const T`
- `impl<T: Binary> Binary for &T`
- `impl<T: Octal> Octal for &T`
- `impl<T: LowerHex> LowerHex for &T`
- `impl<T: UpperHex> UpperHex for &T`
- `impl<T: LowerExp> LowerExp for &T`
- `impl<T: UpperExp> UpperExp for &T`
- macro `through_owners!`
- `impl<T: $name> $name for &mut T`
- `impl<T: $name, A: Allocator> $name for Box<T, A>`
- macro `shown_as_target!`
- `impl<T: Display> Display for $pointer`
- `impl<T: Debug> Debug for $pointer`

### std/src/fmt/text.rt
- `impl Display for Escape`
- `impl Display for Escapes<'_>`
- `impl Display for ascii::EscapeDefault`
- `impl Display for EscapeAscii<'_>`
- `impl Debug for Chars<'_>`
- `impl Debug for CharIndices<'_>`
- macro `shown_as!`
- `impl<$($parameter)?> Debug for $type`
- macro `messages!`
- `impl Display for $type`
- `impl Debug for DecodeUtf16Error`
- `impl Display for DecodeUtf16Error`
- `impl Debug for ParseCharError`
- `impl Display for ParseCharError`

### std/src/fmt/values.rt
- `impl<T> Debug for PhantomData<T>`
- `impl Debug for PhantomPinned`
- `impl<T> Debug for Discriminant<T>`
- `impl<T: Debug> Debug for ManuallyDrop<T>`
- `impl<B: Debug, C: Debug> Debug for ControlFlow<B, C>`
- `impl<T: Debug> Debug for Poll<T>`
- `impl Debug for Layout`
- `impl Debug for LayoutError`
- `impl Display for LayoutError`
- `impl<T: Debug> Debug for Ready<T>`
- macro `as_word!`
- `impl<$parameter> Debug for $Type<$parameter>`
- macro `by_name!`
- `impl<$($parameters)*> Debug for $type`

### std/src/fmt/wrappers.rt
- macro `non_zero!`
- `impl $Trait for NonZero<$T>`
- macro `shown_as_integer!`
- `impl<T: $Trait> $Trait for Wrapping<T>`
- `impl<T: $Trait> $Trait for Saturating<T>`

### std/src/fmt.rt
- `pub mod derived`
- `pub mod eager`
- `pub mod pieces`
- `pub mod printing`
- `pub use builders::`
- `pub use formatter::`
- `pub use functions::`
- `pub use pieces::format`
- `pub use pointers::Pointer`
- `pub(crate) use eager::spell`
- `pub(crate) use quoted::show_inside`
- `pub use crate::Debug`
- `pub struct Error`
- `pub type Arguments<'a> = &'a dyn pieces::AnyArguments`
- `pub type Result = core::result::Result<(), Error>`
- `pub trait Display`
- `pub(crate) fn write_fmt<W: Write + Takes<A>, A: Drop>(out: &mut W, arguments: A) -> Result W-Takes.is_faithful arguments ≡ true → specs.fmt.is_stated (W-Write.failed out.old) ≡ true → specs.fmt.Reports (W-Write.failed out.new) result } total_if` [contract]
- `pub(crate) fn impl_failed() -> ! panics_only_if` [contract]
- `pub trait Debug`
- macro `notations!`
- `pub trait $name`
- `pub trait Write`
- `pub trait DynDisplay`
- `pub trait DynDebug`
- `pub trait DynWrite`
- `impl Write for String`
- `impl<W: Write> Write for &mut W`
- `impl Display for &str`
- `impl Debug for &str`
- `impl Display for String`
- `impl Debug for String`
- `impl Display for char`
- `impl Debug for char`
- `pub(crate) fn escape(f: &mut Formatter<'_>, character: char, quote: char) -> Result` [contract]
- `impl Display for CaseMapping`
- `impl Display for bool`
- `impl Debug for bool`
- `impl Debug for ()`
- `impl Debug for Ordering`
- `impl Debug for core::any::TypeId`
- `impl Debug for Duration`
- `impl Debug for TryFromFloatSecsError`
- `impl Display for TryFromFloatSecsError`
- macro `atomics!`
- `impl Debug for $A`
- `impl Debug for atomic::Ordering`
- `impl<T: Debug> Debug for Reverse<T>`
- macro `shown_by_field!`
- `impl<$($ty: Debug,)* $($rest: DebugFields)?> DebugFields for ($($ty,)* $($rest)?)`
- `impl<$($ty: Debug,)* $($rest: DebugFields)?> Debug for ($($ty,)* $($rest)?)`
- `impl<T: Debug> Debug for Option<T>`
- `impl<T: Debug, E: Debug> Debug for core::result::Result<T, E>`
- `impl<T: Debug> Debug for Range<T>`
- `impl<T: Debug> Debug for RangeInclusive<T>`
- `impl<T: Debug> Debug for RangeFrom<T>`
- `impl<T: Debug> Debug for RangeTo<T>`
- `impl<T: Debug> Debug for RangeToInclusive<T>`
- `impl Debug for RangeFull`
- `impl<T: Debug> Debug for Bound<T>`
- `impl<T: Debug> Debug for &[T]`
- `impl<T: Debug> Debug for &mut [T]`
- `impl<T: Debug, const N: usize> Debug for [T`
- `impl<T: Lanes<N> + Debug, const N: usize> Debug for Simd<T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<T: MaskLanes<N>, const N: usize> Debug for Mask<T, N> where LaneCount<N>: SupportedLaneCount,`
- `impl<T: Debug, A: Allocator> Debug for Vec<T, A>`
- `pub(crate) struct Absent(pub(crate) &'static str)`
- `impl Debug for Absent`
- `impl<T: Copy + Debug> Debug for Cell<T>`
- `impl<T: Debug> Debug for RefCell<T>`
- `impl<T: Debug> Debug for OnceCell<T>`
- `impl Debug for BorrowError`
- `impl Display for BorrowError`
- `impl Debug for BorrowMutError`
- `impl Display for BorrowMutError`

### std/src/fs/arguments.rt
- `pub trait AsPath`
- `impl AsPath for &str`
- `impl AsPath for String`
- `impl<P: AsPath> AsPath for &P`
- `impl AsPath for RefPath<'_>`
- `impl AsPath for PathBuf`
- `impl AsPath for RefOsStr<'_>`
- `impl AsPath for OsString`
- `impl AsPath for CowPath<'_>`
- `impl AsPath for Component<'_>`
- `pub trait AsBytes`
- `impl AsBytes for &[u8]`
- `impl<const N: usize> AsBytes for [u8`
- `impl AsBytes for Vec<u8>`
- `impl AsBytes for &str`
- `impl AsBytes for String`
- `impl<const N: usize> AsBytes for &[u8`
- `impl AsBytes for &Vec<u8>`
- `impl AsBytes for &String`

### std/src/fs/attributes.rt
- `pub struct FileType(pub(super) u32)`
- `impl FileType`
- `pub fn is_dir(&self) -> bool`
- `pub fn is_file(&self) -> bool`
- `pub fn is_symlink(&self) -> bool`
- `pub trait FileTypeExt`
- `impl FileTypeExt for FileType`
- `impl Debug for FileType`
- `pub struct Permissions`
- `impl Permissions`
- `pub fn readonly(&self) -> bool`
- `pub fn set_readonly(&mut self, readonly: bool)`
- `pub trait PermissionsExt`
- `impl PermissionsExt for Permissions`
- `pub fn set_permissions<P: AsPath + Drop>(path: P, permissions: Permissions) -> io::Result<()>`

### std/src/fs/control.rt
- `impl File`
- `pub fn set_len(&self, size: u64) -> io::Result<()>`
- `pub fn set_permissions(&self, permissions: Permissions) -> io::Result<()>`
- `pub fn sync_all(&self) -> io::Result<()>`
- `pub fn sync_data(&self) -> io::Result<()>`
- `pub fn lock(&self) -> io::Result<()>`
- `pub fn lock_shared(&self) -> io::Result<()>`
- `pub fn try_lock(&self) -> Result<(), TryLockError>`
- `pub fn try_lock_shared(&self) -> Result<(), TryLockError>`
- `pub fn unlock(&self) -> io::Result<()>`
- `pub(super) fn to_offset(offset: u64) -> io::Result<usize>`
- `pub fn copy<P: AsPath + Drop, Q: AsPath + Drop>(from: P, to: Q) -> io::Result<u64>`
- `pub enum TryLockError`
- `impl From<TryLockError> for Error`
- `impl Debug for TryLockError`
- `impl Display for TryLockError`
- `impl error::Error for TryLockError`

### std/src/fs/create.rt
- `impl File`
- `pub fn create_dir<P: AsPath + Drop>(path: P) -> io::Result<()> panics_only_if`

### std/src/fs/directory.rt
- `pub(super) const O_DIRECTORY: u32 = 0o200000`
- `pub fn read_dir<P: AsPath + Drop>(path: P) -> io::Result<ReadDir>`
- `impl Drop for Directory`
- `pub struct ReadDir`
- `impl ReadDir`
- `pub(super) fn new(descriptor: u32, path: RefPath<'_>) -> ReadDir`
- `impl Iterator for ReadDir`
- `impl Drop for ReadDir`
- `impl Debug for ReadDir`
- `pub struct DirEntry`
- `impl DirEntry`
- `pub fn file_name(&self) -> OsString`
- `pub fn path(&self) -> PathBuf`
- `pub fn metadata(&self) -> io::Result<Metadata>`
- `pub fn file_type(&self) -> io::Result<FileType>`
- `pub trait DirEntryExt`
- `impl DirEntryExt for DirEntry`
- `impl Drop for DirEntry`
- `impl Debug for DirEntry`
- `pub struct Names<'a>`
- `impl<'a> Names<'a>`
- `pub fn new(entries: &'a [u8]) -> Names<'a>`
- `impl<'a> Iterator for Names<'a>`

### std/src/fs/extended.rt
- `pub(super) const AT_EMPTY_PATH: u32 = 0x1000`
- `pub(super) const AT_SYMLINK_NOFOLLOW: u32 = 0x100`
- `pub(super) fn status(directory: u32, path: &[u8], flags: u32) -> Option<Result<Metadata, Errno>> panics_only_if` [contract]
- `pub(super) fn described(answer: Result<Metadata, Errno>) -> io::Result<Metadata>`

### std/src/fs/file/access.rt
- `pub struct AnyAccess`
- `unsafe impl<level l> Owns for AnyAccess logic l`
- `impl AnyAccess`
- `pub(crate) fn new(file: File) -> AnyAccess specs.fs.MayGoOn File-ghosts.allows file.session (specs.access.IsAnyAccess file.descriptor) }` [contract]
- `pub(crate) fn into_file(self) -> File specs.fs.MayGoOn File-ghosts.allows self.session (specs.access.IsAnyAccess self.descriptor) }` [contract]
- `impl Drop for AnyAccess`
- `impl File`
- `pub(crate) fn seek_once(&mut self, position: SeekFrom) -> io::Result<u64> panics_only_if` [contract]

### std/src/fs/file/calls.rt
- `impl File`
- `pub(crate) fn adopt(descriptor: u32) -> File`
- `pub(crate) fn descriptor(&self) -> u32`
- `pub(super) fn call_read(&mut self, buffer: &mut [u8]) -> Result<usize, Errno> specs.fs.MayDo File-ghosts.allows self.old.session (specs.fs.IsRead self.old.descriptor (length buffer.old)) } (call : specs.io.Exchange) × specs.fs.IsRead self.old.descriptor (length buffer.old) call × specs.fs.Made self.old call self.new × specs.io.StartsWith buffer.new call × (result ≡ specs.io.decode Ok (λ error. Err (record` [contract]
- `pub(super) fn call_write(&mut self, bytes: &[u8]) -> Result<usize, Errno> specs.fs.MayDo File-ghosts.allows self.old.session (specs.fs.IsWrite self.old.descriptor bytes.now) } (call : specs.io.Exchange) × specs.fs.IsWrite self.old.descriptor bytes.now call × specs.fs.Made self.old call self.new × (result ≡ specs.io.decode Ok (λ error. Err (record` [contract]
- `pub(super) fn call_status(&mut self, status: &mut [u8]) -> Result<usize, Errno> specs.fs.MayDo File-ghosts.allows self.old.session (specs.status.IsStatus self.old.descriptor) } (call : specs.io.Exchange) × specs.status.IsStatus self.old.descriptor call × specs.fs.Made self.old call self.new × specs.status.Fills status.new call × (result ≡ specs.io.decode Ok (λ error. Err (record` [contract]
- `pub(super) fn call_close(self) -> Result<usize, Errno> (call : specs.io.Exchange) × specs.fs.IsClose self.descriptor call × specs.fs.IsOver (specs.fs.after self.session call) × (result ≡ specs.io.decode Ok (λ error. Err (record` [contract]
- `pub(super) fn open_with(path: &[u8], flags: u32, mode: u32) -> Result<File, Errno> panics_only_if` [contract]

### std/src/fs/file/offsets.rt
- `pub trait FileExt`
- `impl FileExt for File`

### std/src/fs/file/other_calls.rt
- `pub(super) const SEEK_SET: u32 = 0`
- `pub(super) const SEEK_CUR: u32 = 1`
- `pub(super) const SEEK_END: u32 = 2`
- `impl File`
- `pub(super) fn call_sync(&mut self) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsSync self.old.descriptor) } specs.control.Did self.old self.new (specs.control.IsSync self.old.descriptor) λ call. specs.linux.Gave call [] result } panics_only_if` [contract]
- `pub(super) fn call_data_sync(&mut self) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsDataSync self.old.descriptor) } specs.control.Did self.old self.new (specs.control.IsDataSync self.old.descriptor) λ call. specs.linux.Gave call [] result } panics_only_if` [contract]
- `pub(super) fn call_resize(&mut self, size: usize) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsResize self.old.descriptor size) } specs.control.Did self.old self.new (specs.control.IsResize self.old.descriptor size) λ call. specs.linux.Gave call [] result } panics_only_if` [contract]
- `pub(super) fn call_seek(&mut self, offset: usize, origin: u32) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsSeek self.old.descriptor offset origin) } specs.control.Did self.old self.new (specs.control.IsSeek self.old.descriptor offset origin) λ call. specs.linux.Gave call [] result } panics_only_if` [contract]
- `pub(super) fn call_read_at(&mut self, buffer: &mut [u8], offset: usize) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsReadAt self.old.descriptor (length buffer.old) offset) } specs.control.Did self.old self.new (specs.control.IsReadAt self.old.descriptor (length buffer.old) offset) λ call. specs.linux.Gave call [ (buffer.old, buffer.new) ] result } panics_only_if` [contract]
- `pub(super) fn call_write_at(&mut self, bytes: &[u8], offset: usize) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsWriteAt self.old.descriptor bytes.now offset) } specs.control.Did self.old self.new (specs.control.IsWriteAt self.old.descriptor bytes.now offset) λ call. specs.linux.Gave call [] result } panics_only_if` [contract]
- `pub(super) fn call_read_entries(&mut self, buffer: &mut [u8], size: u32) -> isize specs.fs.MayDo File-ghosts.allows self.old.session (specs.control.IsListing self.old.descriptor size) } specs.control.Did self.old self.new (specs.control.IsListing self.old.descriptor size) λ call. specs.linux.Gave call [ (buffer.old, buffer.new) ] result } panics_only_if` [contract]
- `pub(super) fn to_count(answer: isize) -> io::Result<usize>` [contract]
- `pub(super) fn to_unit(answer: isize) -> io::Result<()>` [contract]
- `pub(super) fn to_position(answer: isize) -> io::Result<usize>` [contract]

### std/src/fs/file/permits.rt
- `pub struct AnyRead`
- `unsafe impl<level l> Owns for AnyRead logic l`
- `impl AnyRead`
- `pub(crate) fn new(file: File) -> AnyRead` [contract]
- `pub(crate) fn into_file(self) -> File` [contract]
- `impl Drop for AnyRead`
- `pub struct AnyWrite`
- `unsafe impl<level l> Owns for AnyWrite logic l`
- `impl AnyWrite`
- `pub(crate) fn new(file: File) -> AnyWrite` [contract]
- `pub(crate) fn into_file(self) -> File` [contract]
- `impl Drop for AnyWrite`
- `pub struct AnyScan`
- `unsafe impl<level l> Owns for AnyScan logic l`
- `impl AnyScan`
- `pub(crate) fn new(session: StdinSession) -> AnyScan` [contract]
- `pub(crate) fn into_session(self) -> StdinSession` [contract]
- `impl Drop for AnyScan`
- `pub struct AnyPrint`
- `unsafe impl<level l> Owns for AnyPrint logic l`
- `impl AnyPrint`
- `pub(crate) fn new(session: StdoutSession) -> AnyPrint` [contract]
- `pub(crate) fn into_session(self) -> StdoutSession` [contract]
- `impl Drop for AnyPrint`

### std/src/fs/file/shared.rt
- `impl Read for &File`
- `impl Write for &File`
- `impl Seek for &File`
- `impl Read for Arc<File>`
- `impl Write for Arc<File>`
- `impl Seek for Arc<File>`

### std/src/fs/file.rt
- `pub(crate) mod access`
- `pub(crate) mod offsets`
- `pub(crate) mod permits`
- `pub(super) const AT_FDCWD: u32 = 0xffff_ff9c`
- `pub(super) const O_WRONLY: u32 = 0o1`
- `pub(super) const O_RDWR: u32 = 0o2`
- `pub(super) const O_CREAT: u32 = 0o100`
- `pub(super) const O_TRUNC: u32 = 0o1000`
- `pub(super) const READING: u32 = 0x8_0100`
- `pub struct File`
- `unsafe impl<level l> Owns for File logic l`
- `impl File`
- `pub fn open<P: AsPath + Drop>(path: P) -> io::Result<File> panics_only_if`
- `pub fn create<P: AsPath + Drop>(path: P) -> io::Result<File> panics_only_if`
- `pub fn metadata(&self) -> io::Result<Metadata>`
- `pub fn close(self) -> io::Result<usize> (call : specs.io.Exchange) × specs.fs.IsClose self.descriptor call × specs.fs.IsOver (specs.fs.after self.session call) × (result ≡ specs.io.decode Ok Err call.result) } panics_only_if` [contract]
- `impl Logged for File`
- `impl Read for File`
- `impl Debug for File`
- `impl Write for File`
- `impl Seek for File`
- `impl<level l> Drop<l> for File logic l`
- `pub(super) fn open(path: Terminated, flags: u32, mode: u32) -> io::Result<File> panics_only_if` [contract]

### std/src/fs/links.rt
- `pub fn hard_link<P: AsPath + Drop, Q: AsPath + Drop>(original: P, link: Q) -> io::Result<()>`
- `pub fn symlink<P: AsPath + Drop, Q: AsPath + Drop>(original: P, link: Q) -> io::Result<()>`
- `pub fn read_link<P: AsPath + Drop>(path: P) -> io::Result<PathBuf>`
- `pub fn symlink_metadata<P: AsPath + Drop>(path: P) -> io::Result<Metadata>`
- `pub fn exists<P: AsPath + Drop>(path: P) -> io::Result<bool>`
- `pub fn canonicalize<P: AsPath + Drop>(path: P) -> io::Result<PathBuf>`

### std/src/fs/logged/stream/access.rt
- `pub type Accessor = Stream<AnyAccess>`
- `impl Stream<AnyAccess>`
- `pub fn new(file: File) -> Stream<AnyAccess> specs.fs.MayGoOn File-ghosts.allows file.session (specs.access.IsAnyAccess file.descriptor) }` [contract]
- `pub fn into_inner(self) -> File total_if` [contract]
- `impl<level l> Finish<l> for Option<AnyAccess>`
- `impl<level l> Drop<l> for Stream<AnyAccess> logic l`
- `impl Read for Stream<AnyAccess>`
- `impl Write for Stream<AnyAccess>`
- `impl Seek for Stream<AnyAccess>`

### std/src/fs/logged/stream.rt
- `pub(super) mod access`
- `pub struct Stream<P>(Guard<Option<P>>)`
- `pub type Reader = Stream<AnyRead>`
- `pub type Writer = Stream<AnyWrite>`
- `pub type Scanner = Stream<AnyScan>`
- `pub type Printer = Stream<AnyPrint>`
- `impl<P> Model for Stream<P>`
- `impl<P> Stream<P>`
- `impl Stream<AnyRead>`
- `pub fn new(file: File) -> Stream<AnyRead>` [contract]
- `pub fn into_inner(self) -> File total_if` [contract]
- `impl<level l> Finish<l> for Option<AnyRead>`
- `impl<level l> Drop<l> for Stream<AnyRead> logic l`
- `impl Read for Stream<AnyRead>`
- `impl Stream<AnyWrite>`
- `pub fn new(file: File) -> Stream<AnyWrite>` [contract]
- `pub fn into_inner(self) -> File total_if` [contract]
- `impl<level l> Finish<l> for Option<AnyWrite>`
- `impl<level l> Drop<l> for Stream<AnyWrite> logic l`
- `impl Write for Stream<AnyWrite>`
- `impl Stream<AnyScan>`
- `pub fn new(session: StdinSession) -> Stream<AnyScan>` [contract]
- `pub fn into_inner(self) -> StdinSession total_if` [contract]
- `impl Finish for Option<AnyScan>`
- `impl Drop for Stream<AnyScan>`
- `impl Read for Stream<AnyScan>`
- `impl Stream<AnyPrint>`
- `pub fn new(session: StdoutSession) -> Stream<AnyPrint>` [contract]
- `pub fn into_inner(self) -> StdoutSession total_if` [contract]
- `impl Finish for Option<AnyPrint>`
- `impl Drop for Stream<AnyPrint>`
- `impl Write for Stream<AnyPrint>`

### std/src/fs/logged.rt
- `pub use crate::fs::directory::Names`
- `pub use crate::fs::file::access::AnyAccess`
- `pub use crate::fs::file::permits::`
- `pub use stream::access::Accessor`
- `pub use stream::`
- `pub trait Logged<level l> logic l`

### std/src/fs/metadata.rt
- `pub fn metadata<P: AsPath + Drop>(path: P) -> io::Result<Metadata> panics_only_if`
- `impl File`
- `pub fn metadata_of<P: AsPath + Drop>(path: P) -> io::Result<Metadata> panics_only_if`

### std/src/fs/options.rt
- `pub struct OpenOptions`
- `impl Model for OpenOptions`
- `impl OpenOptions`
- `pub fn new() -> OpenOptions` [contract]
- `pub fn read(&mut self, read: bool) -> &mut OpenOptions` [contract]
- `pub fn write(&mut self, write: bool) -> &mut OpenOptions` [contract]
- `pub fn append(&mut self, append: bool) -> &mut OpenOptions` [contract]
- `pub fn truncate(&mut self, truncate: bool) -> &mut OpenOptions` [contract]
- `pub fn create(&mut self, create: bool) -> &mut OpenOptions` [contract]
- `pub fn create_new(&mut self, create_new: bool) -> &mut OpenOptions` [contract]
- `pub fn open<P: AsPath + Drop>(&self, path: P) -> io::Result<File> panics_only_if`
- `impl File`
- `pub fn options() -> OpenOptions` [contract]
- `pub fn create_new<P: AsPath + Drop>(path: P) -> io::Result<File>`
- `impl OpenOptionsExt for OpenOptions`

### std/src/fs/ownership.rt
- `pub fn chown<P: AsPath + Drop>(path: P, owner: Option<u32>, group: Option<u32>) -> io::Result<()>`
- `pub fn fchown<F: AsFd + Drop>(file: F, owner: Option<u32>, group: Option<u32>) -> io::Result<()>`
- `pub fn lchown<P: AsPath + Drop>(path: P, owner: Option<u32>, group: Option<u32>) -> io::Result<()>`

### std/src/fs/path.rt
- `pub(super) struct Terminated`
- `impl Terminated`
- `pub(super) fn new<P: AsPath + Drop>(path: P) -> Terminated specs.fs.IsPath (P-AsPath.text path) → (result.refusal ≡ None) × (P-AsPath.text path ++ [ 0 ] ≡ result.string) } panics_only_if` [contract]
- `pub(super) fn of(text: &[u8]) -> Terminated` [contract]
- `pub(super) fn string(&self) -> &[u8]` [contract]
- `pub(super) fn string_for_linux(&self) -> &[u8]` [contract]
- `pub(super) fn accepted(self) -> io::Result<Vec<u8>>` [contract]
- `pub(super) fn or(self, other: Terminated) -> Terminated` [contract]
- `pub(super) fn outcome<T>(self, answer: Result<T, Errno>) -> io::Result<T>` [contract]
- `pub(super) fn done(answer: isize) -> Result<(), Errno>` [contract]

### std/src/fs/remove.rt
- `pub(super) const AT_REMOVEDIR: u32 = 0x200`
- `pub fn remove_file<P: AsPath + Drop>(path: P) -> io::Result<()> panics_only_if`
- `impl File`
- `pub fn remove<P: AsPath + Drop>(path: P) -> io::Result<()> panics_only_if`
- `pub fn remove_dir<P: AsPath + Drop>(path: P) -> io::Result<()> panics_only_if`

### std/src/fs/rename.rt
- `pub fn rename<P: AsPath + Drop, Q: AsPath + Drop>(from: P, to: Q) -> io::Result<()> panics_only_if`
- `impl File`
- `pub fn rename<P: AsPath + Drop, Q: AsPath + Drop>(from: P, to: Q) -> io::Result<()> panics_only_if`

### std/src/fs/status.rt
- `pub(super) const STATUS_BYTES: usize = 144`
- `pub(super) const REGULAR: u32 = 8`
- `pub(super) const DIRECTORY: u32 = 4`
- `pub struct Metadata`
- `impl Others`
- `impl Model for Metadata`
- `impl Metadata`
- `pub(super) fn of(bytes: &[u8]) -> Metadata` [contract]
- `pub(super) fn of_extended(bytes: &[u8]) -> Metadata` [contract]
- `pub fn is_file(&self) -> bool` [contract]
- `pub fn is_dir(&self) -> bool` [contract]
- `pub fn len(&self) -> u64` [contract]
- `pub fn is_symlink(&self) -> bool`
- `pub fn file_type(&self) -> FileType`
- `pub fn permissions(&self) -> Permissions`
- `pub fn modified(&self) -> io::Result<SystemTime>`
- `pub fn accessed(&self) -> io::Result<SystemTime>`
- `pub fn created(&self) -> io::Result<SystemTime>`
- `impl Debug for Metadata`
- `impl MetadataExt for Metadata`

### std/src/fs/system.rt
- `pub(super) const PATH_BYTES: u32 = 4096`
- `pub(super) const USUAL_PATH_BYTES: u32 = 256`
- `pub(super) fn to_string<P: AsPath + Drop>(path: P) -> io::Result<Vec<u8>>` [contract]
- `pub(super) fn to_unit(answer: isize) -> io::Result<()>`
- `pub(super) fn start_of(buffer: &[u8], count: usize) -> &[u8]`
- `pub(super) fn read_rest(file: u32, bytes: &mut Vec<u8>) -> io::Result<usize>` [contract]
- `pub(super) fn read_from(file: u32, position: u64, bytes: &mut Vec<u8>) -> io::Result<usize>` [contract]

### std/src/fs/times.rt
- `pub struct FileTimes`
- `impl FileTimes`
- `pub fn new() -> FileTimes`
- `pub fn set_accessed(self, time: SystemTime) -> FileTimes`
- `pub fn set_modified(self, time: SystemTime) -> FileTimes`
- `impl Debug for FileTimes`
- `impl Debug for Fields`
- `impl File`
- `pub fn set_times(&self, times: FileTimes) -> io::Result<()>`
- `pub fn set_modified(&self, time: SystemTime) -> io::Result<()>`

### std/src/fs/tree.rt
- `pub fn create_dir<P: AsPath + Drop>(path: P) -> io::Result<()>`
- `pub fn create_dir_all<P: AsPath + Drop>(path: P) -> io::Result<()>`
- `pub struct DirBuilder`
- `impl DirBuilder`
- `pub fn new() -> DirBuilder`
- `pub fn recursive(&mut self, recursive: bool) -> &mut DirBuilder`
- `pub fn create<P: AsPath + Drop>(&self, path: P) -> io::Result<()>`
- `pub trait DirBuilderExt`
- `impl DirBuilderExt for DirBuilder`
- `pub fn remove_dir<P: AsPath + Drop>(path: P) -> io::Result<()>`
- `pub fn remove_dir_all<P: AsPath + Drop>(path: P) -> io::Result<()>`
- `impl Emptied`
- `impl Drop for Emptied`

### std/src/fs/working.rt
- `pub fn current_dir() -> io::Result<PathBuf>`
- `pub fn set_current_dir<P: AsPath + Drop>(path: P) -> io::Result<()>`
- `pub fn current_exe() -> io::Result<PathBuf>`

### std/src/fs.rt
- `pub(crate) mod attributes`
- `pub(crate) mod directory`
- `pub(crate) mod file`
- `pub mod logged`
- `pub(crate) mod links`
- `pub(crate) mod ownership`
- `pub(crate) mod tree`
- `pub(crate) mod working`
- `pub use arguments::`
- `pub use attributes::`
- `pub use control::`
- `pub use directory::`
- `pub use file::File`
- `pub use links::`
- `pub use metadata::metadata`
- `pub use options::OpenOptions`
- `pub use remove::remove_file`
- `pub use rename::rename`
- `pub use status::Metadata`
- `pub use times::FileTimes`
- `pub use tree::`
- `pub fn read<P: AsPath + Drop>(path: P) -> io::Result<Vec<u8>>`
- `pub fn read_to_string<P: AsPath + Drop>(path: P) -> io::Result<String>`
- `pub fn write<P: AsPath + Drop, C: AsBytes + Drop>(path: P, contents: C) -> io::Result<()>`

### std/src/guard.rt
- `pub(crate) trait Finish<level l> logic l`
- `pub(crate) struct Guard<T>(ManuallyDrop<T>)`
- `impl<T> Guard<T>`
- `pub(crate) fn new(value: T) -> Guard<T>` [contract]
- `pub(crate) fn into_inner(self) -> T` [contract]
- `impl<T: Finish + Drop> Drop for Guard<T>`
- `impl<T> Deref for Guard<T>`
- `impl<T> DerefMut for Guard<T>`

### std/src/intrinsics.rt
- `pub fn size_of<T>() -> usize`
- `pub fn align_of<T>() -> usize`
- `pub unsafe fn retype<From, To>(value: From) -> To`
- `pub fn forget<T>(value: T)`
- `pub fn addr<T>(pointer: *const T) -> usize`
- `pub fn trailing_zeros<T>(value: T) -> T`
- `pub fn wrapping_add<T>(left: T, right: T) -> T`
- `pub fn wrapping_sub<T>(left: T, right: T) -> T`
- `pub fn wrapping_mul<T>(left: T, right: T) -> T`
- `pub fn select<T>(condition: bool, if_true: T, if_false: T) -> T`
- `pub unsafe fn fill_bytes(target: *mut u8, value: u8, bytes: usize)`
- `pub unsafe fn load<T>(source: *const T) -> T`
- `pub unsafe fn store<T>(target: *mut T, value: T)`
- `pub unsafe fn drop_in_place<level m, T: Drop<m>>(target: *mut T)`
- `pub fn with_addr<T>(pointer: *const T, address: usize) -> *mut T`
- `pub fn abort() -> !`
- `pub fn heap_overflow() -> !`
- `pub unsafe fn drop_from(table: NonNull<()>, target: NonNull<u8>)`
- `pub unsafe fn align_from(table: NonNull<()>) -> usize`
- macro `on_lanes!`
- `pub fn $name<$($lane: SimdElement,)+ const N: usize>($($operand: $ty),+) -> $result where LaneCount<N>: SupportedLaneCount`
- `pub unsafe fn atomic_load<T>(source: *const T) -> T`
- `pub unsafe fn atomic_store<T>(target: *mut T, value: T)`
- `pub unsafe fn compare_exchange<T>(target: *mut T, expected: T, new: T) -> T`
- `pub unsafe fn fetch_add<T>(target: *mut T, amount: T) -> T`
- `pub unsafe fn atomic_load_seq_cst<T>(source: *const T) -> T`
- `pub unsafe fn swap_seq_cst<T>(target: *mut T, value: T) -> T`
- `pub unsafe fn compare_exchange_seq_cst<T>(target: *mut T, expected: T, new: T) -> T`
- `pub unsafe fn fetch_add_seq_cst<T>(target: *mut T, amount: T) -> T`
- `pub unsafe fn spawn<T>(entry: unsafe fn(*mut T), argument: *mut T, stack_size: u64) -> bool`
- `pub unsafe fn wait(word: *const u32, expected: u32)`
- `pub unsafe fn timed_wait(word: *const u32, expected: u32, nanoseconds: u64)`
- `pub fn wake_all(word: *const u32)`
- `pub fn wake(word: *const u32, count: u32)`
- `pub unsafe fn read(file: u32, buffer: *mut u8, size: usize) -> isize`
- `pub unsafe fn write(file: u32, bytes: *const u8, size: usize) -> isize`
- `pub unsafe fn readv(file: u32, buffers: *mut IoSliceMut<'_>, count: usize) -> isize`
- `pub unsafe fn writev(file: u32, buffers: *const IoSlice<'_>, count: usize) -> isize`
- `pub unsafe fn preadv(file: u32, buffers: *mut IoSliceMut<'_>, count: usize, offset: usize) -> isize`
- `pub unsafe fn pwritev(file: u32, buffers: *const IoSlice<'_>, count: usize, offset: usize) -> isize`
- `pub unsafe fn preadv2( file: u32, buffers: *mut IoSliceMut<'_>, count: usize, offset: usize, zero: usize, flags: u32, ) -> isize`
- `pub unsafe fn pwritev2( file: u32, buffers: *const IoSlice<'_>, count: usize, offset: usize, zero: usize, flags: u32, ) -> isize`
- `pub unsafe fn openat(directory: u32, path: *const u8, flags: u32, mode: u32, path_size: usize) -> isize`
- `pub unsafe fn close(file: u32) -> isize`
- `pub unsafe fn fstat(file: u32, status: *mut u8) -> isize`
- `pub unsafe fn fsync(file: u32) -> isize`
- `pub unsafe fn fdatasync(file: u32) -> isize`
- `pub unsafe fn ftruncate(file: u32, size: usize) -> isize`
- `pub unsafe fn lseek(file: u32, offset: usize, origin: u32) -> isize`
- `pub unsafe fn pread64(file: u32, buffer: *mut u8, size: usize, offset: usize) -> isize`
- `pub unsafe fn pwrite64(file: u32, bytes: *const u8, size: usize, offset: usize) -> isize`
- `pub unsafe fn renameat2( from_directory: u32, from: *const u8, to_directory: u32, to: *const u8, flags: u32, from_size: usize, to_size: usize, ) -> isize`
- `pub unsafe fn unlinkat(directory: u32, path: *const u8, flags: u32, path_size: usize) -> isize`
- `pub unsafe fn mkdirat(directory: u32, path: *const u8, mode: u32, path_size: usize) -> isize`
- `pub unsafe fn getdents64(file: u32, buffer: *mut u8, size: u32) -> isize`
- `pub unsafe fn newfstatat(directory: u32, path: *const u8, status: *mut u8, flags: u32, path_size: usize) -> isize`
- `pub unsafe fn recvmsg(socket: u32, header: *mut [*mut u8`
- `pub unsafe fn sendmsg(socket: u32, header: *const [*mut u8`

### std/src/io/adapters.rt
- `pub struct Bytes<R>`
- `impl<R> Model for Bytes<R>`
- `unsafe impl<level m, #[may_dangle] R: Drop<m>> Drop<m> for Bytes<R>`
- `impl<R: Read> Iterator for Bytes<R>`
- `pub struct Split<R>`
- `impl<R> Model for Split<R>`
- `unsafe impl<level m, #[may_dangle] R: Drop<m>> Drop<m> for Split<R>`
- `impl<R: BufRead> Iterator for Split<R>`
- `pub struct Lines<R>`
- `impl<R> Model for Lines<R>`
- `unsafe impl<level m, #[may_dangle] R: Drop<m>> Drop<m> for Lines<R>`
- `impl<R: BufRead> Iterator for Lines<R>`
- `pub struct Chain<A, B>`
- `impl<A, B> Model for Chain<A, B>`
- `unsafe impl<level m, #[may_dangle] A: Drop<m>, #[may_dangle] B: Drop<m>> Drop<m> for Chain<A, B>`
- `impl<A, B> Chain<A, B>`
- `pub fn get_ref(&self) -> (&A, &B)` [contract]
- `pub fn get_mut(&mut self) -> (&mut A, &mut B)` [contract]
- `pub fn into_inner(self) -> (A, B)` [contract]
- `impl<A: Read, B: Read> Read for Chain<A, B>`
- `impl<A: BufRead, B: BufRead> BufRead for Chain<A, B>`
- `pub struct Take<R>`
- `impl<R> Model for Take<R>`
- `unsafe impl<level m, #[may_dangle] R: Drop<m>> Drop<m> for Take<R>`
- `impl<R> Take<R>`
- `pub fn limit(&self) -> u64` [contract]
- `pub fn set_limit(&mut self, limit: u64)` [contract]
- `pub fn get_ref(&self) -> &R` [contract]
- `pub fn get_mut(&mut self) -> &mut R` [contract]
- `pub fn into_inner(self) -> R` [contract]
- `impl<R: Read> Read for Take<R>`
- `impl<R: BufRead> BufRead for Take<R>`
- `pub(super) fn widen(count: usize) -> u64` [contract]
- `pub(super) fn excess(count: usize, over: usize) -> usize` [contract]
- `pub(super) fn wide_sum(total: u64, more: usize) -> u64` [contract]
- `pub(super) fn at_most(count: usize, limit: u64) -> usize` [contract]

### std/src/io/buf_read.rt
- `pub trait BufRead: Read`
- `pub(super) fn append_until<R: BufRead>( reader: &mut R, delimiter: u8, bytes: &mut Vec<u8>, ) -> Result<usize> specs.streams.ReadsUntil R-BufRead.fill_buf_gives R-BufRead.consume_gives delimiter reader.old bytes.old bytes.new result reader.new } panics_only_if` [contract]
- `pub(super) fn skip_past<R: BufRead>(reader: &mut R, delimiter: u8) -> Result<usize> specs.streams.SkipsUntil R-BufRead.fill_buf_gives R-BufRead.consume_gives delimiter reader.old result reader.new }` [contract]
- `pub(super) fn append_line<R: BufRead>(reader: &mut R, text: &mut String) -> Result<usize> specs.streams.AsText (specs.streams.ReadsUntil R-BufRead.fill_buf_gives R-BufRead.consume_gives 10) reader.old text.old text.new result reader.new } panics_only_if` [contract]
- `pub(super) fn through(bytes: &[u8], delimiter: u8) -> &[u8]` [contract]
- `impl BufRead for &[u8]`
- `impl BufRead for VecDeque<u8>`
- `pub trait DynBufRead`
- `impl<R: BufRead> BufRead for &mut R`
- `impl<R: BufRead> BufRead for Box<R>`

### std/src/io/buf_reader.rt
- `pub struct BufReader<R>`
- `impl<R> Model for BufReader<R>`
- `unsafe impl<level m, #[may_dangle] R: Drop<m>> Drop<m> for BufReader<R>`
- `impl<R: Read> BufReader<R>`
- `pub fn new(inner: R) -> BufReader<R> total_if` [contract]
- `pub fn with_capacity(capacity: usize, inner: R) -> BufReader<R> total_if` [contract]
- `impl<R> BufReader<R>`
- `pub fn buffer(&self) -> &[u8]` [contract]
- `pub fn capacity(&self) -> usize` [contract]
- `pub fn get_ref(&self) -> &R` [contract]
- `pub fn get_mut(&mut self) -> &mut R` [contract]
- `pub fn into_inner(self) -> R` [contract]
- `impl<R: Seek> BufReader<R>`
- `pub fn seek_relative(&mut self, offset: i64) -> Result<()>` [contract]
- `impl<R: Read> BufReader<R>`
- `impl<R: Read> Read for BufReader<R>`
- `impl<R: Read> BufRead for BufReader<R>`
- `impl<R: Seek> Seek for BufReader<R>`
- `impl<R: Debug> Debug for BufReader<R>`
- `pub(super) struct Usage(pub(super) usize, pub(super) usize)`
- `impl Debug for Usage`

### std/src/io/buf_writer.rt
- `pub struct BufWriter<W: Write>(Guard<Buffered<W>>)`
- `impl<W: Write> Model for BufWriter<W>`
- `impl<W: Write> BufWriter<W>`
- `pub fn new(inner: W) -> BufWriter<W>` [contract]
- `pub fn with_capacity(capacity: usize, inner: W) -> BufWriter<W>` [contract]
- `pub fn buffer(&self) -> &[u8] total_if` [contract]
- `pub fn capacity(&self) -> usize total_if` [contract]
- `pub fn get_ref(&self) -> &W` [contract]
- `pub fn get_mut(&mut self) -> &mut W total_if` [contract]
- `pub fn into_inner(mut self) -> result::Result<W, IntoInnerError<BufWriter<W>>> total_if` [contract]
- `pub fn into_parts(self) -> (W, result::Result<Vec<u8>, WriterPanicked>) total_if` [contract]
- `impl<W: Write> Write for BufWriter<W>`
- `impl<W: Write + Seek> Seek for BufWriter<W>`
- `impl<W: Write + Drop> Drop for BufWriter<W>`
- `impl<W: Write + Drop> Finish for Buffered<W>`
- `impl<W: Write + Debug> Debug for BufWriter<W>`
- `pub struct LineWriter<W: Write>(BufWriter<W>)`
- `impl<W: Write + Drop> Drop for LineWriter<W>`
- `impl<W: Write> Model for LineWriter<W>`
- `impl<W: Write> LineWriter<W>`
- `pub fn new(inner: W) -> LineWriter<W>` [contract]
- `pub fn with_capacity(capacity: usize, inner: W) -> LineWriter<W>` [contract]
- `pub fn get_ref(&self) -> &W` [contract]
- `pub fn get_mut(&mut self) -> &mut W` [contract]
- `pub fn into_inner(self) -> result::Result<W, IntoInnerError<LineWriter<W>>> total_if` [contract]
- `impl<W: Write> Write for LineWriter<W>`
- `pub struct IntoInnerError<W>(W, Error)`
- `impl<W> Model for IntoInnerError<W>`
- `impl<W> IntoInnerError<W>`
- `pub fn error(&self) -> &Error` [contract]
- `pub fn into_inner(self) -> W` [contract]
- `pub fn into_error(self) -> Error where W: Drop,` [contract]
- `pub fn into_parts(self) -> (Error, W)` [contract]
- `impl<W: Drop> From<IntoInnerError<W>> for Error`
- `impl<W> Display for IntoInnerError<W>`
- `impl<W: Debug> error::Error for IntoInnerError<W>`
- `pub struct WriterPanicked`
- `impl WriterPanicked`
- `pub fn into_inner(self) -> Vec<u8>`
- `impl Display for WriterPanicked`
- `impl error::Error for WriterPanicked`

### std/src/io/cursor.rt
- `pub struct Cursor<T>`
- `impl<T> Model for Cursor<T>`
- `unsafe impl<level m, #[may_dangle] T: Drop<m>> Drop<m> for Cursor<T>`
- `impl<T: Default> Default for Cursor<T>`
- `impl<T> Cursor<T>`
- `pub const fn new(inner: T) -> Cursor<T>` [contract]
- `pub fn position(&self) -> u64` [contract]
- `pub fn set_position(&mut self, position: u64)` [contract]
- `pub fn get_ref(&self) -> &T` [contract]
- `pub fn get_mut(&mut self) -> &mut T` [contract]
- `pub fn into_inner(self) -> T` [contract]
- `impl<T: AsSlice<u8>> Read for Cursor<T>`
- `impl<T: AsSlice<u8>> BufRead for Cursor<T>`
- `impl<T: AsSlice<u8>> Seek for Cursor<T>`
- `impl<T> Cursor<T>`
- `impl Write for Cursor<&mut [u8]>`
- `impl<const N: usize> Write for Cursor<[u8`
- `impl Write for Cursor<&mut Vec<u8>>`
- `impl Write for Cursor<Vec<u8>>`

### std/src/io/error.rt
- `pub type Result<T> = core::result::Result<T, Error>`
- `pub struct Error(Cause<'static>)`
- `pub(crate) struct Message`
- macro `message!`
- `pub(crate) use message`
- `impl Custom`
- `impl Model for Error`
- `pub(crate) fn described(answer: core::result::Result<usize, Errno>) -> Result<usize>` [contract]
- `impl Error`
- `pub fn new<E: Display + Debug + Drop>(kind: ErrorKind, error: E) -> Error panics_only_if` [contract]
- `pub fn other<E: Display + Debug + Drop>(error: E) -> Error panics_only_if` [contract]
- `pub fn from_raw_os_error(code: i32) -> Error` [contract]
- `pub(crate) fn from_errno(errno: Errno) -> Error` [contract]
- `pub(crate) fn with_message(message: &'static Message) -> Error` [contract]
- `pub(crate) fn unless_interrupted(self) -> Result<()>` [contract]
- `pub fn kind(&self) -> ErrorKind` [contract]
- `pub fn raw_os_error(&self) -> Option<i32> (specs.io.error_number result ≡ self.now) ⊎ ((result ≡ None) × ((self.now ≡ 2) ⊎ (self.now ≡ 4))) }` [contract]
- `impl From<ErrorKind> for Error`
- `impl From<AllocError> for Error`
- `impl From<Errno> for Error`
- `impl Display for Error`
- `impl Debug for Error`
- `impl Debug for Verbatim<'_>`
- `impl Debug for SystemMessage<'_>`

### std/src/io/error_kind.rt
- `pub enum ErrorKind`
- `impl Display for ErrorKind`
- `pub(super) fn kind_of(code: i32) -> ErrorKind` [contract]

### std/src/io/filling.rt
- `pub(crate) fn read(bytes: &mut Vec<u8>, file: u32) -> isize panics_only_if` [contract]

### std/src/io/input.rt
- `pub struct Stdin(())`
- `pub fn stdin() -> Stdin`
- `impl Stdin`
- `pub fn lock(&self) -> StdinLock<'static>`
- `pub fn read_line(&self, text: &mut String) -> Result<usize>`
- `pub fn lines(self) -> Lines<StdinLock<'static>>`
- `impl Read for Stdin`
- `pub struct StdinLock<'a>(MutexGuard<'a, Option<BufReader<Unbuffered>>>)`
- `impl StdinLock<'_>`
- `impl Read for StdinLock<'_>`
- `impl BufRead for StdinLock<'_>`
- `impl Read for Unbuffered`
- `impl Debug for Stdin`
- `impl Debug for StdinLock<'_>`

### std/src/io/messages.rt
- `pub struct Received`
- `pub fn send_message( socket: u32, buffers: &[IoSlice<'_>], address: &[u8], flags: u32, ) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn receive_message( socket: u32, buffers: &mut [IoSliceMut<'_>], address: &mut [u8], flags: u32, ) -> result::Result<Received, Errno> panics_only_if` [contract]

### std/src/io/output.rt
- `pub trait Write`
- `pub struct AsText<'a, W>`
- `impl<W: Write> fmt::Write for AsText<'_, W>`
- `pub(crate) fn write_whole<W: Write>(writer: &mut W, mut bytes: &[u8]) -> Result<()> total_if` [contract]
- `pub(super) fn write_from<W: Write>( writer: &mut W, rest: &mut &[u8], failure: &'static Message, ) -> Result<()> total_if` [contract]
- `pub(super) fn if_whole(written: usize, bytes: &[u8]) -> Result<()>` [contract]
- `impl Write for Vec<u8>`
- `impl Write for &mut [u8]`
- `impl Write for VecDeque<u8>`
- `pub trait DynWrite`
- `impl<W: Write> Write for &mut W`
- `impl<W: Write> Write for Box<W>`

### std/src/io/pipe.rt
- `pub fn pipe() -> Result<(PipeReader, PipeWriter)>`
- `pub struct PipeReader(OwnedFd)`
- `pub struct PipeWriter(OwnedFd)`
- `impl PipeReader`
- `pub fn try_clone(&self) -> Result<PipeReader>`
- `impl Drop for PipeReader`
- `impl Read for PipeReader`
- `impl Read for &PipeReader`
- `impl PipeWriter`
- `pub fn try_clone(&self) -> Result<PipeWriter>`
- `impl Drop for PipeWriter`
- `impl Write for PipeWriter`
- `impl Write for &PipeWriter`
- `impl Debug for PipeReader`
- `impl Debug for PipeWriter`
- `impl Debug for FileDesc<'_>`

### std/src/io/read.rt
- `pub trait Read`
- `pub(crate) fn append_rest<R: Read>(reader: &mut R, bytes: &mut Vec<u8>) -> Result<usize> panics_only_if` [contract]
- `pub(crate) fn append_rest_as_text<R: Read>(reader: &mut R, text: &mut String) -> Result<usize> panics_only_if` [contract]
- `pub(crate) fn fill_by_reading<R: Read>(reader: &mut R, buffer: &mut [u8]) -> Result<()> total_if` [contract]
- `pub(super) fn ended_early() -> Error` [contract]
- `pub(crate) fn append_text(text: &mut String, bytes: &[u8], answer: Result<usize>) -> Result<usize>` [contract]
- `pub(super) fn copy_start(source: &[u8], target: &mut [u8]) -> usize` [contract]
- `impl Read for &[u8]`
- `pub(super) fn front_of(queue: &VecDeque<u8>) -> &[u8]` [contract]
- `pub(super) fn discard_front(queue: &mut VecDeque<u8>, count: usize)` [contract]
- `impl Read for VecDeque<u8>`
- `pub trait DynRead`
- `impl<R: Read> Read for &mut R`
- `impl<R: Read> Read for Box<R>`

### std/src/io/seek.rt
- `pub enum SeekFrom`
- `pub trait Seek`
- `pub(crate) fn seek_descriptor(file: u32, position: SeekFrom) -> Result<u64>`
- `pub trait DynSeek`
- `impl<S: Seek> Seek for &mut S`
- `impl<S: Seek> Seek for Box<S>`

### std/src/io/session.rt
- `pub struct StdoutSession`
- `unsafe impl<level l> Owns for StdoutSession logic l`
- `pub fn stdout_session() -> StdoutSession always io` [contract]
- `impl StdoutSession`
- `pub fn write(&mut self, bytes: &[u8]) -> io::Result<usize> (call : specs.io.Exchange) × specs.fs.IsWrite 1 bytes.now call × specs.fs.Added self.old call self.new × (result ≡ specs.io.decode Ok Err call.result) } panics_only_if` [contract]
- `pub fn end(self)` [contract]
- `impl Drop for StdoutSession`
- `pub struct StdinSession`
- `unsafe impl<level l> Owns for StdinSession logic l`
- `pub fn stdin_session() -> StdinSession always io` [contract]
- `impl StdinSession`
- `pub fn read(&mut self, buffer: &mut [u8]) -> io::Result<usize> (call : specs.io.Exchange) × specs.fs.IsRead 0 (length buffer.old) call × specs.fs.Added self.old call self.new × specs.io.StartsWith buffer.new call × (result ≡ specs.io.decode Ok Err call.result) } panics_only_if` [contract]
- `pub fn end(self)` [contract]
- `impl Drop for StdinSession`

### std/src/io/shared_stream.rt
- `pub(crate) type Result<T> = core::result::Result<T, Option<Errno>>`
- `pub(crate) static OUTPUT: Stream = Stream::new(STANDARD_OUTPUT)`
- `pub(crate) static ERROR: Stream = Stream::new(STANDARD_ERROR)`
- `pub(crate) struct Stream`
- `impl Stream`
- `pub(crate) fn hold(&self)`
- `pub(crate) fn release(&self)`
- `impl Stream`
- `pub(crate) fn start_buffering(&self)`
- `pub(crate) fn stop_buffering(&self) panics_only_if`
- `pub(super) fn write(&self, bytes: &[u8]) -> Result<usize>` [contract]
- `pub(crate) fn write_all(&self, bytes: &[u8]) -> Result<()>`
- `pub(super) fn flush(&self) -> Result<()>`
- `pub(crate) fn write_directly(file: u32, bytes: &mut &[u8]) -> Result<()> panics_only_if` [contract]
- `impl Stream`
- `pub(crate) fn failure_text(&self, errno: Option<Errno>) -> &'static str`

### std/src/io/streams.rt
- macro `stream!`
- `pub struct $Handle(())`
- `pub struct $Lock<'a>(PhantomData<&'a ()>)`
- `pub fn $function() -> $Handle`
- `impl $Handle`
- `pub fn lock(&self) -> $Lock<'static>`
- `impl !Send for $Lock<'_>`
- `impl Drop for $Lock<'_>`
- macro `handle!`
- `impl $Handle`
- `pub fn write_fmt<A: Drop>(&mut self, arguments: A) -> Result<()> where Printer: Takes<A>, panics_only_if`
- `impl Debug for $Handle`
- macro `writer!`
- `impl Write for $Handle`

### std/src/io/terminal.rt
- `pub trait IsTerminal`
- `impl<T: AsFd> IsTerminal for T`

### std/src/io/text.rt
- `pub(super) fn append_owned_text( text: &mut String, bytes: Vec<u8>, answer: Result<usize>, ) -> Result<usize>` [contract]
- `pub(super) fn not_text() -> Error` [contract]

### std/src/io/to_end.rt
- `pub(crate) fn read_to_end(file: u32, bytes: &mut Vec<u8>) -> Result<usize, Errno> always io` [contract]

### std/src/io/util.rt
- `pub fn copy<R: Read, W: Write>(reader: &mut R, writer: &mut W) -> Result<u64> specs.streams.CopiesAll R-Read.read_gives W-Write.write_all_gives (reader.old, writer.old) result (reader.new, writer.new) } panics_only_if` [contract]
- `pub fn read_to_string<R: Read + Drop>(mut reader: R) -> Result<String> (text : List ℕ) × (answer : specs.streams.Answer ℕ) × (after : R) × R-Read.read_to_string_gives reader [] text answer after × (result ≡ elim answer as (λ _. specs.streams.Answer (List ℕ)) [ Ok _ ↦ Ok text | Err error ↦ Err error ]) }` [contract]
- `pub struct Empty`
- `pub const fn empty() -> Empty`
- `impl Read for Empty`
- `impl BufRead for Empty`
- `impl Seek for Empty`
- `impl Write for Empty`
- `pub struct Sink`
- `pub const fn sink() -> Sink`
- `impl Write for Sink`
- `pub struct Repeat`
- `impl Model for Repeat`
- `pub const fn repeat(byte: u8) -> Repeat` [contract]
- `impl Read for Repeat`

### std/src/io/vectored/lists.rt
- `pub(crate) fn first_filled<'a>(buffers: &'a [IoSlice<'_>]) -> &'a [u8]`
- `pub(crate) fn first_with_room<'a>(buffers: &'a mut [IoSliceMut<'_>]) -> &'a mut [u8]`
- `pub(crate) fn total_size(buffers: &[IoSlice<'_>]) -> usize`
- `pub(crate) fn total_room(buffers: &[IoSliceMut<'_>]) -> usize`
- `pub(crate) fn split_after_lines<'a, 'b>( buffers: &'a [IoSlice<'b>], ) -> (&'a [IoSlice<'b>], &'a [IoSlice<'b>])`
- macro `read_each!`
- macro `write_each!`
- `pub(crate) use`

### std/src/io/vectored/slices.rt
- `impl DerefSlice for IoSlice<'_>`
- `impl DerefSlice for IoSliceMut<'_>`
- `impl DerefSliceMut for IoSliceMut<'_>`
- `impl<'a> IoSlice<'a>`
- `pub fn advance(&mut self, count: usize) panics_only_if` [contract]
- `impl<'a> IoSliceMut<'a>`
- `pub fn advance(&mut self, count: usize) panics_only_if` [contract]
- macro `either_slice!`
- `impl<'a> $Slice<'a>`
- `pub fn advance_slices(buffers: &mut &mut [$Slice<'a>], mut count: usize)`
- `impl Debug for $Slice<'_>`

### std/src/io/vectored.rt
- `pub(super) mod lists`
- `pub struct IoSlice<'a>`
- `unsafe impl<'a> Owns for IoSlice<'a>`
- `unsafe impl Send for IoSlice<'_>`
- `unsafe impl Sync for IoSlice<'_>`
- `impl<'a> IoSlice<'a>`
- `pub fn new(bytes: &'a [u8]) -> IoSlice<'a>` [contract]
- `impl Copy for IoSlice<'_>`
- `impl Clone for IoSlice<'_>`
- `pub struct IoSliceMut<'a>`
- `unsafe impl<'a> Owns for IoSliceMut<'a>`
- `unsafe impl Send for IoSliceMut<'_>`
- `unsafe impl Sync for IoSliceMut<'_>`
- `impl<'a> IoSliceMut<'a>`
- `pub fn new(buffer: &'a mut [u8]) -> IoSliceMut<'a>` [contract]
- `unsafe impl<#[may_dangle] 'a, level l> Drop<l> for IoSliceMut<'a> logic l`
- `pub fn read_vectored(file: u32, buffers: &mut [IoSliceMut<'_>]) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn write_vectored(file: u32, buffers: &[IoSlice<'_>]) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn read_vectored_at( file: u32, buffers: &mut [IoSliceMut<'_>], offset: usize, ) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn write_vectored_at( file: u32, buffers: &[IoSlice<'_>], offset: usize, ) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn read_vectored_with( file: u32, buffers: &mut [IoSliceMut<'_>], offset: usize, flags: u32, ) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn write_vectored_with( file: u32, buffers: &[IoSlice<'_>], offset: usize, flags: u32, ) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub(crate) fn usable(count: usize) -> usize` [contract]

### std/src/io.rt
- `pub(crate) mod shared_stream`
- `pub(crate) use error::`
- `pub(crate) use output::write_whole`
- `pub(crate) use read::`
- `pub(crate) use seek::seek_descriptor`
- `pub(crate) use to_end::read_to_end`
- `pub(crate) use vectored::lists::first_filled`
- `pub(crate) use vectored::usable`
- `pub use adapters::`
- `pub use buf_read::`
- `pub use buf_reader::BufReader`
- `pub use buf_writer::`
- `pub use cursor::Cursor`
- `pub use error::`
- `pub use error_kind::ErrorKind`
- `pub use input::`
- `pub use messages::`
- `pub use output::`
- `pub use pipe::`
- `pub use read::`
- `pub use seek::`
- `pub use session::`
- `pub use streams::`
- `pub use terminal::IsTerminal`
- `pub use util::`
- `pub use vectored::`
- `pub mod prelude`
- `pub use crate::io::`
- `pub(crate) const STANDARD_INPUT: u32 = 0`
- `pub(crate) const STANDARD_OUTPUT: u32 = 1`
- `pub(crate) const STANDARD_ERROR: u32 = 2`
- `pub struct Errno(pub u16)`
- `pub fn read(file: u32, buffer: &mut [u8]) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub fn write(file: u32, bytes: &[u8]) -> result::Result<usize, Errno> panics_only_if` [contract]
- `pub(crate) fn start_for(start: *const u8, size: usize) -> *mut u8 spec` [contract]
- `pub fn write_all(file: u32, bytes: &[u8]) -> Result<()> always io`
- `pub(crate) fn decode(answer: isize) -> result::Result<usize, Errno> spec` [contract]

### std/src/lang/rust/borrow.rt
- `pub trait Borrow<T>`
- `pub trait BorrowMut<T>: Borrow<T>`
- `impl<T> Borrow<T> for T`
- `impl<T> BorrowMut<T> for T`
- macro `borrowed_as_target!`
- `impl<T: Clone> Borrow<T> for CowSized<'_, T>`
- `pub trait BorrowStr`
- `pub trait BorrowSlice<T>`
- `pub trait BorrowMutSlice<T>: BorrowSlice<T>`
- `impl BorrowStr for &str`
- `impl BorrowStr for String`
- `impl BorrowStr for BoxStr`
- macro `borrowed_as_text!`
- `impl BorrowStr for $owner`
- macro `borrowed_as_slice!`
- `impl<T: Clone> BorrowSlice<T> for CowSlice<'_, T>`
- `impl<T, const N: usize> BorrowSlice<T> for [T`
- `impl<T, const N: usize> BorrowMutSlice<T> for [T`

### std/src/lang/rust/by_name.rt
- macro `compared_by_name!`
- `impl $Ref<'_>`
- `pub fn eq(self, other: $Ref<'_>) -> bool`
- `pub fn ne(self, other: $Ref<'_>) -> bool`
- `pub fn cmp(self, other: $Ref<'_>) -> Ordering`
- `pub fn partial_cmp(self, other: $Ref<'_>) -> Option<Ordering>`
- `pub fn lt(self, other: $Ref<'_>) -> bool`
- `pub fn le(self, other: $Ref<'_>) -> bool`
- `pub fn gt(self, other: $Ref<'_>) -> bool`
- `pub fn ge(self, other: $Ref<'_>) -> bool`

### std/src/lang/rust/collections/binary_heap.rt
- `pub struct BinaryHeap<T>(Vec<T>)`
- `impl<T> BinaryHeap<T>`
- `pub const fn new() -> Self` [contract]
- `pub fn with_capacity(capacity: usize) -> Self` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn capacity(&self) -> usize`
- `pub fn reserve(&mut self, additional: usize)`
- `pub fn reserve_exact(&mut self, additional: usize)`
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>`
- `pub fn shrink_to_fit(&mut self)`
- `pub fn as_slice(&self) -> &[T]`
- `pub fn peek(&self) -> Option<&T>`
- `pub fn iter(&self) -> Iter<'_, T>`
- `pub fn drain(&mut self) -> Drain<'_, T>`
- `pub fn into_vec(self) -> Vec<T>`
- `impl<T: Drop> BinaryHeap<T>`
- `pub fn clear(&mut self)`
- `impl<T: LooseOrd> BinaryHeap<T>`
- `pub fn push(&mut self, value: T)`
- `pub fn pop(&mut self) -> Option<T>`
- `pub fn peek_mut(&mut self) -> Option<PeekMut<'_, T>>`
- `pub fn append(&mut self, other: &mut Self)`
- `pub fn into_sorted_vec(self) -> Vec<T>`
- `impl<T: LooseOrd + Drop> BinaryHeap<T>`
- `pub fn retain<F: FnMut(&T) -> bool + Unconditional + Drop>(&mut self, keep: F)`
- `pub struct PeekMut<'a, T>(Guard<Peeked<'a, T>>)`
- `impl<'a, T: LooseOrd> PeekMut<'a, T>`
- `pub fn pop(this: PeekMut<'a, T>) -> T`
- `impl<T: LooseOrd + Drop> Drop for PeekMut<'_, T>`
- `impl<T: LooseOrd> Finish for Peeked<'_, T>`
- `impl<T> Deref for PeekMut<'_, T>`
- `impl<T> DerefMut for PeekMut<'_, T>`
- `impl<T> BinaryHeap<T>`
- `pub fn from_native(lawful: lawful::BinaryHeap<T>) -> Self where T: Ord,`
- `pub fn into_native(self) -> lawful::BinaryHeap<T> where T: Ord,`
- `impl<T: LooseOrd> From<Vec<T>> for BinaryHeap<T>`
- `impl<T: LooseOrd + Drop, const N: usize> From<[T`
- `impl<T> From<BinaryHeap<T>> for Vec<T>`
- `impl<T> Default for BinaryHeap<T>`
- `impl<T: Debug> Debug for BinaryHeap<T>`
- `impl<T: LooseOrd + Drop> Extend<T> for BinaryHeap<T>`
- `impl<'a, T: LooseOrd + Copy + 'a> Extend<&'a T> for BinaryHeap<T>`
- `impl<T: LooseOrd> FromIterator<T> for BinaryHeap<T>`
- `impl<T> IntoIterator for BinaryHeap<T>`
- `impl<'a, T> IntoIterator for &'a BinaryHeap<T>`
- `impl<level l, T: LooseOrd> Order<l, T> for ByAtMost`

### std/src/lang/rust/collections/btree_map.rt
- `pub use crate::collections::btree_map::raw_entry::`
- `pub use crate::collections::btree_map::`
- `pub struct BTreeMap<K, V>(RawMap<K, V>)`
- `impl<K, V> BTreeMap<K, V>`
- `pub const fn new() -> Self` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn iter(&self) -> Iter<'_, K, V>`
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V>`
- `pub fn keys(&self) -> Keys<'_, K, V>`
- `pub fn values(&self) -> Values<'_, K, V>`
- `pub fn values_mut(&mut self) -> ValuesMut<'_, K, V>`
- `pub fn into_keys(self) -> IntoKeys<K, V>`
- `pub fn into_values(self) -> IntoValues<K, V>`
- `pub fn first_key_value(&self) -> Option<(&K, &V)>`
- `pub fn last_key_value(&self) -> Option<(&K, &V)>`
- `pub fn first_entry(&mut self) -> Option<OccupiedEntry<'_, K, V>>`
- `pub fn last_entry(&mut self) -> Option<OccupiedEntry<'_, K, V>>`
- `pub fn get<Q: LooseComparable<K>>(&self, key: Q) -> Option<&V>`
- `pub fn get_key_value<Q: LooseComparable<K>>(&self, key: Q) -> Option<(&K, &V)>`
- `pub fn get_mut<Q: LooseComparable<K>>(&mut self, key: Q) -> Option<&mut V>`
- `pub fn contains_key<Q: LooseComparable<K>>(&self, key: Q) -> bool`
- `impl<K: LooseOrd, V> BTreeMap<K, V>`
- `pub fn range<E: LooseOrd, R: RangeBounds<E> + Drop>(&self, range: R) -> Range<'_, K, V> where K: LooseBoundedBy<E>,`
- `pub fn range_mut<E: LooseOrd, R: RangeBounds<E> + Drop>( &mut self, range: R, ) -> RangeMut<'_, K, V> where K: LooseBoundedBy<E>,`
- `impl<K: Drop, V: Drop> BTreeMap<K, V>`
- `pub fn clear(&mut self)`
- `pub fn pop_first(&mut self) -> Option<(K, V)>`
- `pub fn pop_last(&mut self) -> Option<(K, V)>`
- `pub fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>(&mut self, keep: F)`
- `impl<K: LooseOrd + Drop, V: Drop> BTreeMap<K, V>`
- `pub fn extract_if<F, R>(&mut self, range: R, test: F) -> ExtractIf<'_, K, V, R, F> where F: FnMut(&K, &mut V) -> bool + Unconditional, R: RangeBounds<K> + Drop,`
- `pub(super) fn untested_in<R: RangeBounds<K>>(&self, range: &R) -> Untested`
- `pub(super) fn remove_next<R, F>( &mut self, range: &R, rest: &mut Untested, test: &mut F, ) -> Option<(K, V)> where R: RangeBounds<K>, F: FnMut(&K, &mut V) -> bool + Unconditional,`
- `pub fn entry(&mut self, key: K) -> Entry<'_, K, V>`
- `pub fn insert(&mut self, key: K, value: V) -> Option<V>`
- `pub(super) fn replace(&mut self, key: K, value: V) -> Option<K>`
- `pub fn remove<Q: LooseComparable<K>>(&mut self, key: Q) -> Option<V>`
- `pub fn remove_entry<Q: LooseComparable<K>>(&mut self, key: Q) -> Option<(K, V)>`
- `pub fn append(&mut self, other: &mut Self)`
- `pub fn split_off<Q: LooseComparable<K>>(&mut self, key: Q) -> Self`
- `impl<K, V> BTreeMap<K, V>`
- `pub(super) fn from_raw(raw: RawMap<K, V>) -> Self`
- `pub(super) fn raw(&self) -> &RawMap<K, V>`
- `pub(super) fn into_raw(self) -> RawMap<K, V>`
- `impl<K: Ord, V> BTreeMap<K, V>`
- `pub fn from_native(lawful: lawful::BTreeMap<K, V>) -> Self`
- `pub fn into_native(self) -> lawful::BTreeMap<K, V>`
- `impl<K, V> Default for BTreeMap<K, V>`
- `impl<K: Clone, V: Clone> Clone for BTreeMap<K, V>`
- `impl<K: Debug, V: Debug> Debug for BTreeMap<K, V>`
- `impl<K: LooseOrd + Drop, V: Drop, const N: usize> From<[(K, V)`
- `impl<K: LooseOrd + Drop, V: Drop> Extend<(K, V)> for BTreeMap<K, V>`
- `impl<'a, K: LooseOrd + Copy + 'a, V: Copy + 'a> Extend<(&'a K, &'a V)> for BTreeMap<K, V>`
- `impl<K: LooseOrd + Drop, V: Drop> FromIterator<(K, V)> for BTreeMap<K, V>`
- `impl<K: Drop, V: Drop> IntoIterator for BTreeMap<K, V>`
- `impl<'a, K, V> IntoIterator for &'a BTreeMap<K, V>`
- `impl<'a, K, V> IntoIterator for &'a mut BTreeMap<K, V>`
- `impl<K, V, Q: LooseComparable<K>> Index<Q> for BTreeMap<K, V>`
- `impl<K: LoosePartialEq, V: LoosePartialEq> LoosePartialEq for BTreeMap<K, V>`
- `impl<K: LooseEq, V: LooseEq> LooseEq for BTreeMap<K, V>`
- `impl<K: LoosePartialOrd, V: LoosePartialOrd> LoosePartialOrd for BTreeMap<K, V>`
- `impl<K: LooseOrd, V: LooseOrd> LooseOrd for BTreeMap<K, V>`
- `impl<K: LooseHash, V: LooseHash> LooseHash for BTreeMap<K, V>`
- `pub struct ExtractIf<'a, K, V, R, F>`
- `impl<K: LooseOrd + Drop, V: Drop, R, F> Iterator for ExtractIf<'_, K, V, R, F> where R: RangeBounds<K>, F: FnMut(&K, &mut V) -> bool + Unconditional,`

### std/src/lang/rust/collections/btree_set.rt
- `pub struct BTreeSet<K>(BTreeMap<K, ()>)`
- `impl<K> BTreeSet<K>`
- `pub const fn new() -> Self` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub(super) fn from_raw(raw: RawMap<K, ()>) -> Self`
- `pub(super) fn raw(&self) -> &RawMap<K, ()>`
- `pub fn iter(&self) -> Iter<'_, K>`
- `pub fn first(&self) -> Option<&K>`
- `pub fn last(&self) -> Option<&K>`
- `pub fn contains<Q: LooseComparable<K>>(&self, key: Q) -> bool`
- `pub fn get<Q: LooseComparable<K>>(&self, key: Q) -> Option<&K>`
- `impl<K: LooseOrd> BTreeSet<K>`
- `pub fn range<E: LooseOrd, R: RangeBounds<E> + Drop>(&self, range: R) -> Range<'_, K> where K: LooseBoundedBy<E>,`
- `pub fn is_subset(&self, other: &BTreeSet<K>) -> bool`
- `pub fn is_superset(&self, other: &BTreeSet<K>) -> bool`
- `pub fn is_disjoint(&self, other: &BTreeSet<K>) -> bool`
- `impl<K: Drop> BTreeSet<K>`
- `pub fn clear(&mut self)`
- `pub fn pop_first(&mut self) -> Option<K>`
- `pub fn pop_last(&mut self) -> Option<K>`
- `pub fn retain<F: FnMut(&K) -> bool + Unconditional + Drop>(&mut self, mut keep: F)`
- `impl<K: LooseOrd + Drop> BTreeSet<K>`
- `pub fn extract_if<F, R>(&mut self, range: R, test: F) -> ExtractIf<'_, K, R, F> where F: FnMut(&K) -> bool + Unconditional, R: RangeBounds<K> + Drop,`
- `pub fn insert(&mut self, key: K) -> bool`
- `pub fn remove<Q: LooseComparable<K>>(&mut self, key: Q) -> bool`
- `pub fn take<Q: LooseComparable<K>>(&mut self, key: Q) -> Option<K>`
- `pub fn replace(&mut self, key: K) -> Option<K>`
- `pub fn append(&mut self, other: &mut Self)`
- `pub fn split_off<Q: LooseComparable<K>>(&mut self, key: Q) -> Self`
- `impl<K: Ord> BTreeSet<K>`
- `pub fn from_native(lawful: lawful::BTreeSet<K>) -> Self`
- `pub fn into_native(self) -> lawful::BTreeSet<K>`
- `impl<K> Default for BTreeSet<K>`
- `impl<K: Debug> Debug for BTreeSet<K>`
- `impl<K: LooseOrd + Drop, const N: usize> From<[K`
- `impl<K: LooseOrd + Drop> Extend<K> for BTreeSet<K>`
- `impl<K: LooseOrd + Drop> FromIterator<K> for BTreeSet<K>`
- `impl<K: Drop> IntoIterator for BTreeSet<K>`
- `impl<'a, K> IntoIterator for &'a BTreeSet<K>`
- `impl<K: LoosePartialEq> LoosePartialEq for BTreeSet<K>`
- `impl<K: LooseEq> LooseEq for BTreeSet<K>`
- `impl<K: LoosePartialOrd> LoosePartialOrd for BTreeSet<K>`
- `impl<K: LooseOrd> LooseOrd for BTreeSet<K>`
- `impl<K: LooseHash> LooseHash for BTreeSet<K>`
- `pub struct ExtractIf<'a, K, R, F>`
- `impl<K: LooseOrd + Drop, R, F> Iterator for ExtractIf<'_, K, R, F> where R: RangeBounds<K>, F: FnMut(&K) -> bool + Unconditional,`

### std/src/lang/rust/collections/extremes.rt
- macro `ascends!`
- `impl<$($generics)*> $Walk`
- `pub fn min(mut self) -> Option<$Item> where $Item: LooseOrd,`
- `pub fn max(mut self) -> Option<$Item> where $Item: LooseOrd,`

### std/src/lang/rust/collections/hash_map.rt
- `pub struct HashMap<K, V, S = FoldState>(LooseMap<K, V, S>)`
- `impl<K, V> HashMap<K, V>`
- `pub fn new() -> Self` [contract]
- `pub fn with_capacity(capacity: usize) -> Self` [contract]
- `impl<K, V, S> HashMap<K, V, S>`
- `pub const fn with_hasher(hasher: S) -> Self` [contract]
- `pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> Self` [contract]
- `pub fn hasher(&self) -> &S`
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn iter(&self) -> Iter<'_, K, V>`
- `pub fn iter_mut(&mut self) -> IterMut<'_, K, V>`
- `pub fn keys(&self) -> Keys<'_, K, V>`
- `pub fn values(&self) -> Values<'_, K, V>`
- `pub fn values_mut(&mut self) -> ValuesMut<'_, K, V>`
- `pub fn capacity(&self) -> usize`
- `pub fn extract_if<F: FnMut(&K, &mut V) -> bool + Unconditional>( &mut self, test: F, ) -> ExtractIf<'_, K, V, F>`
- `pub fn get<Q: LooseEquivalent<K>>(&self, key: Q) -> Option<&V> where S: BuildHasher,`
- `pub fn get_key_value<Q: LooseEquivalent<K>>(&self, key: Q) -> Option<(&K, &V)> where S: BuildHasher,`
- `pub fn get_mut<Q: LooseEquivalent<K>>(&mut self, key: Q) -> Option<&mut V> where S: BuildHasher,`
- `pub fn get_disjoint_mut<Q, const N: usize>(&mut self, keys: [Q`
- `pub fn contains_key<Q: LooseEquivalent<K>>(&self, key: Q) -> bool where S: BuildHasher,`
- `impl<K: Drop, V, S> HashMap<K, V, S>`
- `pub fn into_keys(self) -> IntoKeys<K, V> where S: Drop,`
- `pub fn into_values(self) -> IntoValues<K, V> where S: Drop,`
- `pub fn drain(&mut self) -> IntoIter<K, V>`
- `impl<K: Drop, V: Drop, S> HashMap<K, V, S>`
- `pub fn clear(&mut self)`
- `pub fn retain<F: FnMut(&K, &mut V) -> bool + Unconditional + Drop>(&mut self, keep: F)`
- `impl<K: LooseHash + LooseEq + Drop, V, S: BuildHasher> HashMap<K, V, S>`
- `pub fn reserve(&mut self, additional: usize)`
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>`
- `pub fn entry(&mut self, key: K) -> Entry<'_, K, V>`
- `pub fn insert(&mut self, key: K, value: V) -> Option<V>`
- `pub fn remove<Q: LooseEquivalent<K>>(&mut self, key: Q) -> Option<V> where S: BuildHasher,`
- `pub fn remove_entry<Q: LooseEquivalent<K>>(&mut self, key: Q) -> Option<(K, V)> where S: BuildHasher,`
- `impl<K: LooseHash + LooseEq + Drop, V: Drop, S: BuildHasher> HashMap<K, V, S>`
- `pub fn shrink_to_fit(&mut self)`
- `pub fn shrink_to(&mut self, capacity: usize)`
- `impl<K: Hash + Eq, V, S: BuildHasher> HashMap<K, V, S>`
- `pub fn from_native(lawful: lawful::HashMap<K, V, S>) -> Self`
- `pub fn into_native(self) -> lawful::HashMap<K, V, S> where K: Drop, V: Drop,`
- `impl<K, V, S: Default> Default for HashMap<K, V, S>`
- `impl<K: Debug, V: Debug, S> Debug for HashMap<K, V, S>`
- `impl<K: LooseHash + LooseEq + Drop, V: Drop, const N: usize> From<[(K, V)`
- `impl<K: LooseHash + LooseEq + Drop, V: Drop, S: BuildHasher> Extend<(K, V)> for HashMap<K, V, S>`
- `impl<'a, K: LooseHash + LooseEq + Copy + 'a, V: Copy + 'a, S: BuildHasher> Extend< (&'a K, &'a V), > for HashMap<K, V, S>`
- `impl<K: LooseHash + LooseEq + Drop, V: Drop, S: BuildHasher + Default> FromIterator< (K, V), > for HashMap<K, V, S>`
- `impl<K: Drop, V, S: Drop> IntoIterator for HashMap<K, V, S>`
- `impl<'a, K, V, S> IntoIterator for &'a HashMap<K, V, S>`
- `impl<'a, K, V, S> IntoIterator for &'a mut HashMap<K, V, S>`
- `impl<K, V, S: BuildHasher, Q: LooseEquivalent<K>> Index<Q> for HashMap<K, V, S>`
- `impl<K: LooseHash + LooseEq, V: LoosePartialEq, S: BuildHasher> LoosePartialEq for HashMap< K, V, S, >`
- `impl<K: LooseHash + LooseEq, V: LooseEq, S: BuildHasher> LooseEq for HashMap<K, V, S>`

### std/src/lang/rust/collections/hash_set.rt
- `pub struct HashSet<K, S = FoldState>(LooseMap<K, (), S>)`
- `impl<K> HashSet<K>`
- `pub fn new() -> Self` [contract]
- `pub fn with_capacity(capacity: usize) -> Self` [contract]
- `impl<K, S> HashSet<K, S>`
- `pub const fn with_hasher(hasher: S) -> Self` [contract]
- `pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> Self` [contract]
- `pub fn hasher(&self) -> &S`
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn capacity(&self) -> usize`
- `pub fn iter(&self) -> Iter<'_, K>`
- `pub fn drain(&mut self) -> Drain<'_, K>`
- `pub fn extract_if<F: FnMut(&K) -> bool + Unconditional>( &mut self, test: F, ) -> ExtractIf<'_, K, F>`
- `pub fn contains<Q: LooseEquivalent<K>>(&self, key: Q) -> bool where S: BuildHasher,`
- `pub fn get<Q: LooseEquivalent<K>>(&self, key: Q) -> Option<&K> where S: BuildHasher,`
- `pub fn take<Q: LooseEquivalent<K>>(&mut self, key: Q) -> Option<K> where S: BuildHasher,`
- `impl<K: Drop, S> HashSet<K, S>`
- `pub fn clear(&mut self)`
- `pub fn retain<F: FnMut(&K) -> bool + Unconditional + Drop>(&mut self, mut keep: F)`
- `pub fn remove<Q: LooseEquivalent<K>>(&mut self, key: Q) -> bool where S: BuildHasher,`
- `impl<K: LooseHash + LooseEq, S: BuildHasher> HashSet<K, S>`
- `pub fn is_subset(&self, other: &HashSet<K, S>) -> bool`
- `pub fn is_superset(&self, other: &HashSet<K, S>) -> bool`
- `pub fn is_disjoint(&self, other: &HashSet<K, S>) -> bool`
- `impl<K: LooseHash + LooseEq + Drop, S: BuildHasher> HashSet<K, S>`
- `pub fn reserve(&mut self, additional: usize)`
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>`
- `pub fn insert(&mut self, key: K) -> bool`
- `pub fn replace(&mut self, key: K) -> Option<K>`
- `pub fn shrink_to_fit(&mut self)`
- `pub fn shrink_to(&mut self, capacity: usize)`
- `impl<K: Hash + Eq, S: BuildHasher> HashSet<K, S>`
- `pub fn from_native(lawful: lawful::HashSet<K, S>) -> Self`
- `pub fn into_native(self) -> lawful::HashSet<K, S> where K: Drop,`
- `impl<K, S: Default> Default for HashSet<K, S>`
- `impl<K: Debug, S> Debug for HashSet<K, S>`
- `impl<K: LooseHash + LooseEq + Drop, const N: usize> From<[K`
- `impl<K: LooseHash + LooseEq + Drop, S: BuildHasher> Extend<K> for HashSet<K, S>`
- `impl<K: LooseHash + LooseEq + Drop, S: BuildHasher + Default> FromIterator<K> for HashSet<K, S>`
- `impl<K, S: Drop> IntoIterator for HashSet<K, S>`
- `impl<'a, K, S> IntoIterator for &'a HashSet<K, S>`
- `impl<'a, K: LooseHash + LooseEq + Copy + 'a, S: BuildHasher> Extend<&'a K> for HashSet<K, S>`
- `impl<K: LooseHash + LooseEq, S: BuildHasher> LoosePartialEq for HashSet<K, S>`
- `impl<K: LooseHash + LooseEq, S: BuildHasher> LooseEq for HashSet<K, S>`
- `pub struct ExtractIf<'a, K, F>`
- `impl<K, F: FnMut(&K) -> bool + Unconditional> Iterator for ExtractIf<'_, K, F>`

### std/src/lang/rust/collections/queries.rt
- `pub use crate::third_party::equivalent::traits::`
- `impl<T: LooseHash + LooseEq, K: BorrowSlice<T>> LooseEquivalent<K> for &[T]`
- `impl<T: LooseOrd, K: BorrowSlice<T>> LooseComparable<K> for &[T]`
- `impl<K: BorrowStr> LooseEquivalent<K> for &str`
- `impl<K: BorrowStr> LooseComparable<K> for &str`
- macro `as_the_lawful!`
- `impl<'a> LooseEquivalent<$key> for $query`
- `impl<'a> LooseComparable<$key> for $query`
- macro `as_lent!`
- `impl<'a> LooseEquivalent<$key> for $query`
- `impl<'a> LooseComparable<$key> for $query`
- `pub(super) struct LooseQuery<Q>(pub(super) Q)`
- `impl<K, Q: LooseComparable<K>> Sought<K> for LooseQuery<Q>`
- `pub(super) struct ByLooseOrd`
- `impl<K: LooseOrd> Order<K> for ByLooseOrd`
- `pub trait LooseBoundedBy<E>`
- `impl<K: LooseOrd> LooseBoundedBy<K> for K`
- macro `by_target!`
- `impl<T: LooseOrd> LooseBoundedBy<T> for $key`
- macro `by_query!`
- `impl<'e, $($generics)*> LooseBoundedBy<$end> for $key`

### std/src/lang/rust/collections/set_operations.rt
- macro `operation!`
- `impl<K: LooseOrd> BTreeSet<K>`
- `pub fn $method<'a>(&'a self, other: &'a BTreeSet<K>) -> Merged<'a, K>`
- `impl<K: LooseHash + LooseEq, S: BuildHasher> HashSet<K, S>`
- `pub fn $method<'a>(&'a self, other: &'a HashSet<K, S>) -> Selected<'a, K, S>`
- `pub struct Merged<'a, K>`
- `impl<'a, K> Merged<'a, K>`
- `pub fn min(mut self) -> Option<&'a K> where K: LooseOrd,`
- `impl<'a, K: LooseOrd> Iterator for Merged<'a, K>`
- `impl<K: LooseOrd + Debug> Debug for Merged<'_, K>`
- `pub struct Selected<'a, K, S = FoldState>`
- `impl<'a, K, S> Selected<'a, K, S>`
- `impl<'a, K: LooseHash + LooseEq, S: BuildHasher> Iterator for Selected<'a, K, S>`
- `impl<K: LooseHash + LooseEq + Debug, S: BuildHasher> Debug for Selected<'_, K, S>`
- `impl<'b, K: LooseOrd + Clone + Drop> BitOr<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: LooseHash + LooseEq + Clone + Drop, S: BuildHasher + Default> BitOr<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: LooseOrd + Clone + Drop> BitAnd<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: LooseHash + LooseEq + Clone + Drop, S: BuildHasher + Default> BitAnd<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: LooseOrd + Clone + Drop> Sub<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: LooseHash + LooseEq + Clone + Drop, S: BuildHasher + Default> Sub<&'b HashSet<K, S>> for &HashSet<K, S>`
- `impl<'b, K: LooseOrd + Clone + Drop> BitXor<&'b BTreeSet<K>> for &BTreeSet<K>`
- `impl<'b, K: LooseHash + LooseEq + Clone + Drop, S: BuildHasher + Default> BitXor<&'b HashSet<K, S>> for &HashSet<K, S>`

### std/src/lang/rust/collections.rt
- `pub mod btree_map`
- `pub use binary_heap::`
- `pub use btree_map::BTreeMap`
- `pub use btree_set::`
- `pub use crate::collections::hash_map::loose::`
- `pub use hash_map::HashMap`
- `pub use hash_set::`
- `pub use queries::`
- `pub use set_operations::`

### std/src/lang/rust/halves.rt
- `impl<T> VecDeque<T>`
- `pub fn contains(&self, value: &T) -> bool where T: PartialEq,`

### std/src/lang/rust/lists.rt
- `pub trait LooseSort<'a>: Sort<'a>`
- `impl<'a, T> LooseSort<'a> for &'a mut [T]`
- `impl<T> VecDeque<T>`
- `pub fn binary_search(&self, value: &T) -> Result<usize, usize> where T: LooseOrd,`
- `pub fn binary_search_by_key<'a, K, F>(&'a self, key: &K, mut key_of: F) -> Result<usize, usize> where K: LooseOrd + Drop, F: FnMut(&'a T) -> K + Unconditional + Drop,`
- `impl<T> LinkedList<T>`
- `pub fn contains(&self, value: &T) -> bool where T: LoosePartialEq,`

### std/src/lang/rust/mixed.rt
- macro `text!`
- `impl Text for $form`
- `impl<T: Text> Text for &T`
- `impl<R: IntoOwned<Owned = O> + Text, O: Text> Text for Cow<R, O>`
- macro `equal_one_way!`
- `impl<'a> LoosePartialEq<$right> for $left`
- macro `equal!`

### std/src/lang/rust/queues.rt
- `impl<T: LoosePartialEq> LoosePartialEq for VecDeque<T>`
- `impl<T: LoosePartialEq> LoosePartialEq for LinkedList<T>`
- macro `by_elements!`
- `impl<T: LooseEq> LooseEq for $Queue<T>`
- `impl<T: LoosePartialOrd> LoosePartialOrd for $Queue<T>`
- `impl<T: LooseOrd> LooseOrd for $Queue<T>`
- `impl<T: LooseHash> LooseHash for $Queue<T>`
- macro `equal_to_slices!`
- `impl<$($more)*> LoosePartialEq<$other> for VecDeque<T> where T: LoosePartialEq<U>,`

### std/src/lang/rust/sync/condvar.rt
- `pub struct Condvar`
- `impl Condvar`
- `pub const fn new() -> Condvar`
- `pub fn wait<'a, T>(&self, guard: MutexGuard<'a, T>) -> LockResult<MutexGuard<'a, T>>`
- `pub fn wait_while<'a, T, F>(&self, mut guard: MutexGuard<'a, T>, mut condition: F) -> LockResult<MutexGuard<'a, T>> where F: FnMut(&mut T) -> bool + Unconditional + Drop,`
- `pub fn wait_timeout<'a, T>( &self, guard: MutexGuard<'a, T>, timeout: Duration, ) -> LockResult<(MutexGuard<'a, T>, WaitTimeoutResult)>`
- `pub fn wait_timeout_while<'a, T, F>( &self, mut guard: MutexGuard<'a, T>, timeout: Duration, mut condition: F, ) -> LockResult<(MutexGuard<'a, T>, WaitTimeoutResult)> where F: FnMut(&mut T) -> bool + Unconditional + Drop,`
- `pub fn notify_one(&self)`
- `pub fn notify_all(&self)`
- `impl Debug for Condvar`
- `pub struct WaitTimeoutResult(bool)`
- `impl WaitTimeoutResult`
- `pub fn timed_out(&self) -> bool`

### std/src/lang/rust/sync/errors.rt
- `pub type LockResult<T> = Result<T, PoisonError<T>>`
- `pub type TryLockResult<T> = Result<T, TryLockError<T>>`
- `pub struct PoisonError<T>(T)`
- `impl<T> PoisonError<T>`
- `pub fn new(guard: T) -> PoisonError<T>`
- `pub fn into_inner(self) -> T`
- `pub fn get_ref(&self) -> &T`
- `pub fn get_mut(&mut self) -> &mut T`
- `impl<T> Debug for PoisonError<T>`
- `impl<T> Display for PoisonError<T>`
- `impl<T> Error for PoisonError<T>`
- `pub enum TryLockError<T>`
- `impl<T> Debug for TryLockError<T>`
- `impl<T> Display for TryLockError<T>`
- `impl<T> Error for TryLockError<T>`

### std/src/lang/rust/sync/mpsc/channel.rt
- `pub(super) const UNBOUNDED: usize = usize::MAX`
- `pub(super) struct Channel<T>`
- `impl<T: Drop> State<T>`
- `impl<T> Blocked<T>`
- `pub(super) enum Missing`
- `impl<T> Channel<T>`
- `pub(super) fn new(bound: usize) -> Channel<T>`
- `pub(super) fn add_sender(&self)`
- `pub(super) fn remove_sender(&self)`
- `impl<T: Drop> Channel<T>`
- `pub(super) fn try_send(&self, message: T) -> Result<(), TrySendError<T>>`
- `pub(super) fn send(&self, message: T) -> Result<(), SendError<T>>`
- `pub(super) fn take(&self, batch: &mut VecDeque<T>, will_wait: bool) -> Result<T, Missing>`
- `pub(super) fn remove_receiver(&self) -> VecDeque<T>`

### std/src/lang/rust/sync/mpsc/errors.rt
- `pub struct SendError<T>(pub T)`
- `impl<T> Debug for SendError<T>`
- `impl<T> Display for SendError<T>`
- `impl<T> Error for SendError<T>`
- `pub enum TrySendError<T>`
- `impl<T> Debug for TrySendError<T>`
- `impl<T> Display for TrySendError<T>`
- `impl<T> Error for TrySendError<T>`
- `impl<T> From<SendError<T>> for TrySendError<T>`
- `pub struct RecvError`
- `impl Display for RecvError`
- `impl Error for RecvError`
- `pub enum TryRecvError`
- `impl Display for TryRecvError`
- `impl Error for TryRecvError`
- `impl From<RecvError> for TryRecvError`
- `pub enum RecvTimeoutError`
- `impl Display for RecvTimeoutError`
- `impl Error for RecvTimeoutError`
- `impl From<RecvError> for RecvTimeoutError`

### std/src/lang/rust/sync/mpsc/signal.rt
- `pub(super) struct Signal(AtomicU32)`
- `impl Signal`
- `pub(super) fn new() -> Signal`
- `pub(super) fn count(&self) -> u32`
- `pub(super) fn advance(&self) -> bool`
- `pub(super) fn wake(&self)`
- `pub(super) fn wait(&self, seen: u32)`
- `pub(super) fn wait_timeout(&self, seen: u32, timeout: Duration)`

### std/src/lang/rust/sync/mpsc.rt
- `pub use errors::`
- `pub fn channel<T>() -> (Sender<T>, Receiver<T>)`
- `pub fn sync_channel<T>(bound: usize) -> (SyncSender<T>, Receiver<T>)`
- `pub struct Sender<T>(SyncSender<T>)`
- `impl<T: Drop> Drop for Sender<T>`
- `impl<T: Drop> Sender<T>`
- `pub fn send(&self, message: T) -> Result<(), SendError<T>>`
- `impl<T> Clone for Sender<T>`
- `pub struct SyncSender<T>(Arc<Channel<T>>)`
- `impl<T: Drop> SyncSender<T>`
- `pub fn send(&self, message: T) -> Result<(), SendError<T>>`
- `pub fn try_send(&self, message: T) -> Result<(), TrySendError<T>>`
- `impl<T> Clone for SyncSender<T>`
- `impl<T: Drop> Drop for SyncSender<T>`
- `pub struct Receiver<T>`
- `impl<T: Drop> Receiver<T>`
- `pub fn recv(&self) -> Result<T, RecvError>`
- `pub fn try_recv(&self) -> Result<T, TryRecvError>`
- `pub fn recv_timeout(&self, timeout: Duration) -> Result<T, RecvTimeoutError>`
- `impl<T> Receiver<T>`
- `pub fn iter(&self) -> Iter<'_, T>`
- `pub fn try_iter(&self) -> TryIter<'_, T>`
- `impl<T: Drop> Drop for Receiver<T>`
- `pub struct Iter<'a, T>`
- `impl<T: Drop> Iterator for Iter<'_, T>`
- `pub struct TryIter<'a, T>`
- `impl<T: Drop> Iterator for TryIter<'_, T>`
- `pub struct IntoIter<T>`
- `impl<T: Drop> Drop for IntoIter<T>`
- `impl<T: Drop> Iterator for IntoIter<T>`
- `impl<'a, T: Drop> IntoIterator for &'a Receiver<T>`
- `impl<T: Drop> IntoIterator for Receiver<T>`
- macro `shown_by_name!`
- `impl<T> Debug for $End<T>`
- macro `shown_with_receiver!`
- `impl<T: Debug> Debug for $type`

### std/src/lang/rust/sync/mutex/object.rt
- `impl<T, D: DynDrop> FromSizedCell<Mutex<T>> for Mutex<D>`
- `pub struct RefMutex<'a, D>(sync::RefMutex<'a, D>)`
- `impl<D> Copy for RefMutex<'_, D>`
- `impl<D> Clone for RefMutex<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RefMutex<'b, D>`
- `unsafe impl<'a, #[may_dangle] D> LendCell<'a, D> for Mutex<D>`
- `impl<'a, T, D: DynDrop> FromSized<&'a Mutex<T>> for RefMutex<'a, D>`
- `impl<'a, D> RefMutex<'a, D>`
- `pub fn lock(self) -> LockResult<MutexGuardDyn<'a, D>>`
- `pub fn try_lock(self) -> TryLockResult<MutexGuardDyn<'a, D>>`
- `pub fn is_poisoned(self) -> bool`
- `pub fn clear_poison(self)`
- `pub struct MutexGuardDyn<'a, D>(sync::MutexGuardDyn<'a, D>)`
- `impl<D> Drop for MutexGuardDyn<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for MutexGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsizedMut<'a> for MutexGuardDyn<'b, D>`
- `impl<D: DynDebug> Debug for RefMutex<'_, D>`

### std/src/lang/rust/sync/mutex.rt
- `pub use object::`
- `pub struct Mutex<T>(sync::Mutex<T>)`
- `impl<T> Mutex<T>`
- `pub const fn new(value: T) -> Mutex<T>`
- `pub fn lock(&self) -> LockResult<MutexGuard<'_, T>>`
- `pub(super) fn relock(&self) -> MutexGuard<'_, T>`
- `pub fn try_lock(&self) -> TryLockResult<MutexGuard<'_, T>>`
- `pub fn get_mut(&mut self) -> LockResult<&mut T>`
- `pub fn into_inner(self) -> LockResult<T>`
- `pub fn is_poisoned(&self) -> bool`
- `pub fn clear_poison(&self)`
- `impl<T: Default> Default for Mutex<T>`
- `impl<T> From<T> for Mutex<T>`
- `impl<T: Debug> Debug for Mutex<T>`
- `pub struct MutexGuard<'a, T>`
- `impl<'a, T> MutexGuard<'a, T>`
- `pub(super) fn release(this: MutexGuard<'a, T>) -> &'a Mutex<T>`
- `impl<T> Deref for MutexGuard<'_, T>`
- `impl<T> DerefMut for MutexGuard<'_, T>`
- `impl<T: Debug> Debug for MutexGuard<'_, T>`
- `impl<T: Display> Display for MutexGuard<'_, T>`

### std/src/lang/rust/sync/rw_lock/object.rt
- `impl<T, D: DynDrop> FromSizedCell<RwLock<T>> for RwLock<D>`
- `pub struct RefRwLock<'a, D>(sync::RefRwLock<'a, D>)`
- `impl<D> Copy for RefRwLock<'_, D>`
- `impl<D> Clone for RefRwLock<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RefRwLock<'b, D>`
- `unsafe impl<'a, #[may_dangle] D> LendCell<'a, D> for RwLock<D>`
- `impl<'a, T, D: DynDrop> FromSized<&'a RwLock<T>> for RefRwLock<'a, D>`
- `impl<'a, D> RefRwLock<'a, D>`
- `pub fn read(self) -> LockResult<RwLockReadGuardDyn<'a, D>>`
- `pub fn try_read(self) -> TryLockResult<RwLockReadGuardDyn<'a, D>>`
- `pub fn write(self) -> LockResult<RwLockWriteGuardDyn<'a, D>>`
- `pub fn try_write(self) -> TryLockResult<RwLockWriteGuardDyn<'a, D>>`
- `pub fn is_poisoned(self) -> bool`
- `pub fn clear_poison(self)`
- `impl<D: DynDebug> Debug for RefRwLock<'_, D>`

### std/src/lang/rust/sync/rw_lock.rt
- `pub use object::RefRwLock`
- `pub struct RwLock<T>(sync::RwLock<T>)`
- `impl<T> RwLock<T>`
- `pub const fn new(value: T) -> RwLock<T>`
- `pub fn into_inner(self) -> LockResult<T>`
- `pub fn is_poisoned(&self) -> bool`
- `pub fn clear_poison(&self)`
- `impl<T: Drop> RwLock<T>`
- `pub fn read(&self) -> LockResult<RwLockReadGuard<'_, T>>`
- `pub fn try_read(&self) -> TryLockResult<RwLockReadGuard<'_, T>>`
- `pub fn write(&self) -> LockResult<RwLockWriteGuard<'_, T>>`
- `pub fn try_write(&self) -> TryLockResult<RwLockWriteGuard<'_, T>>`
- `pub fn get_mut(&mut self) -> LockResult<&mut T>`
- `impl<T: Default> Default for RwLock<T>`
- `impl<T> From<T> for RwLock<T>`
- `impl<T: Debug + Drop> Debug for RwLock<T>`

### std/src/lang/rust/sync.rt
- `pub mod mpsc`
- `pub use condvar::`
- `pub use crate::sync::*`
- `pub use errors::`
- `pub use mutex::`
- `pub use rw_lock::`

### std/src/lang/rust/thread.rt
- `pub use crate::thread::*`
- `pub type Result<T> = core::result::Result<T, Infallible>`
- `pub fn spawn<F, T>(work: F) -> JoinHandle<T> where F: FnOnce() -> T + Unconditional + Send + 'static, T: Send + Drop + 'static,`
- `impl<T: Drop> Shared<T>`
- `pub struct JoinHandle<T>`
- `impl<T: Drop> JoinHandle<T>`
- `pub fn thread(&self) -> &Thread`
- `pub fn is_finished(&self) -> bool`
- `pub fn join(mut self) -> Result<T>`
- `impl<T: Drop> Drop for JoinHandle<T>`
- `impl<T> Debug for JoinHandle<T>`
- `pub struct Builder`
- `impl Builder`
- `pub fn new() -> Builder`
- `pub fn name(self, name: String) -> Builder`
- `pub fn stack_size(self, size: usize) -> Builder`
- `pub fn spawn<F, T>(self, work: F) -> io::Result<JoinHandle<T>> where F: FnOnce() -> T + Unconditional + Send + Drop + 'static, T: Send + Drop + 'static,`
- `pub fn spawn_scoped<'scope, 'env, F, T>( self, scope: &Scope<'scope, 'env>, work: F, ) -> io::Result<ScopedJoinHandle<'scope, T>> where F: FnOnce() -> T + Unconditional + Send + Drop + 'scope, T: Send + Drop + 'scope,`
- `pub fn scope<'env, F, T>(work: F) -> T where F: for<'scope> FnOnce(&'scope Scope<'scope, 'env>) -> T + Unconditional,`
- `pub struct Scope<'scope, 'env: 'scope>`
- `impl<'scope, 'env> Scope<'scope, 'env>`
- `pub fn spawn<F, T>(&self, work: F) -> ScopedJoinHandle<'scope, T> where F: FnOnce() -> T + Unconditional + Send + 'scope, T: Send + Drop + 'scope,`
- `pub struct ScopedJoinHandle<'scope, T>`
- `impl<T: Drop> Drop for ScopedJoinHandle<'_, T>`
- `impl<T: Drop> ScopedJoinHandle<'_, T>`
- `pub fn thread(&self) -> &Thread`
- `pub fn is_finished(&self) -> bool`
- `pub fn join(self) -> Result<T>`

### std/src/lang/rust.rt
- `pub mod borrow`
- `pub mod collections`
- `pub mod sync`
- `pub mod thread`
- `pub use core::lang::rust::`
- `pub mod names`
- `pub use super::borrow::Borrow`
- `pub use super::collections::`
- `pub use super::collections::`
- `pub use super::`
- `pub mod prelude`
- `pub use super::lists::LooseSort`
- `pub mod native`
- `pub use crate::borrow::Borrow`
- `pub use crate::collections::binary_heap::PeekMut`
- `pub use crate::collections::hash_map::`
- `pub use crate::collections::`
- `pub use crate::`
- `pub use core::cmp::`
- `pub use core::hash::Hash`

### std/src/lang.rt
- `pub mod rust`

### std/src/lib.rt
- `pub mod alloc`
- `pub mod any`
- `pub mod backtrace`
- `pub mod borrow`
- `pub mod boxed`
- `pub mod collections`
- `pub mod env`
- `pub mod error`
- `pub mod ffi`
- `pub mod fmt`
- `pub mod fs`
- `pub mod io`
- `pub mod lang`
- `pub mod net`
- `pub mod object`
- `pub mod os`
- `pub mod panic`
- `pub mod path`
- `pub mod pin`
- `pub mod prelude`
- `pub mod process`
- `pub mod rc`
- `pub mod rt`
- `pub mod signal`
- `pub mod slice`
- `pub mod slot`
- `pub mod string`
- `pub mod sync`
- `pub mod task`
- `pub mod thread`
- `pub mod time`
- `pub mod vec`
- `pub use core::algebra`
- `pub use ::alloc::global_allocator`
- `pub use core::`
- `pub use thread::thread_local`
- `pub use core::`
- `pub use core::`
- `pub use core::`
- `pub mod hash`
- `pub use crate::collections::hash_map::RandomState`
- `pub use core::hash::*`

### std/src/macros.rt
- macro `format_args!`
- macro `eager_args!`
- macro `eager_args_nl!`
- macro `pieces!`
- macro `pieces_nl!`
- macro `pieces_value!`
- macro `Debug!`
- macro `format!`
- macro `write!`
- macro `writeln!`
- macro `to_output!`
- macro `to_output_nl!`
- macro `to_error!`
- macro `to_error_nl!`
- macro `print!`
- macro `println!`
- macro `eprint!`
- macro `eprintln!`
- macro `dbg!`
- macro `panic!`
- macro `unreachable!`
- macro `todo!`
- macro `unimplemented!`
- macro `assert!`
- macro `assert_eq!`
- macro `assert_ne!`
- macro `debug_assert!`
- macro `debug_assert_eq!`
- macro `debug_assert_ne!`
- macro `assert_comparison!`
- macro `asserted_text!`

### std/src/net/dns/exchange.rt
- `pub(super) enum Outcome`
- `pub(super) fn ask(resolver: &Resolver, name: &Name) -> io::Result<Outcome>`
- `impl Question`

### std/src/net/dns/message.rt
- `pub const IPV4: u16 = 1`
- `pub const IPV6: u16 = 28`
- `pub struct Name(Vec<u8>)`
- `impl Name`
- `pub fn new(host: &[u8], domain: &[u8]) -> Option<Name>`
- `pub fn question(&self, id: u16, kind: u16) -> Vec<u8>`
- `pub enum Answer`
- `pub fn answer_to(question: &[u8], message: &[u8]) -> Option<Answer>`
- `impl<'a> Record<'a>`

### std/src/net/dns/settings.rt
- `pub struct Resolver`
- `impl Resolver`
- `pub fn of_system() -> io::Result<Resolver>`
- `pub fn parse(text: &[u8]) -> Resolver`

### std/src/net/dns.rt
- `pub mod message`
- `pub use settings::Resolver`
- `impl Resolver`
- `pub fn look_up(&self, host: &str) -> io::Result<Vec<IpAddr>>`

### std/src/net/encoding.rt
- `pub(super) fn family(address: SocketAddr) -> Family`
- `pub(super) fn encode(address: SocketAddr) -> RawAddress`
- `pub(super) fn decode(address: RawAddress) -> io::Result<SocketAddr>`

### std/src/net/ip.rt
- `pub enum IpAddr`
- `impl Model for IpAddr`
- `impl IpAddr`
- `pub const fn is_ipv4(&self) -> bool` [contract]
- `pub const fn is_ipv6(&self) -> bool` [contract]
- `pub const fn is_unspecified(&self) -> bool` [contract]
- `pub const fn is_loopback(&self) -> bool` [contract]
- `pub const fn is_multicast(&self) -> bool` [contract]
- `pub const fn to_canonical(&self) -> IpAddr` [contract]
- `impl From<Ipv4Addr> for IpAddr`
- `impl From<Ipv6Addr> for IpAddr`
- `impl From<[u8`
- `impl From<[u8`
- `impl From<[u16`
- `impl Display for IpAddr`
- `impl Debug for IpAddr`
- `impl FromStr for IpAddr`

### std/src/net/ipv4.rt
- `pub struct Ipv4Addr`
- `impl Model for Ipv4Addr`
- `impl Ipv4Addr`
- `pub const BITS: u32 = 32`
- `pub const BROADCAST: Ipv4Addr = Ipv4Addr::from_bits(0xffff_ffff)`
- `pub const LOCALHOST: Ipv4Addr = Ipv4Addr::from_bits(0x7f00_0001)`
- `pub const UNSPECIFIED: Ipv4Addr = Ipv4Addr::from_bits(0)`
- `pub const fn new(a: u8, b: u8, c: u8, d: u8) -> Ipv4Addr` [contract]
- `pub const fn from_octets(octets: [u8`
- `pub const fn octets(&self) -> [u8`
- `pub const fn from_bits(bits: u32) -> Ipv4Addr` [contract]
- `pub const fn to_bits(self) -> u32` [contract]
- `pub const fn to_ipv6_compatible(&self) -> Ipv6Addr` [contract]
- `pub const fn to_ipv6_mapped(&self) -> Ipv6Addr` [contract]
- `pub const fn is_unspecified(&self) -> bool` [contract]
- `pub const fn is_loopback(&self) -> bool` [contract]
- `pub const fn is_private(&self) -> bool` [contract]
- `pub const fn is_link_local(&self) -> bool` [contract]
- `pub const fn is_documentation(&self) -> bool` [contract]
- `pub const fn is_multicast(&self) -> bool` [contract]
- `pub const fn is_broadcast(&self) -> bool` [contract]
- `impl From<[u8`
- `impl From<u32> for Ipv4Addr`
- `impl From<Ipv4Addr> for u32`
- `impl BitAnd for Ipv4Addr`
- `impl BitOr for Ipv4Addr`
- `impl Not for Ipv4Addr`
- `impl Display for Ipv4Addr`
- `impl Debug for Ipv4Addr`
- `impl FromStr for Ipv4Addr`

### std/src/net/ipv6.rt
- `pub struct Ipv6Addr`
- `impl Model for Ipv6Addr`
- `impl Ipv6Addr`
- `pub const BITS: u32 = 128`
- `pub const LOCALHOST: Ipv6Addr = Ipv6Addr::from_bits(1)`
- `pub const UNSPECIFIED: Ipv6Addr = Ipv6Addr::from_bits(0)`
- `pub const fn new(a: u16, b: u16, c: u16, d: u16, e: u16, f: u16, g: u16, h: u16) -> Ipv6Addr` [contract]
- `pub const fn from_segments(segments: [u16`
- `pub const fn segments(&self) -> [u16`
- `pub const fn from_octets(octets: [u8`
- `pub const fn octets(&self) -> [u8`
- `pub const fn from_bits(bits: u128) -> Ipv6Addr` [contract]
- `pub const fn to_bits(self) -> u128` [contract]
- `pub const fn to_ipv4(&self) -> Option<Ipv4Addr> result ≡ cond (eqb (self.now / 2 ^ 32) 0 || eqb (self.now / 2 ^ 32) 0xffff) (Some (self.now % 2 ^ 32)) None }` [contract]
- `pub const fn to_ipv4_mapped(&self) -> Option<Ipv4Addr>` [contract]
- `pub const fn to_canonical(&self) -> IpAddr` [contract]
- `pub const fn is_unspecified(&self) -> bool` [contract]
- `pub const fn is_loopback(&self) -> bool` [contract]
- `pub const fn is_unique_local(&self) -> bool` [contract]
- `pub const fn is_unicast_link_local(&self) -> bool` [contract]
- `pub const fn is_multicast(&self) -> bool` [contract]
- `impl From<[u8`
- `impl From<[u16`
- `impl From<u128> for Ipv6Addr`
- `impl From<Ipv6Addr> for u128`
- `impl BitAnd for Ipv6Addr`
- `impl BitOr for Ipv6Addr`
- `impl Not for Ipv6Addr`
- `impl Display for Ipv6Addr`
- `impl Debug for Ipv6Addr`
- `impl FromStr for Ipv6Addr`

### std/src/net/lookup.rt
- `pub trait ToSocketAddrs`
- `impl ToSocketAddrs for SocketAddr`
- `impl ToSocketAddrs for SocketAddrV4`
- `impl ToSocketAddrs for SocketAddrV6`
- `impl ToSocketAddrs for (IpAddr, u16)`
- `impl ToSocketAddrs for (Ipv4Addr, u16)`
- `impl ToSocketAddrs for (Ipv6Addr, u16)`
- `impl ToSocketAddrs for (&str, u16)`
- `impl ToSocketAddrs for (String, u16)`
- `impl ToSocketAddrs for &str`
- `impl ToSocketAddrs for String`
- `impl ToSocketAddrs for &[SocketAddr]`
- `impl<A: ToSocketAddrs> ToSocketAddrs for &A`
- `pub(super) fn unresolved() -> Error`

### std/src/net/parse.rt
- `pub struct AddrParseError(pub(super) Expected)`
- `pub(super) enum Expected`
- `impl Display for AddrParseError`
- `impl Error for AddrParseError`
- `pub(super) fn ip(text: &str) -> Option<IpAddr>` [contract]
- `pub(super) fn ipv4(text: &str) -> Option<Ipv4Addr>` [contract]
- `pub(super) fn ipv6(text: &str) -> Option<Ipv6Addr>` [contract]
- `pub(super) fn socket(text: &str) -> Option<SocketAddr> (address : specs.net.SocketV4 ⊎ specs.net.SocketV6) → result ≡ Some address ↔ specs.net.IsSocket text.now address }` [contract]
- `pub(super) fn socket_v4(text: &str) -> Option<SocketAddrV4>` [contract]
- `pub(super) fn socket_v6(text: &str) -> Option<SocketAddrV6>` [contract]

### std/src/net/show.rt
- `pub(super) fn ipv4(address: Ipv4Addr) -> Text` [contract]
- `pub(super) fn ipv6(address: Ipv6Addr) -> Text` [contract]
- `pub(super) fn socket_v4(address: &SocketAddrV4) -> Text` [contract]
- `pub(super) fn socket_v6(address: &SocketAddrV6) -> Text` [contract]
- `pub(super) struct Text`
- `impl Model for Text`
- `impl Text`
- `pub(super) fn as_str(&self) -> &str` [contract]
- `pub(super) fn socket(name: &str, socket: &Socket, shows_peer: bool, f: &mut Formatter<'_>) -> fmt::Result`

### std/src/net/socket/address.rt
- `pub(crate) struct RawAddress`
- `impl RawAddress`
- `pub(crate) fn new(family: u8) -> RawAddress` [contract]
- `pub(crate) fn push(&mut self, data: &[u8])` [contract]
- `pub(super) fn filled(bytes: [u8`
- `pub(crate) fn as_slice(&self) -> &[u8]`
- `pub(crate) fn truncate(&mut self, size: usize)`

### std/src/net/socket/options.rt
- `impl Socket`
- `pub(crate) fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub(crate) fn reuse_address(&self) -> io::Result<()>`
- `pub(crate) fn nodelay(&self) -> io::Result<bool>`
- `pub(crate) fn set_nodelay(&self, is_on: bool) -> io::Result<()>`
- `pub(crate) fn broadcast(&self) -> io::Result<bool>`
- `pub(crate) fn set_broadcast(&self, is_on: bool) -> io::Result<()>`
- `pub(crate) fn read_timeout(&self) -> io::Result<Option<Duration>>`
- `pub(crate) fn set_read_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub(crate) fn write_timeout(&self) -> io::Result<Option<Duration>>`
- `pub(crate) fn set_write_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub(crate) fn ttl(&self) -> io::Result<u32>`
- `pub(crate) fn set_ttl(&self, ttl: u32) -> io::Result<()>`
- `pub(crate) fn multicast_ttl_v4(&self) -> io::Result<u32>`
- `pub(crate) fn set_multicast_ttl_v4(&self, ttl: u32) -> io::Result<()>`
- `pub(crate) fn multicast_loop_v4(&self) -> io::Result<bool>`
- `pub(crate) fn set_multicast_loop_v4(&self, is_on: bool) -> io::Result<()>`
- `pub(crate) fn multicast_loop_v6(&self) -> io::Result<bool>`
- `pub(crate) fn set_multicast_loop_v6(&self, is_on: bool) -> io::Result<()>`
- `pub(crate) fn join_v4(&self, membership: [u8`
- `pub(crate) fn leave_v4(&self, membership: [u8`
- `pub(crate) fn join_v6(&self, membership: [u8`
- `pub(crate) fn leave_v6(&self, membership: [u8`
- `pub(crate) fn take_error(&self) -> io::Result<Option<Error>>`

### std/src/net/socket.rt
- `pub(crate) use address::RawAddress`
- `pub(crate) const AF_UNIX: u8 = 1`
- `pub(crate) const AF_INET: u8 = 2`
- `pub(crate) const AF_INET6: u8 = 10`
- `pub(crate) enum Family`
- `pub(crate) enum Kind`
- `pub(crate) struct Socket(pub(crate) OwnedFd)`
- `impl Drop for Socket`
- `impl Socket`
- `pub(crate) fn new(family: Family, kind: Kind) -> io::Result<Socket>`
- `pub(crate) fn pair(kind: Kind) -> io::Result<(Socket, Socket)>`
- `pub(crate) fn try_clone(&self) -> io::Result<Socket>`
- `pub(crate) fn bind(&self, address: &[u8]) -> io::Result<()>`
- `pub(crate) fn listen(&self, backlog: u32) -> io::Result<()>`
- `pub(crate) fn accept(&self) -> io::Result<(Socket, RawAddress)>`
- `pub(crate) fn connect(&self, address: &[u8]) -> io::Result<()>`
- `pub(crate) fn connect_timeout(&self, address: &[u8], timeout: Duration) -> io::Result<()>`
- `pub(crate) fn shutdown(&self, how: Shutdown) -> io::Result<()>`
- `pub(crate) fn local_address(&self) -> io::Result<RawAddress>`
- `pub(crate) fn peer_address(&self) -> io::Result<RawAddress>`
- `pub(crate) fn read(&self, buffer: &mut [u8]) -> io::Result<usize>` [contract]
- `pub(crate) fn read_to_end(&self, bytes: &mut Vec<u8>) -> io::Result<usize>` [contract]
- `pub(crate) fn write(&self, bytes: &[u8]) -> io::Result<usize>` [contract]
- `pub(crate) fn write_vectored(&self, buffers: &[IoSlice<'_>]) -> io::Result<usize>`
- `pub(crate) fn receive_data(&self, buffer: &mut [u8], peeks: bool) -> io::Result<usize>`
- `pub(crate) fn receive(&self, buffer: &mut [u8], peeks: bool) -> io::Result<(usize, RawAddress)>`
- `pub(crate) fn send_to(&self, bytes: &[u8], address: &[u8]) -> io::Result<usize>`
- `impl Write for &Socket`

### std/src/net/socket_addr.rt
- `pub enum SocketAddr`
- `impl Model for SocketAddr`
- `impl SocketAddr`
- `pub const fn new(ip: IpAddr, port: u16) -> SocketAddr` [contract]
- `pub const fn ip(&self) -> IpAddr` [contract]
- `pub const fn set_ip(&mut self, ip: IpAddr)` [contract]
- `pub const fn port(&self) -> u16` [contract]
- `pub const fn set_port(&mut self, port: u16)` [contract]
- `pub const fn is_ipv4(&self) -> bool` [contract]
- `pub const fn is_ipv6(&self) -> bool` [contract]
- `impl From<SocketAddrV4> for SocketAddr`
- `impl From<SocketAddrV6> for SocketAddr`
- `impl<I: Into<IpAddr>> From<(I, u16)> for SocketAddr`
- `impl Display for SocketAddr`
- `impl Debug for SocketAddr`
- `impl FromStr for SocketAddr`
- `pub struct SocketAddrV4`
- `impl Model for SocketAddrV4`
- `impl SocketAddrV4`
- `pub const fn new(ip: Ipv4Addr, port: u16) -> SocketAddrV4` [contract]
- `pub const fn ip(&self) -> &Ipv4Addr` [contract]
- `pub const fn set_ip(&mut self, ip: Ipv4Addr)` [contract]
- `pub const fn port(&self) -> u16` [contract]
- `pub const fn set_port(&mut self, port: u16)` [contract]
- `impl Display for SocketAddrV4`
- `impl Debug for SocketAddrV4`
- `impl FromStr for SocketAddrV4`
- `pub struct SocketAddrV6`
- `impl Model for SocketAddrV6`
- `impl SocketAddrV6`
- `pub const fn new(ip: Ipv6Addr, port: u16, flowinfo: u32, scope_id: u32) -> SocketAddrV6` [contract]
- `pub const fn ip(&self) -> &Ipv6Addr` [contract]
- `pub const fn set_ip(&mut self, ip: Ipv6Addr)` [contract]
- `pub const fn port(&self) -> u16` [contract]
- `pub const fn set_port(&mut self, port: u16)` [contract]
- `pub const fn flowinfo(&self) -> u32` [contract]
- `pub const fn set_flowinfo(&mut self, flowinfo: u32)` [contract]
- `pub const fn scope_id(&self) -> u32` [contract]
- `pub const fn set_scope_id(&mut self, scope_id: u32)` [contract]
- `impl Display for SocketAddrV6`
- `impl Debug for SocketAddrV6`
- `impl FromStr for SocketAddrV6`

### std/src/net/tcp.rt
- `pub struct TcpStream(Socket)`
- `impl TcpStream`
- `pub fn connect<A: ToSocketAddrs>(addresses: A) -> io::Result<TcpStream>`
- `pub fn connect_timeout(address: &SocketAddr, timeout: Duration) -> io::Result<TcpStream>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn peer_addr(&self) -> io::Result<SocketAddr>`
- `pub fn peek(&self, buffer: &mut [u8]) -> io::Result<usize>`
- `pub fn shutdown(&self, how: Shutdown) -> io::Result<()>`
- `pub fn try_clone(&self) -> io::Result<TcpStream>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `pub fn read_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_read_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn write_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_write_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn nodelay(&self) -> io::Result<bool>`
- `pub fn set_nodelay(&self, is_on: bool) -> io::Result<()>`
- `pub fn ttl(&self) -> io::Result<u32>`
- `pub fn set_ttl(&self, ttl: u32) -> io::Result<()>`
- `impl Drop for TcpStream`
- `impl Read for TcpStream`
- `impl Write for TcpStream`
- `impl Read for &TcpStream`
- `impl Write for &TcpStream`
- `impl Debug for TcpStream`
- `pub struct TcpListener(Socket)`
- `impl TcpListener`
- `pub fn bind<A: ToSocketAddrs>(addresses: A) -> io::Result<TcpListener>`
- `pub fn accept(&self) -> io::Result<(TcpStream, SocketAddr)>`
- `pub fn incoming(&self) -> Incoming<'_>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn try_clone(&self) -> io::Result<TcpListener>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `pub fn ttl(&self) -> io::Result<u32>`
- `pub fn set_ttl(&self, ttl: u32) -> io::Result<()>`
- `impl Drop for TcpListener`
- `impl Debug for TcpListener`
- `pub struct Incoming<'a>`
- `impl Iterator for Incoming<'_>`

### std/src/net/udp.rt
- `pub struct UdpSocket(Socket)`
- `impl UdpSocket`
- `pub fn bind<A: ToSocketAddrs>(addresses: A) -> io::Result<UdpSocket>`
- `pub fn connect<A: ToSocketAddrs>(&self, addresses: A) -> io::Result<()>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn peer_addr(&self) -> io::Result<SocketAddr>`
- `pub fn send(&self, bytes: &[u8]) -> io::Result<usize>`
- `pub fn send_to<A: ToSocketAddrs>(&self, bytes: &[u8], addresses: A) -> io::Result<usize>`
- `pub fn recv(&self, buffer: &mut [u8]) -> io::Result<usize>`
- `pub fn recv_from(&self, buffer: &mut [u8]) -> io::Result<(usize, SocketAddr)>`
- `pub fn peek(&self, buffer: &mut [u8]) -> io::Result<usize>`
- `pub fn peek_from(&self, buffer: &mut [u8]) -> io::Result<(usize, SocketAddr)>`
- `pub fn try_clone(&self) -> io::Result<UdpSocket>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `pub fn read_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_read_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn write_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_write_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn broadcast(&self) -> io::Result<bool>`
- `pub fn set_broadcast(&self, is_on: bool) -> io::Result<()>`
- `pub fn ttl(&self) -> io::Result<u32>`
- `pub fn set_ttl(&self, ttl: u32) -> io::Result<()>`
- `pub fn multicast_ttl_v4(&self) -> io::Result<u32>`
- `pub fn set_multicast_ttl_v4(&self, ttl: u32) -> io::Result<()>`
- `pub fn multicast_loop_v4(&self) -> io::Result<bool>`
- `pub fn set_multicast_loop_v4(&self, is_on: bool) -> io::Result<()>`
- `pub fn multicast_loop_v6(&self) -> io::Result<bool>`
- `pub fn set_multicast_loop_v6(&self, is_on: bool) -> io::Result<()>`
- `pub fn join_multicast_v4(&self, group: &Ipv4Addr, interface: &Ipv4Addr) -> io::Result<()>`
- `pub fn leave_multicast_v4(&self, group: &Ipv4Addr, interface: &Ipv4Addr) -> io::Result<()>`
- `pub fn join_multicast_v6(&self, group: &Ipv6Addr, interface: u32) -> io::Result<()>`
- `pub fn leave_multicast_v6(&self, group: &Ipv6Addr, interface: u32) -> io::Result<()>`
- `impl Drop for UdpSocket`
- `impl Debug for UdpSocket`

### std/src/net/unaligned.rt
- `pub(super) struct Bits32`
- `impl Model for Bits32`
- `impl Bits32`
- `pub(super) const fn new(bits: u32) -> Bits32` [contract]
- `pub(super) const fn get(&self) -> u32` [contract]
- `pub(super) struct Bits128`
- `impl Model for Bits128`
- `impl Bits128`
- `pub(super) const fn new(high: u64, low: u64) -> Bits128` [contract]
- `pub(super) const fn halves(&self) -> (u64, u64)` [contract]
- `pub(super) const fn get(&self) -> u128` [contract]
- macro `as_numbers!`
- `impl PartialEq for $T`
- `impl Eq for $T`
- `impl PartialOrd for $T`
- `impl Ord for $T`
- `impl Hash for $T`

### std/src/net.rt
- `pub mod dns`
- `pub(crate) mod socket`
- `pub use ip::IpAddr`
- `pub use ipv4::Ipv4Addr`
- `pub use ipv6::Ipv6Addr`
- `pub use lookup::ToSocketAddrs`
- `pub use parse::AddrParseError`
- `pub use socket_addr::`
- `pub use tcp::`
- `pub use udp::UdpSocket`
- `pub enum Shutdown`

### std/src/object/cells.rt
- macro `show_guards!`
- `impl<D: DynDebug> Debug for $guard<'_, D>`
- `impl<D: DynDisplay> Display for $guard<'_, D>`
- macro `show_pointers!`
- `impl<D: DynDebug, O> Debug for crate::sync::ArcTail<D, $cell<D>, O>`
- `impl<D: DynDebug, O> Debug for crate::rc::RcTail<D, $cell<D>, O>`
- `pub(crate) use`
- `impl<D: DynDebug> Debug for RefRefCell<'_, D>`
- `impl<D> Debug for RefMutex<'_, D>`
- `impl<D: DynDebug> Debug for RefRwLock<'_, D>`

### std/src/object/streams.rt
- `impl<D: DynRead> Read for MutDyn<'_, D>`
- `impl<D: DynRead> Read for BoxDyn<D>`
- `impl<D: DynRead + DynBufRead> BufRead for MutDyn<'_, D>`
- `impl<D: DynRead + DynBufRead> BufRead for BoxDyn<D>`
- `impl<D: DynSeek> Seek for MutDyn<'_, D>`
- `impl<D: DynSeek> Seek for BoxDyn<D>`
- `impl<D: DynWrite> Write for MutDyn<'_, D>`
- `impl<D: DynWrite> Write for BoxDyn<D>`

### std/src/object/text.rt
- macro `show_through!`
- `impl<D: $twin> $name for RefDyn<'_, D>`
- `impl<D: $twin> $name for MutDyn<'_, D>`
- `impl<D: $twin> $name for ArcDyn<D>`
- `impl<D: $twin> $name for RcDyn<D>`
- `impl<D: $twin> $name for BoxDyn<D>`
- macro `any_is_opaque!`
- `impl Debug for $pointer`
- macro `pointers_to_any!`
- `impl<D: DynWrite> Write for MutDyn<'_, D>`

### std/src/object/unproved.rt
- macro `as_a_box!`
- `pub mod $module`
- `pub unsafe fn into_box<D>(pointer: $plain<D>) -> BoxDyn<D>`
- `pub unsafe fn from_box<D>(words: BoxDyn<D>) -> $plain<D>`
- `pub unsafe fn from_opened<T>(opened: Box<T>) -> $sized<T>`

### std/src/object.rt
- `pub(crate) mod cells`
- `pub mod unproved`
- `pub use ::alloc::object::*`

### std/src/os/fd/files.rt
- `impl File`
- `pub fn try_clone(&self) -> io::Result<File>`
- `impl From<OwnedFd> for File`
- `impl From<File> for OwnedFd`
- `impl FromRawFd for File`
- `impl IntoRawFd for File`

### std/src/os/fd/owned.rt
- `pub(crate) fn checked(answer: isize) -> io::Result<usize>` [contract]
- `pub struct OwnedFd`
- `impl OwnedFd`
- `pub(crate) fn from_answer(answer: isize) -> io::Result<OwnedFd>`
- `pub(super) fn copy_of(descriptor: u32) -> io::Result<OwnedFd>`
- `pub fn try_clone(&self) -> io::Result<OwnedFd>`
- `impl Drop for OwnedFd`
- `impl AsFd for OwnedFd`
- `impl AsRawFd for OwnedFd`
- `impl IntoRawFd for OwnedFd`
- `impl FromRawFd for OwnedFd`
- `impl Debug for OwnedFd`

### std/src/os/fd.rt
- `pub use owned::OwnedFd`
- `pub(crate) use owned::checked`
- `pub type RawFd = i32`
- `pub trait AsRawFd`
- `pub trait IntoRawFd`
- `pub trait FromRawFd`
- `pub trait AsFd`
- `pub struct BorrowedFd<'a>`
- `impl<'a> BorrowedFd<'a>`
- `pub(crate) const fn new(descriptor: RawFd) -> BorrowedFd<'a>`
- `pub const unsafe fn borrow_raw(descriptor: RawFd) -> BorrowedFd<'a>`
- `pub fn try_clone_to_owned(&self) -> io::Result<OwnedFd>`
- `impl<T: AsFd> AsFd for &T`
- `impl AsFd for BorrowedFd<'_>`
- `impl AsRawFd for BorrowedFd<'_>`
- `impl Debug for BorrowedFd<'_>`
- `impl AsRawFd for RawFd`
- `impl AsRawFd for File`
- `impl AsFd for File`
- macro `descriptor_impls!`
- `impl AsFd for $T`
- `impl AsRawFd for $T`
- `impl IntoRawFd for $T`
- `impl FromRawFd for $T`
- `impl From<OwnedFd> for $T`
- `impl From<$T> for OwnedFd`
- `pub(crate) use descriptor_impls`
- macro `standard_streams!`
- `impl AsRawFd for $Stream`
- `impl AsFd for $Stream`

### std/src/os/linux/fs.rt
- `pub trait MetadataExt`
- `impl MetadataExt for Metadata`

### std/src/os/linux/net.rt
- `pub use crate::os::unix::net::address::SocketAddrExt`

### std/src/os/linux.rt
- `pub mod fs`
- `pub mod net`
- `pub fn exit_group(status: u8) -> ! panics_only_if`
- `pub fn getxattrat(directory: u32, path: &[u8], options: u32, name: &[u8], value: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn setxattrat(directory: u32, path: &[u8], options: u32, name: &[u8], value: &[u8], flags: u32) -> isize panics_only_if` [contract]
- `pub fn read(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn write(number_1: u32, bytes_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn open(string_1: &[u8], number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn openat(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn openat2(number_1: u32, string_2: &[u8], bytes_3: &[u8], number_4: usize) -> isize panics_only_if` [contract]
- `pub fn lseek(number_1: u32, number_2: usize, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn pread64(number_1: u32, buffer_2: &mut [u8], number_3: usize) -> isize panics_only_if` [contract]
- `pub fn pwrite64(number_1: u32, bytes_2: &[u8], number_3: usize) -> isize panics_only_if` [contract]
- `pub fn sendfile(number_1: u32, number_2: u32, buffer_3: Option<&mut [u8]>, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn copy_file_range(number_1: u32, buffer_2: Option<&mut [u8]>, number_3: u32, buffer_4: Option<&mut [u8]>, number_5: usize, number_6: u32) -> isize panics_only_if` [contract]
- `pub fn splice(number_1: u32, buffer_2: Option<&mut [u8]>, number_3: u32, buffer_4: Option<&mut [u8]>, number_5: usize, number_6: u32) -> isize panics_only_if` [contract]
- `pub fn tee(number_1: u32, number_2: u32, number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub unsafe fn close(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn dup(number_1: u32) -> isize panics_only_if` [contract]
- `pub unsafe fn dup2(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub unsafe fn dup3(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn close_range_cloexec(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn stat(string_1: &[u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn lstat(string_1: &[u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn fstat(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn newfstatat(number_1: u32, string_2: &[u8], buffer_3: &mut [u8], number_4: u32) -> isize panics_only_if` [contract]
- `pub fn statx(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32, buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn statfs(string_1: &[u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn fstatfs(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn access(string_1: &[u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn faccessat(number_1: u32, string_2: &[u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn faccessat2(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn readlink(string_1: &[u8], buffer_2: &mut [u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn readlinkat(number_1: u32, string_2: &[u8], buffer_3: &mut [u8], number_4: u32) -> isize panics_only_if` [contract]
- `pub fn cachestat(number_1: u32, bytes_2: Option<&[u8]>, buffer_3: &mut [u8], number_4: u32) -> isize panics_only_if` [contract]
- `pub fn name_to_handle_at(number_1: u32, string_2: &[u8], buffer_3: &mut [u8], buffer_4: &mut [u8], number_5: u32, number_6: usize) -> isize panics_only_if` [contract]
- `pub fn file_getattr(number_1: u32, string_2: &[u8], buffer_3: Option<&mut [u8]>, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn getxattr(string_1: &[u8], string_2: &[u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn lgetxattr(string_1: &[u8], string_2: &[u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn fgetxattr(number_1: u32, string_2: &[u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn listxattr(string_1: &[u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn llistxattr(string_1: &[u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn flistxattr(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn listxattrat(number_1: u32, string_2: &[u8], number_3: u32, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getcwd(buffer_1: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getdents(number_1: u32, buffer_2: &mut [u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn getdents64(number_1: u32, buffer_2: &mut [u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn rename(string_1: &[u8], string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn renameat(number_1: u32, string_2: &[u8], number_3: u32, string_4: &[u8]) -> isize panics_only_if` [contract]
- `pub fn renameat2(number_1: u32, string_2: &[u8], number_3: u32, string_4: &[u8], number_5: u32) -> isize panics_only_if` [contract]
- `pub fn unlink(string_1: &[u8]) -> isize panics_only_if` [contract]
- `pub fn unlinkat(number_1: u32, string_2: &[u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn mkdir(string_1: &[u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn mkdirat(number_1: u32, string_2: &[u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn rmdir(string_1: &[u8]) -> isize panics_only_if` [contract]
- `pub fn link(string_1: &[u8], string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn linkat(number_1: u32, string_2: &[u8], number_3: u32, string_4: &[u8], number_5: u32) -> isize panics_only_if` [contract]
- `pub fn symlink(string_1: &[u8], string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn symlinkat(string_1: &[u8], number_2: u32, string_3: &[u8]) -> isize panics_only_if` [contract]
- `pub fn mknod(string_1: &[u8], number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn mknodat(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn truncate(string_1: &[u8], number_2: usize) -> isize panics_only_if` [contract]
- `pub fn ftruncate(number_1: u32, number_2: usize) -> isize panics_only_if` [contract]
- `pub fn fallocate(number_1: u32, number_2: u32, number_3: usize, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn chmod(string_1: &[u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fchmod(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fchmodat(number_1: u32, string_2: &[u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fchmodat2(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn chown(string_1: &[u8], number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fchown(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn lchown(string_1: &[u8], number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fchownat(number_1: u32, string_2: &[u8], number_3: u32, number_4: u32, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn removexattr(string_1: &[u8], string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn lremovexattr(string_1: &[u8], string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn fremovexattr(number_1: u32, string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn removexattrat(number_1: u32, string_2: &[u8], number_3: u32, string_4: &[u8]) -> isize panics_only_if` [contract]
- `pub fn utime(string_1: &[u8], bytes_2: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn utimes(string_1: &[u8], bytes_2: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn futimesat(number_1: u32, string_2: &[u8], bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn setxattr(string_1: &[u8], string_2: &[u8], bytes_3: Option<&[u8]>, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn lsetxattr(string_1: &[u8], string_2: &[u8], bytes_3: Option<&[u8]>, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn fsetxattr(number_1: u32, string_2: &[u8], bytes_3: Option<&[u8]>, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn file_setattr(number_1: u32, string_2: &[u8], bytes_3: Option<&[u8]>, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn utimensat(number_1: u32, string_2: &[u8], bytes_3: Option<&[u8]>, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn fsync(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn fdatasync(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn sync() -> isize panics_only_if` [contract]
- `pub fn syncfs(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn sync_file_range(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn fadvise64(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn readahead(number_1: u32, number_2: usize, number_3: usize) -> isize panics_only_if` [contract]
- `pub fn chdir(string_1: &[u8]) -> isize panics_only_if` [contract]
- `pub fn fchdir(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn chroot(string_1: &[u8]) -> isize panics_only_if` [contract]
- `pub fn umask(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn pipe(buffer_1: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn pipe2(buffer_1: &mut [u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn eventfd(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn eventfd2(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn landlock_create_ruleset(bytes_1: Option<&[u8]>, number_2: usize, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn memfd_create(string_1: &[u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn pidfd_open(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn epoll_create(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn epoll_create1(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn inotify_init() -> isize panics_only_if` [contract]
- `pub fn inotify_init1(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn inotify_add_watch(number_1: u32, string_2: &[u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn inotify_rm_watch(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn timerfd_create(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn timerfd_gettime(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn epoll_wait(number_1: u32, buffer_2: &mut [u8], number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn timerfd_settime(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn epoll_ctl_add(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn epoll_ctl_del(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn epoll_ctl_mod(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub(crate) fn rt_sigprocmask_block(number_1: u32, bytes_2: &[u8], number_3: usize, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn signalfd4(number_1: u32, bytes_2: &[u8], number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn listen(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn shutdown(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn bind(number_1: u32, bytes_2: Option<&[u8]>, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn connect(number_1: u32, bytes_2: Option<&[u8]>, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn socket(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn socketpair(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn accept(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn accept4_no_address(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn accept4(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8], number_4: u32) -> isize panics_only_if` [contract]
- `pub fn recvfrom_no_address(number_1: u32, buffer_2: &mut [u8], number_3: u32, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn recvfrom(number_1: u32, buffer_2: &mut [u8], number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn sendto(number_1: u32, bytes_2: &[u8], number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn getsockname(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getpeername(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn time(buffer_1: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getrandom(buffer_1: &mut [u8], number_2: u32) -> isize panics_only_if` [contract]
- `pub fn uname(buffer_1: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn clock_gettime(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn clock_getres(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn gettimeofday(buffer_1: &mut [u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getcpu(buffer_1: &mut [u8], buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getrusage(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn times(buffer_1: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getuid() -> isize panics_only_if` [contract]
- `pub fn geteuid() -> isize panics_only_if` [contract]
- `pub fn getgid() -> isize panics_only_if` [contract]
- `pub fn getegid() -> isize panics_only_if` [contract]
- `pub fn getresuid(buffer_1: &mut [u8], buffer_2: &mut [u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getresgid(buffer_1: &mut [u8], buffer_2: &mut [u8], buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn capget(buffer_1: Option<&mut [u8]>, buffer_2: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn lsm_list_modules(buffer_1: &mut [u8], buffer_2: &mut [u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn lsm_get_self_attr(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8], number_4: u32, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn statmount(bytes_1: &[u8], buffer_2: &mut [u8], number_3: usize, number_4: u32, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn listmount(bytes_1: &[u8], buffer_2: &mut [u8], number_3: usize, number_4: u32, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn getgroups(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getpid() -> isize panics_only_if` [contract]
- `pub fn gettid() -> isize panics_only_if` [contract]
- `pub fn getppid() -> isize panics_only_if` [contract]
- `pub fn getpgrp() -> isize panics_only_if` [contract]
- `pub fn getpgid(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn getsid(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn getpriority(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn ioprio_get(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn sched_getparam(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn sched_getscheduler(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn sched_getattr(number_1: u32, buffer_2: Option<&mut [u8]>, number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn sched_getaffinity(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn sched_rr_get_interval(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn sched_get_priority_max(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn sched_get_priority_min(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn kcmp_file(number_1: u32, number_2: u32, number_3: u32, number_4: u32, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn syslog_read_all(number_1: u32, buffer_2: &mut [u8], number_3: u32) -> isize panics_only_if` [contract]
- `pub fn syslog_size_buffer(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn quotactl_get_user(number_1: u32, string_2: &[u8], number_3: u32, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn quotactl_fd_get_user(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn landlock_restrict_self(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn capset(bytes_1: &[u8], bytes_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn landlock_add_rule_path_beneath(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn landlock_add_rule_net_port(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn setsid() -> isize panics_only_if` [contract]
- `pub fn setpriority(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn clock_settime(number_1: u32, bytes_2: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn settimeofday(bytes_1: Option<&[u8]>, bytes_2: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn adjtimex(buffer_1: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn clock_adjtime(number_1: u32, buffer_2: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn sethostname(bytes_1: Option<&[u8]>, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn setdomainname(bytes_1: Option<&[u8]>, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn semop(number_1: u32, bytes_2: Option<&[u8]>, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn semtimedop(number_1: u32, bytes_2: Option<&[u8]>, number_3: u32, bytes_4: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn msgget(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn msgsnd(number_1: u32, message_2: &[u8], number_3: usize, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn msgrcv(number_1: u32, buffer_2: &mut [u8], number_3: usize, number_4: usize, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn mq_unlink(string_1: &[u8]) -> isize panics_only_if` [contract]
- `pub fn mq_timedsend(number_1: u32, bytes_2: Option<&[u8]>, number_3: usize, number_4: u32, bytes_5: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn mq_timedreceive(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8], bytes_4: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn mq_getsetattr(number_1: u32, bytes_2: Option<&[u8]>, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn semctl_rmid(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn semctl_stat(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn semctl_getval(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn semctl_setval(number_1: u32, number_2: u32, number_3: u32, number_4: u32) -> isize panics_only_if` [contract]
- `pub fn msgctl_rmid(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn msgctl_stat(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn mq_open(string_1: &[u8], number_2: u32, number_3: u32, bytes_4: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn keyctl_get_keyring_id(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn keyctl_read(number_1: u32, number_2: u32, buffer_3: Option<&mut [u8]>, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn flock(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_dupfd(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_getfd(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_setfd(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_getfl(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_getlk(number_1: u32, number_2: u32, buffer_3: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_setlk(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_setlkw(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_ofd_getlk(number_1: u32, number_2: u32, buffer_3: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_ofd_setlk(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_ofd_setlkw(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn fcntl_dupfd_cloexec(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_setpipe_sz(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_getpipe_sz(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_add_seals(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn fcntl_get_seals(number_1: u32, number_2: u32) -> isize panics_only_if` [contract]
- `pub fn ioctl_tcgets(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn ioctl_tiocgwinsz(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn ioctl_fionread(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn ioctl_tiocoutq(number_1: u32, number_2: u32, buffer_3: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn ioctl_fionbio(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>) -> isize panics_only_if` [contract]
- `pub fn ioctl_ficlone(number_1: u32, number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_reuseaddr(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_broadcast(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_keepalive(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_rcvtimeo(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_sndtimeo(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_nodelay(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_sndbuf(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_rcvbuf(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_reuseport(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_keepidle(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_keepintvl(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_keepcnt(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_quickack(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_user_timeout(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_rto_max_ms(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_rto_min_us(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ip_ttl(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ip_multicast_ttl(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ip_multicast_loop(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ip_add_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ip_drop_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_unicast_hops(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_multicast_hops(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_multicast_loop(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_add_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_drop_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_ipv6_v6only(number_1: u32, number_2: u32, number_3: u32, bytes_4: Option<&[u8]>, number_5: u32) -> isize panics_only_if` [contract]
- `pub fn setsockopt_linger(number_1: u32, number_2: u32, number_3: u32, bytes_4: &[u8], number_5: u32) -> isize panics_only_if` [contract]
- `pub fn getsockopt_reuseaddr(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_type(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_error(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_broadcast(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_keepalive(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_peercred(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_rcvtimeo(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_sndtimeo(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_nodelay(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_sndbuf(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_rcvbuf(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_linger(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_reuseport(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_keepidle(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_keepintvl(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_keepcnt(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_tcp_info(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_quickack(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_user_timeout(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_rto_max_ms(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_rto_min_us(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ip_ttl(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ip_multicast_ttl(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ip_multicast_loop(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ipv6_unicast_hops(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ipv6_multicast_hops(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ipv6_multicast_loop(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn getsockopt_ipv6_v6only(number_1: u32, number_2: u32, number_3: u32, buffer_4: &mut [u8], buffer_5: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn nanosleep(bytes_1: Option<&[u8]>, buffer_2: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn clock_nanosleep(number_1: u32, number_2: u32, bytes_3: Option<&[u8]>, buffer_4: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn poll(buffer_1: &mut [u8], number_2: u32, number_3: u32) -> isize panics_only_if` [contract]
- `pub fn ppoll(buffer_1: &mut [u8], number_2: u32, buffer_3: Option<&mut [u8]>, number_4: usize) -> isize panics_only_if` [contract]
- `pub fn select(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8], buffer_4: &mut [u8], buffer_5: Option<&mut [u8]>) -> isize panics_only_if` [contract]
- `pub fn pselect6(number_1: u32, buffer_2: &mut [u8], buffer_3: &mut [u8], buffer_4: &mut [u8], buffer_5: Option<&mut [u8]>, number_6: usize) -> isize panics_only_if` [contract]
- `pub fn epoll_pwait(number_1: u32, buffer_2: &mut [u8], number_3: u32, number_4: u32, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn epoll_pwait2(number_1: u32, buffer_2: &mut [u8], number_3: u32, bytes_4: Option<&[u8]>, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn prlimit64(number_1: u32, number_2: u32, number_3: usize, buffer_4: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn prctl_get_dumpable(number_1: u32) -> isize panics_only_if` [contract]
- `pub fn prctl_set_dumpable(number_1: u32, number_2: usize) -> isize panics_only_if` [contract]
- `pub fn prctl_get_name(number_1: u32, buffer_2: &mut [u8]) -> isize panics_only_if` [contract]
- `pub fn prctl_set_name(number_1: u32, string_2: &[u8]) -> isize panics_only_if` [contract]
- `pub fn prctl_set_no_new_privs(number_1: u32, number_2: usize, number_3: usize, number_4: usize, number_5: usize) -> isize panics_only_if` [contract]
- `pub fn prctl_get_no_new_privs(number_1: u32, number_2: usize, number_3: usize, number_4: usize, number_5: usize) -> isize panics_only_if` [contract]
- `pub unsafe fn read(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize) -> isize`
- `pub unsafe fn write(number_1: u32, bytes_2: *const u8, bytes_2_size: usize) -> isize`
- `pub unsafe fn open(string_1: *const u8, number_2: u32, number_3: u32, string_1_size: usize) -> isize`
- `pub unsafe fn openat(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn openat2(number_1: u32, string_2: *const u8, bytes_3: *const u8, number_4: usize, string_2_size: usize) -> isize`
- `pub unsafe fn lseek(number_1: u32, number_2: usize, number_3: u32) -> isize`
- `pub unsafe fn pread64(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize, number_3: usize) -> isize`
- `pub unsafe fn pwrite64(number_1: u32, bytes_2: *const u8, bytes_2_size: usize, number_3: usize) -> isize`
- `pub unsafe fn sendfile(number_1: u32, number_2: u32, buffer_3: *mut u8, number_4: usize) -> isize`
- `pub unsafe fn copy_file_range(number_1: u32, buffer_2: *mut u8, number_3: u32, buffer_4: *mut u8, number_5: usize, number_6: u32) -> isize`
- `pub unsafe fn splice(number_1: u32, buffer_2: *mut u8, number_3: u32, buffer_4: *mut u8, number_5: usize, number_6: u32) -> isize`
- `pub unsafe fn tee(number_1: u32, number_2: u32, number_3: usize, number_4: u32) -> isize`
- `pub unsafe fn close(number_1: u32) -> isize`
- `pub unsafe fn dup(number_1: u32) -> isize`
- `pub unsafe fn dup2(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn dup3(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn close_range_cloexec(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn stat(string_1: *const u8, buffer_2: *mut u8, string_1_size: usize) -> isize`
- `pub unsafe fn lstat(string_1: *const u8, buffer_2: *mut u8, string_1_size: usize) -> isize`
- `pub unsafe fn fstat(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn newfstatat(number_1: u32, string_2: *const u8, buffer_3: *mut u8, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn statx(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, buffer_5: *mut u8, string_2_size: usize) -> isize`
- `pub unsafe fn statfs(string_1: *const u8, buffer_2: *mut u8, string_1_size: usize) -> isize`
- `pub unsafe fn fstatfs(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn access(string_1: *const u8, number_2: u32, string_1_size: usize) -> isize`
- `pub unsafe fn faccessat(number_1: u32, string_2: *const u8, number_3: u32, string_2_size: usize) -> isize`
- `pub unsafe fn faccessat2(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn readlink(string_1: *const u8, buffer_2: *mut u8, number_3: u32, string_1_size: usize) -> isize`
- `pub unsafe fn readlinkat(number_1: u32, string_2: *const u8, buffer_3: *mut u8, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn cachestat(number_1: u32, bytes_2: *const u8, buffer_3: *mut u8, number_4: u32) -> isize`
- `pub unsafe fn name_to_handle_at(number_1: u32, string_2: *const u8, buffer_3: *mut u8, buffer_4: *mut u8, number_5: u32, number_6: usize, string_2_size: usize) -> isize`
- `pub unsafe fn file_getattr(number_1: u32, string_2: *const u8, buffer_3: *mut u8, number_4: usize, number_5: u32, string_2_size: usize) -> isize`
- `pub unsafe fn getxattr(string_1: *const u8, string_2: *const u8, buffer_3: *mut u8, buffer_3_size: usize, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn lgetxattr(string_1: *const u8, string_2: *const u8, buffer_3: *mut u8, buffer_3_size: usize, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn fgetxattr(number_1: u32, string_2: *const u8, buffer_3: *mut u8, buffer_3_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn listxattr(string_1: *const u8, buffer_2: *mut u8, buffer_2_size: usize, string_1_size: usize) -> isize`
- `pub unsafe fn llistxattr(string_1: *const u8, buffer_2: *mut u8, buffer_2_size: usize, string_1_size: usize) -> isize`
- `pub unsafe fn flistxattr(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize) -> isize`
- `pub unsafe fn listxattrat(number_1: u32, string_2: *const u8, number_3: u32, buffer_4: *mut u8, buffer_4_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn getcwd(buffer_1: *mut u8, buffer_1_size: usize) -> isize`
- `pub unsafe fn getdents(number_1: u32, buffer_2: *mut u8, number_3: u32) -> isize`
- `pub unsafe fn getdents64(number_1: u32, buffer_2: *mut u8, number_3: u32) -> isize`
- `pub unsafe fn rename(string_1: *const u8, string_2: *const u8, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn renameat(number_1: u32, string_2: *const u8, number_3: u32, string_4: *const u8, string_2_size: usize, string_4_size: usize) -> isize`
- `pub unsafe fn renameat2(number_1: u32, string_2: *const u8, number_3: u32, string_4: *const u8, number_5: u32, string_2_size: usize, string_4_size: usize) -> isize`
- `pub unsafe fn unlink(string_1: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn unlinkat(number_1: u32, string_2: *const u8, number_3: u32, string_2_size: usize) -> isize`
- `pub unsafe fn mkdir(string_1: *const u8, number_2: u32, string_1_size: usize) -> isize`
- `pub unsafe fn mkdirat(number_1: u32, string_2: *const u8, number_3: u32, string_2_size: usize) -> isize`
- `pub unsafe fn rmdir(string_1: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn link(string_1: *const u8, string_2: *const u8, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn linkat(number_1: u32, string_2: *const u8, number_3: u32, string_4: *const u8, number_5: u32, string_2_size: usize, string_4_size: usize) -> isize`
- `pub unsafe fn symlink(string_1: *const u8, string_2: *const u8, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn symlinkat(string_1: *const u8, number_2: u32, string_3: *const u8, string_1_size: usize, string_3_size: usize) -> isize`
- `pub unsafe fn mknod(string_1: *const u8, number_2: u32, number_3: u32, string_1_size: usize) -> isize`
- `pub unsafe fn mknodat(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn truncate(string_1: *const u8, number_2: usize, string_1_size: usize) -> isize`
- `pub unsafe fn ftruncate(number_1: u32, number_2: usize) -> isize`
- `pub unsafe fn fallocate(number_1: u32, number_2: u32, number_3: usize, number_4: usize) -> isize`
- `pub unsafe fn chmod(string_1: *const u8, number_2: u32, string_1_size: usize) -> isize`
- `pub unsafe fn fchmod(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn fchmodat(number_1: u32, string_2: *const u8, number_3: u32, string_2_size: usize) -> isize`
- `pub unsafe fn fchmodat2(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn chown(string_1: *const u8, number_2: u32, number_3: u32, string_1_size: usize) -> isize`
- `pub unsafe fn fchown(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn lchown(string_1: *const u8, number_2: u32, number_3: u32, string_1_size: usize) -> isize`
- `pub unsafe fn fchownat(number_1: u32, string_2: *const u8, number_3: u32, number_4: u32, number_5: u32, string_2_size: usize) -> isize`
- `pub unsafe fn removexattr(string_1: *const u8, string_2: *const u8, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn lremovexattr(string_1: *const u8, string_2: *const u8, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn fremovexattr(number_1: u32, string_2: *const u8, string_2_size: usize) -> isize`
- `pub unsafe fn removexattrat(number_1: u32, string_2: *const u8, number_3: u32, string_4: *const u8, string_2_size: usize, string_4_size: usize) -> isize`
- `pub unsafe fn utime(string_1: *const u8, bytes_2: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn utimes(string_1: *const u8, bytes_2: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn futimesat(number_1: u32, string_2: *const u8, bytes_3: *const u8, string_2_size: usize) -> isize`
- `pub unsafe fn setxattr(string_1: *const u8, string_2: *const u8, bytes_3: *const u8, number_4: usize, number_5: u32, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn lsetxattr(string_1: *const u8, string_2: *const u8, bytes_3: *const u8, number_4: usize, number_5: u32, string_1_size: usize, string_2_size: usize) -> isize`
- `pub unsafe fn fsetxattr(number_1: u32, string_2: *const u8, bytes_3: *const u8, number_4: usize, number_5: u32, string_2_size: usize) -> isize`
- `pub unsafe fn file_setattr(number_1: u32, string_2: *const u8, bytes_3: *const u8, number_4: usize, number_5: u32, string_2_size: usize) -> isize`
- `pub unsafe fn utimensat(number_1: u32, string_2: *const u8, bytes_3: *const u8, number_4: u32, string_2_size: usize) -> isize`
- `pub unsafe fn fsync(number_1: u32) -> isize`
- `pub unsafe fn fdatasync(number_1: u32) -> isize`
- `pub unsafe fn sync() -> isize`
- `pub unsafe fn syncfs(number_1: u32) -> isize`
- `pub unsafe fn sync_file_range(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize`
- `pub unsafe fn fadvise64(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize`
- `pub unsafe fn readahead(number_1: u32, number_2: usize, number_3: usize) -> isize`
- `pub unsafe fn chdir(string_1: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn fchdir(number_1: u32) -> isize`
- `pub unsafe fn chroot(string_1: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn umask(number_1: u32) -> isize`
- `pub unsafe fn pipe(buffer_1: *mut u8) -> isize`
- `pub unsafe fn pipe2(buffer_1: *mut u8, number_2: u32) -> isize`
- `pub unsafe fn eventfd(number_1: u32) -> isize`
- `pub unsafe fn eventfd2(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn landlock_create_ruleset(bytes_1: *const u8, number_2: usize, number_3: u32) -> isize`
- `pub unsafe fn memfd_create(string_1: *const u8, number_2: u32, string_1_size: usize) -> isize`
- `pub unsafe fn pidfd_open(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn epoll_create(number_1: u32) -> isize`
- `pub unsafe fn epoll_create1(number_1: u32) -> isize`
- `pub unsafe fn inotify_init() -> isize`
- `pub unsafe fn inotify_init1(number_1: u32) -> isize`
- `pub unsafe fn inotify_add_watch(number_1: u32, string_2: *const u8, number_3: u32, string_2_size: usize) -> isize`
- `pub unsafe fn inotify_rm_watch(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn timerfd_create(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn timerfd_gettime(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn epoll_wait(number_1: u32, buffer_2: *mut u8, number_3: u32, number_4: u32) -> isize`
- `pub unsafe fn timerfd_settime(number_1: u32, number_2: u32, bytes_3: *const u8, buffer_4: *mut u8) -> isize`
- `pub unsafe fn epoll_ctl_add(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8) -> isize`
- `pub unsafe fn epoll_ctl_del(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn epoll_ctl_mod(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8) -> isize`
- `pub unsafe fn rt_sigprocmask_block(number_1: u32, bytes_2: *const u8, number_3: usize, number_4: usize) -> isize`
- `pub unsafe fn signalfd4(number_1: u32, bytes_2: *const u8, number_3: usize, number_4: u32) -> isize`
- `pub unsafe fn listen(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn shutdown(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn bind(number_1: u32, bytes_2: *const u8, number_3: u32) -> isize`
- `pub unsafe fn connect(number_1: u32, bytes_2: *const u8, number_3: u32) -> isize`
- `pub unsafe fn socket(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn socketpair(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8) -> isize`
- `pub unsafe fn accept(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn accept4_no_address(number_1: u32, number_2: usize, number_3: usize, number_4: u32) -> isize`
- `pub unsafe fn accept4(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8, number_4: u32) -> isize`
- `pub unsafe fn recvfrom_no_address(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize, number_3: u32, number_4: usize) -> isize`
- `pub unsafe fn recvfrom(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn sendto(number_1: u32, bytes_2: *const u8, bytes_2_size: usize, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn getsockname(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn getpeername(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn time(buffer_1: *mut u8) -> isize`
- `pub unsafe fn getrandom(buffer_1: *mut u8, buffer_1_size: usize, number_2: u32) -> isize`
- `pub unsafe fn uname(buffer_1: *mut u8) -> isize`
- `pub unsafe fn clock_gettime(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn clock_getres(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn gettimeofday(buffer_1: *mut u8, buffer_2: *mut u8) -> isize`
- `pub unsafe fn getcpu(buffer_1: *mut u8, buffer_2: *mut u8) -> isize`
- `pub unsafe fn getrusage(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn times(buffer_1: *mut u8) -> isize`
- `pub unsafe fn getuid() -> isize`
- `pub unsafe fn geteuid() -> isize`
- `pub unsafe fn getgid() -> isize`
- `pub unsafe fn getegid() -> isize`
- `pub unsafe fn getresuid(buffer_1: *mut u8, buffer_2: *mut u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn getresgid(buffer_1: *mut u8, buffer_2: *mut u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn capget(buffer_1: *mut u8, buffer_2: *mut u8) -> isize`
- `pub unsafe fn lsm_list_modules(buffer_1: *mut u8, buffer_2: *mut u8, number_3: u32) -> isize`
- `pub unsafe fn lsm_get_self_attr(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8, number_4: u32, number_5: usize) -> isize`
- `pub unsafe fn statmount(bytes_1: *const u8, buffer_2: *mut u8, number_3: usize, number_4: u32, number_5: usize) -> isize`
- `pub unsafe fn listmount(bytes_1: *const u8, buffer_2: *mut u8, number_3: usize, number_4: u32, number_5: usize) -> isize`
- `pub unsafe fn getgroups(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn getpid() -> isize`
- `pub unsafe fn gettid() -> isize`
- `pub unsafe fn getppid() -> isize`
- `pub unsafe fn getpgrp() -> isize`
- `pub unsafe fn getpgid(number_1: u32) -> isize`
- `pub unsafe fn getsid(number_1: u32) -> isize`
- `pub unsafe fn getpriority(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn ioprio_get(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn sched_getparam(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn sched_getscheduler(number_1: u32) -> isize`
- `pub unsafe fn sched_getattr(number_1: u32, buffer_2: *mut u8, number_3: u32, number_4: u32) -> isize`
- `pub unsafe fn sched_getaffinity(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn sched_rr_get_interval(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn sched_get_priority_max(number_1: u32) -> isize`
- `pub unsafe fn sched_get_priority_min(number_1: u32) -> isize`
- `pub unsafe fn kcmp_file(number_1: u32, number_2: u32, number_3: u32, number_4: u32, number_5: u32) -> isize`
- `pub unsafe fn syslog_read_all(number_1: u32, buffer_2: *mut u8, number_3: u32) -> isize`
- `pub unsafe fn syslog_size_buffer(number_1: u32) -> isize`
- `pub unsafe fn quotactl_get_user(number_1: u32, string_2: *const u8, number_3: u32, buffer_4: *mut u8, string_2_size: usize) -> isize`
- `pub unsafe fn quotactl_fd_get_user(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8) -> isize`
- `pub unsafe fn landlock_restrict_self(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn capset(bytes_1: *const u8, bytes_2: *const u8) -> isize`
- `pub unsafe fn landlock_add_rule_path_beneath(number_1: u32, number_2: u32, bytes_3: *const u8, number_4: u32) -> isize`
- `pub unsafe fn landlock_add_rule_net_port(number_1: u32, number_2: u32, bytes_3: *const u8, number_4: u32) -> isize`
- `pub unsafe fn setsid() -> isize`
- `pub unsafe fn setpriority(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn clock_settime(number_1: u32, bytes_2: *const u8) -> isize`
- `pub unsafe fn settimeofday(bytes_1: *const u8, bytes_2: *const u8) -> isize`
- `pub unsafe fn adjtimex(buffer_1: *mut u8) -> isize`
- `pub unsafe fn clock_adjtime(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn sethostname(bytes_1: *const u8, number_2: u32) -> isize`
- `pub unsafe fn setdomainname(bytes_1: *const u8, number_2: u32) -> isize`
- `pub unsafe fn semop(number_1: u32, bytes_2: *const u8, number_3: u32) -> isize`
- `pub unsafe fn semtimedop(number_1: u32, bytes_2: *const u8, number_3: u32, bytes_4: *const u8) -> isize`
- `pub unsafe fn msgget(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn msgsnd(number_1: u32, message_2: *const u8, number_3: usize, number_4: u32, message_2_text: *mut u8) -> isize`
- `pub unsafe fn msgrcv(number_1: u32, buffer_2: *mut u8, number_3: usize, number_4: usize, number_5: u32, buffer_2_text: *mut u8) -> isize`
- `pub unsafe fn mq_unlink(string_1: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn mq_timedsend(number_1: u32, bytes_2: *const u8, number_3: usize, number_4: u32, bytes_5: *const u8) -> isize`
- `pub unsafe fn mq_timedreceive(number_1: u32, buffer_2: *mut u8, buffer_2_size: usize, buffer_3: *mut u8, bytes_4: *const u8) -> isize`
- `pub unsafe fn mq_getsetattr(number_1: u32, bytes_2: *const u8, buffer_3: *mut u8) -> isize`
- `pub unsafe fn semctl_rmid(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn semctl_stat(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8) -> isize`
- `pub unsafe fn semctl_getval(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn semctl_setval(number_1: u32, number_2: u32, number_3: u32, number_4: u32) -> isize`
- `pub unsafe fn msgctl_rmid(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn msgctl_stat(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn mq_open(string_1: *const u8, number_2: u32, number_3: u32, bytes_4: *const u8, string_1_size: usize) -> isize`
- `pub unsafe fn keyctl_get_keyring_id(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn keyctl_read(number_1: u32, number_2: u32, buffer_3: *mut u8, number_4: usize) -> isize`
- `pub unsafe fn flock(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn fcntl_dupfd(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn fcntl_getfd(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn fcntl_setfd(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn fcntl_getfl(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn fcntl_getlk(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn fcntl_setlk(number_1: u32, number_2: u32, bytes_3: *const u8) -> isize`
- `pub unsafe fn fcntl_setlkw(number_1: u32, number_2: u32, bytes_3: *const u8) -> isize`
- `pub unsafe fn fcntl_ofd_getlk(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn fcntl_ofd_setlk(number_1: u32, number_2: u32, bytes_3: *const u8) -> isize`
- `pub unsafe fn fcntl_ofd_setlkw(number_1: u32, number_2: u32, bytes_3: *const u8) -> isize`
- `pub unsafe fn fcntl_dupfd_cloexec(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn fcntl_setpipe_sz(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn fcntl_getpipe_sz(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn fcntl_add_seals(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn fcntl_get_seals(number_1: u32, number_2: u32) -> isize`
- `pub unsafe fn ioctl_tcgets(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn ioctl_tiocgwinsz(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn ioctl_fionread(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn ioctl_tiocoutq(number_1: u32, number_2: u32, buffer_3: *mut u8) -> isize`
- `pub unsafe fn ioctl_fionbio(number_1: u32, number_2: u32, bytes_3: *const u8) -> isize`
- `pub unsafe fn ioctl_ficlone(number_1: u32, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn setsockopt_reuseaddr(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_broadcast(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_keepalive(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_rcvtimeo(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_sndtimeo(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_nodelay(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_sndbuf(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_rcvbuf(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_reuseport(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_keepidle(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_keepintvl(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_keepcnt(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_quickack(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_user_timeout(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_rto_max_ms(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_rto_min_us(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ip_ttl(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ip_multicast_ttl(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ip_multicast_loop(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ip_add_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ip_drop_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_unicast_hops(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_multicast_hops(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_multicast_loop(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_add_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_drop_membership(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_ipv6_v6only(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn setsockopt_linger(number_1: u32, number_2: u32, number_3: u32, bytes_4: *const u8, number_5: u32) -> isize`
- `pub unsafe fn getsockopt_reuseaddr(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_type(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_error(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_broadcast(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_keepalive(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_peercred(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_rcvtimeo(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_sndtimeo(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_nodelay(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_sndbuf(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_rcvbuf(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_linger(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_reuseport(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_keepidle(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_keepintvl(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_keepcnt(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_tcp_info(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_quickack(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_user_timeout(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_rto_max_ms(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_rto_min_us(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ip_ttl(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ip_multicast_ttl(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ip_multicast_loop(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ipv6_unicast_hops(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ipv6_multicast_hops(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ipv6_multicast_loop(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn getsockopt_ipv6_v6only(number_1: u32, number_2: u32, number_3: u32, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn nanosleep(bytes_1: *const u8, buffer_2: *mut u8) -> isize`
- `pub unsafe fn clock_nanosleep(number_1: u32, number_2: u32, bytes_3: *const u8, buffer_4: *mut u8) -> isize`
- `pub unsafe fn poll(buffer_1: *mut u8, number_2: u32, number_3: u32) -> isize`
- `pub unsafe fn ppoll(buffer_1: *mut u8, number_2: u32, buffer_3: *mut u8, number_4: usize) -> isize`
- `pub unsafe fn select(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8, buffer_4: *mut u8, buffer_5: *mut u8) -> isize`
- `pub unsafe fn pselect6(number_1: u32, buffer_2: *mut u8, buffer_3: *mut u8, buffer_4: *mut u8, buffer_5: *mut u8, number_6: usize) -> isize`
- `pub unsafe fn epoll_pwait(number_1: u32, buffer_2: *mut u8, number_3: u32, number_4: u32, number_5: usize) -> isize`
- `pub unsafe fn epoll_pwait2(number_1: u32, buffer_2: *mut u8, number_3: u32, bytes_4: *const u8, number_5: usize) -> isize`
- `pub unsafe fn prlimit64(number_1: u32, number_2: u32, number_3: usize, buffer_4: *mut u8) -> isize`
- `pub unsafe fn prctl_get_dumpable(number_1: u32) -> isize`
- `pub unsafe fn prctl_set_dumpable(number_1: u32, number_2: usize) -> isize`
- `pub unsafe fn prctl_get_name(number_1: u32, buffer_2: *mut u8) -> isize`
- `pub unsafe fn prctl_set_name(number_1: u32, string_2: *const u8, string_2_size: usize) -> isize`
- `pub unsafe fn prctl_set_no_new_privs(number_1: u32, number_2: usize, number_3: usize, number_4: usize, number_5: usize) -> isize`
- `pub unsafe fn prctl_get_no_new_privs(number_1: u32, number_2: usize, number_3: usize, number_4: usize, number_5: usize) -> isize`

### std/src/os/raw.rt
- `pub use core::ffi::`

### std/src/os/unix/net/address.rt
- `pub struct SocketAddr`
- `impl SocketAddr`
- `pub fn from_pathname<P: AsPath>(path: P) -> io::Result<SocketAddr>`
- `pub fn is_unnamed(&self) -> bool`
- `pub fn as_pathname(&self) -> Option<RefPath<'_>>`
- `pub(super) fn encode(&self) -> &[u8]`
- `pub trait SocketAddrExt`
- `impl SocketAddrExt for SocketAddr`
- `pub(super) fn decode(mut raw: RawAddress) -> io::Result<SocketAddr>`
- `impl Debug for SocketAddr`

### std/src/os/unix/net.rt
- `pub(crate) mod address`
- `pub use address::SocketAddr`
- `pub struct UnixStream(Socket)`
- `impl UnixStream`
- `pub fn connect<P: AsPath>(path: P) -> io::Result<UnixStream>`
- `pub fn connect_addr(address: &SocketAddr) -> io::Result<UnixStream>`
- `pub fn pair() -> io::Result<(UnixStream, UnixStream)>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn peer_addr(&self) -> io::Result<SocketAddr>`
- `pub fn shutdown(&self, how: Shutdown) -> io::Result<()>`
- `pub fn try_clone(&self) -> io::Result<UnixStream>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `pub fn read_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_read_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn write_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_write_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `impl Drop for UnixStream`
- `impl Read for UnixStream`
- `impl Write for UnixStream`
- `impl Read for &UnixStream`
- `impl Write for &UnixStream`
- `impl Debug for UnixStream`
- `pub struct UnixListener(Socket)`
- `impl UnixListener`
- `pub fn bind<P: AsPath>(path: P) -> io::Result<UnixListener>`
- `pub fn bind_addr(address: &SocketAddr) -> io::Result<UnixListener>`
- `pub fn accept(&self) -> io::Result<(UnixStream, SocketAddr)>`
- `pub fn incoming(&self) -> Incoming<'_>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn try_clone(&self) -> io::Result<UnixListener>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `impl Drop for UnixListener`
- `impl Debug for UnixListener`
- `pub struct Incoming<'a>`
- `impl Iterator for Incoming<'_>`
- `pub struct UnixDatagram(Socket)`
- `impl UnixDatagram`
- `pub fn bind<P: AsPath>(path: P) -> io::Result<UnixDatagram>`
- `pub fn bind_addr(address: &SocketAddr) -> io::Result<UnixDatagram>`
- `pub fn unbound() -> io::Result<UnixDatagram>`
- `pub fn pair() -> io::Result<(UnixDatagram, UnixDatagram)>`
- `pub fn connect<P: AsPath>(&self, path: P) -> io::Result<()>`
- `pub fn connect_addr(&self, address: &SocketAddr) -> io::Result<()>`
- `pub fn local_addr(&self) -> io::Result<SocketAddr>`
- `pub fn peer_addr(&self) -> io::Result<SocketAddr>`
- `pub fn send(&self, bytes: &[u8]) -> io::Result<usize>`
- `pub fn send_to<P: AsPath>(&self, bytes: &[u8], path: P) -> io::Result<usize>`
- `pub fn send_to_addr(&self, bytes: &[u8], address: &SocketAddr) -> io::Result<usize>`
- `pub fn recv(&self, buffer: &mut [u8]) -> io::Result<usize>`
- `pub fn recv_from(&self, buffer: &mut [u8]) -> io::Result<(usize, SocketAddr)>`
- `pub fn shutdown(&self, how: Shutdown) -> io::Result<()>`
- `pub fn try_clone(&self) -> io::Result<UnixDatagram>`
- `pub fn set_nonblocking(&self, is_on: bool) -> io::Result<()>`
- `pub fn take_error(&self) -> io::Result<Option<Error>>`
- `pub fn read_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_read_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `pub fn write_timeout(&self) -> io::Result<Option<Duration>>`
- `pub fn set_write_timeout(&self, timeout: Option<Duration>) -> io::Result<()>`
- `impl Drop for UnixDatagram`
- `impl Debug for UnixDatagram`
- `impl Debug for FileDesc<'_>`

### std/src/os/unix.rt
- `pub mod net`
- `pub use crate::os::fd as io`
- `pub mod ffi`
- `pub trait OsStrExt<'a>`
- `impl<'a> OsStrExt<'a> for &'a OsStr`
- `pub trait OsStringExt`
- `impl OsStringExt for OsString`
- `pub mod fs`
- `pub use crate::fs::attributes::`
- `pub use crate::fs::directory::DirEntryExt`
- `pub use crate::fs::file::offsets::FileExt`
- `pub use crate::fs::links::symlink`
- `pub use crate::fs::ownership::`
- `pub use crate::fs::tree::DirBuilderExt`
- `pub trait OpenOptionsExt`
- `pub trait MetadataExt`
- `pub mod prelude`
- `pub use super::ffi::`
- `pub use super::fs::`
- `pub use crate::os::fd::`

### std/src/os.rt
- `pub mod fd`
- `pub mod linux`
- `pub mod raw`
- `pub mod unix`

### std/src/panic/hook.rt
- `pub fn set_hook(hook: Hook)`
- `pub fn take_hook() -> Hook`
- `pub(crate) fn report( payload: &(dyn Any + Drop + Send), text: Option<&str>, location: Location<'_>, )`
- `pub struct PanicHookInfo<'a>`
- `impl<'a> PanicHookInfo<'a>`
- `pub fn payload(&self) -> &'a (dyn Any + Drop + Send)`
- `pub fn payload_as_str(&self) -> Option<&'a str>`
- `pub fn location(&self) -> Option<&Location<'a>>`
- `impl Display for PanicHookInfo<'_>`

### std/src/panic/location.rt
- `pub struct Location<'a>`
- `impl<'a> Location<'a>`
- `pub fn caller() -> Location<'static>`
- `pub(super) fn is_known(&self) -> bool`
- `pub fn file(&self) -> &str`
- `pub fn line(&self) -> u32`
- `pub fn column(&self) -> u32`
- `pub(super) fn as_str(&self) -> &str`
- `impl Debug for Location<'_>`
- `impl Display for Location<'_>`

### std/src/panic.rt
- `pub use hook::`
- `pub use location::Location`
- `pub(crate) use hook::report`
- `pub trait UnwindSafe`
- `impl<T> UnwindSafe for T`
- `pub trait RefUnwindSafe`
- `impl<T> RefUnwindSafe for T`
- `pub struct AssertUnwindSafe<T>(pub T)`
- `impl<T> Deref for AssertUnwindSafe<T>`
- `impl<T> DerefMut for AssertUnwindSafe<T>`
- `impl<T: Debug> Debug for AssertUnwindSafe<T>`
- `impl<R, F: FnOnce() -> R> FnOnce<()> for AssertUnwindSafe<F>`
- `pub fn catch_unwind<F: FnOnce() -> R + UnwindSafe, R>(f: F) -> Result<R, Box<dyn Any + Drop + Send>>` [contract]
- `pub fn resume_unwind(_payload: Box<dyn Any + Drop + Send>) -> !` [contract]
- `pub fn panic_any<M: Any + Drop + Send>(message: M) -> !` [contract]

### std/src/path/boxed.rt
- `pub struct BoxPath`
- `impl Model for BoxPath`
- `impl PathBuf`
- `pub fn into_boxed_path(self) -> BoxPath` [contract]
- `impl BoxPath`
- `pub fn into_path_buf(self) -> PathBuf` [contract]
- `pub(super) fn bytes(&self) -> &[u8]` [contract]
- `impl Clone for BoxPath`
- `impl Debug for BoxPath`
- `impl AsPath for BoxPath`
- `impl<'a> DerefUnsized<'a> for BoxPath`
- `impl<'a> ToTarget for &'a BoxPath`
- `impl<'q> Borrow<RefPath<'q>> for BoxPath`
- `impl From<RefPath<'_>> for BoxPath`
- `impl From<PathBuf> for BoxPath`
- `impl<'a> From<CowPath<'a>> for BoxPath`
- `impl From<BoxPath> for PathBuf`
- `impl PartialEq for BoxPath`
- `impl Eq for BoxPath`
- `impl PartialOrd for BoxPath`
- `impl Ord for BoxPath`
- `impl Hash for BoxPath`

### std/src/path/buffer.rt
- `pub struct PathBuf`
- `impl Default for PathBuf`
- `impl PathBuf`
- `pub const fn new() -> PathBuf` [contract]
- `pub fn with_capacity(capacity: usize) -> PathBuf` [contract]
- `pub fn as_path(&self) -> RefPath<'_>` [contract]
- `pub fn into_os_string(self) -> OsString` [contract]
- `pub fn push<P: AsPath + Drop>(&mut self, path: P)` [contract]
- `pub fn pop(&mut self) -> bool` [contract]
- `pub fn set_file_name<S: AsOsStr + Drop>(&mut self, name: S) (text : List ℕ) × S-AsOsStr.as_ref_gives name text × specs.edits.IsRenamed self.old.bytes text self.new.bytes }` [contract]
- `pub fn set_extension<S: AsOsStr + Drop>(&mut self, extension: S) -> bool (text : List ℕ) × S-AsOsStr.as_ref_gives extension text × specs.parts.Lacks 47 text × specs.edits.SetsExtension self.old.bytes text result self.new.bytes } panics_only_if` [contract]
- `pub fn add_extension<S: AsOsStr + Drop>(&mut self, extension: S) -> bool (text : List ℕ) × S-AsOsStr.as_ref_gives extension text × specs.parts.Lacks 47 text × specs.edits.AddsExtension self.old.bytes text result self.new.bytes } panics_only_if` [contract]
- `pub fn clear(&mut self)` [contract]
- `pub fn capacity(&self) -> usize`
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `impl Debug for PathBuf`
- `impl From<OsString> for PathBuf`
- `impl From<String> for PathBuf`
- `impl From<&str> for PathBuf`
- `impl From<RefOsStr<'_>> for PathBuf`
- `impl From<RefPath<'_>> for PathBuf`
- `impl<S: AsOsStr> From<&S> for PathBuf`
- `impl FromStr for PathBuf`
- `impl<'a> DerefUnsized<'a> for PathBuf`
- `impl<'a> ToTarget for &'a PathBuf`
- `impl<'a> IntoIterator for &'a PathBuf`
- `impl<P: AsPath + Drop> Extend<P> for PathBuf`
- `impl<P: AsPath + Drop> FromIterator<P> for PathBuf`
- `impl PartialEq for PathBuf`
- `impl Eq for PathBuf`
- `impl PartialOrd for PathBuf`
- `impl Ord for PathBuf`
- `impl Hash for PathBuf`

### std/src/path/components.rt
- `pub enum Component<'a>`
- `impl<'a> Component<'a>`
- `pub fn as_os_str(self) -> RefOsStr<'a> result.bytes.now ≡ elim self [ | types.Prefix prefix ↦ prefix.field-0.bytes.now | types.RootDir ↦ [ 47 ] | types.CurDir ↦ [ 46 ] | types.ParentDir ↦ [ 46, 46 ] | types.Normal name ↦ name.bytes.now ] }` [contract]
- `impl Debug for Component<'_>`
- `pub struct PrefixComponent<'a>(pub(crate) RefOsStr<'a>)`
- `impl<'a> PrefixComponent<'a>`
- `pub fn as_os_str(self) -> RefOsStr<'a>` [contract]
- `impl<'a> RefPath<'a>`
- `pub fn components(self) -> Components<'a>` [contract]
- `pub fn iter(self) -> Iter<'a>` [contract]
- `pub fn ancestors(self) -> Ancestors<'a>` [contract]
- `pub struct Components<'a>`
- `impl<'a> Model for Components<'a>`
- `impl<'a> Components<'a>`
- `pub fn as_path(&self) -> RefPath<'a>` [contract]
- `pub(super) fn leading_len(path: &[u8], is_at_start: bool) -> usize ((result ≡ 0) × ((is_at_start && specs.parts.has_lead path.now) ≡ false)) ⊎ ((result ≡ 1) × (first : ℕ) × specs.pieces.Leads path.now is_at_start first) }` [contract]
- `pub(super) fn first_piece(path: &[u8]) -> Option<(&[u8], &[u8])>` [contract]
- `pub(super) fn is_skipped(piece: &[u8]) -> bool` [contract]
- `impl<'a> Iterator for Components<'a>`
- `impl<'a> DoubleEndedIterator for Components<'a>`
- `impl Debug for Components<'_>`
- `pub struct Iter<'a>(Components<'a>)`
- `impl<'a> Model for Iter<'a>`
- `impl<'a> Iter<'a>`
- `pub fn as_path(&self) -> RefPath<'a>` [contract]
- `impl<'a> Iterator for Iter<'a>`
- `impl<'a> DoubleEndedIterator for Iter<'a>`
- `impl Debug for Iter<'_>`
- `pub struct Ancestors<'a>`
- `impl<'a> Model for Ancestors<'a>`
- `impl Debug for Ancestors<'_>`
- `impl<'a> Iterator for Ancestors<'a>`

### std/src/path/cow.rt
- `impl<'a, 'b: 'a> DerefUnsized<'a> for CowPath<'b>`
- `impl<'q> Borrow<RefPath<'q>> for CowPath<'_>`
- `impl<'a> From<RefPath<'a>> for CowPath<'a>`
- `impl<'a> From<&'a PathBuf> for CowPath<'a>`
- `impl From<PathBuf> for CowPath<'_>`
- `impl<'a> From<CowPath<'a>> for PathBuf`
- `impl PartialEq for CowPath<'_>`
- `impl Eq for CowPath<'_>`
- `impl PartialOrd for CowPath<'_>`
- `impl Ord for CowPath<'_>`
- `impl Hash for CowPath<'_>`

### std/src/path/key.rt
- `pub(super) fn are_equal(left: &[u8], right: &[u8]) -> bool` [contract]
- `pub(super) fn order(left: &[u8], right: &[u8]) -> Ordering` [contract]
- `pub(super) fn hash<H: Hasher>(path: &[u8], state: &mut H)` [contract]

### std/src/path/queries.rt
- `pub fn absolute<P: AsPath + Drop>(path: P) -> io::Result<PathBuf>`
- `impl RefPath<'_>`
- `pub fn exists(self) -> bool`
- `pub fn try_exists(self) -> io::Result<bool>`
- `pub fn is_file(self) -> bool`
- `pub fn is_dir(self) -> bool`
- `pub fn is_symlink(self) -> bool`
- `pub fn metadata(self) -> io::Result<Metadata>`
- `pub fn symlink_metadata(self) -> io::Result<Metadata>`
- `pub fn read_dir(self) -> io::Result<ReadDir>`
- `pub fn read_link(self) -> io::Result<PathBuf>`
- `pub fn canonicalize(self) -> io::Result<PathBuf>`

### std/src/path/shared.rt
- macro `shared_path!`
- `pub struct $Path($Pointer<BoxPath>)`
- `impl $Path`
- `pub fn strong_count(this: &Self) -> usize`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool`
- `impl Clone for $Path`
- `impl Debug for $Path`
- `impl AsPath for $Path`
- `impl<'a> DerefUnsized<'a> for $Path`
- `impl<'q> Borrow<RefPath<'q>> for $Path`
- `impl From<RefPath<'_>> for $Path`
- `impl From<PathBuf> for $Path`
- `impl From<BoxPath> for $Path`
- `impl PartialEq for $Path`
- `impl Eq for $Path`
- `impl PartialOrd for $Path`
- `impl Ord for $Path`
- `impl Hash for $Path`
- `impl Model for ArcPath`
- `impl Model for RcPath`

### std/src/path.rt
- `pub use boxed::BoxPath`
- `pub use buffer::PathBuf`
- `pub use components::`
- `pub use crate::ffi::os_str::Display`
- `pub use crate::fs::AsPath`
- `pub use queries::absolute`
- `pub use shared::`
- `pub const MAIN_SEPARATOR: char = '/'`
- `pub const MAIN_SEPARATOR_STR: &str = "/"`
- `pub fn is_separator(character: char) -> bool`
- `pub enum Path`
- `impl<'a> RefPath<'a>`
- `pub fn new<S: IntoOsStr<'a>>(text: S) -> RefPath<'a>` [contract]
- `pub struct RefPath<'a>`
- `impl<'a> RefPath<'a>`
- `pub(crate) fn of(bytes: &'a [u8]) -> RefPath<'a>` [contract]
- `pub(crate) fn bytes(self) -> &'a [u8]` [contract]
- `pub fn as_os_str(self) -> RefOsStr<'a>` [contract]
- `pub fn to_str(self) -> Option<&'a str> elim result [ Some text ↦ text.now ≡ self.bytes.now | None ↦ ¬ (specs.utf8.IsUtf8 self.bytes.now) ] }` [contract]
- `pub fn to_string_lossy(self) -> CowStr<'a>`
- `pub fn display(self) -> Display<'a>`
- `pub fn to_path_buf(self) -> PathBuf` [contract]
- `pub fn to_owned(self) -> PathBuf` [contract]
- `pub fn has_root(self) -> bool` [contract]
- `pub fn is_absolute(self) -> bool` [contract]
- `pub fn is_relative(self) -> bool` [contract]
- `pub fn parent(self) -> Option<RefPath<'a>>` [contract]
- `pub fn file_name(self) -> Option<RefOsStr<'a>>` [contract]
- `pub fn file_stem(self) -> Option<RefOsStr<'a>>` [contract]
- `pub fn file_prefix(self) -> Option<RefOsStr<'a>>`
- `pub fn extension(self) -> Option<RefOsStr<'a>>` [contract]
- `pub fn strip_prefix<P: AsPath + Drop>(self, base: P) -> Result<RefPath<'a>, StripPrefixError> specs.parts.IsStripped self.bytes.now (P-AsPath.text base) (elim result [ Ok it ↦ Some it.bytes.now | Err _ ↦ None ]) }` [contract]
- `pub fn starts_with<P: AsPath + Drop>(self, base: P) -> bool` [contract]
- `pub fn ends_with<P: AsPath + Drop>(self, child: P) -> bool` [contract]
- `pub fn join<P: AsPath + Drop>(self, path: P) -> PathBuf` [contract]
- `pub fn with_file_name<S: AsOsStr + Drop>(self, name: S) -> PathBuf (text : List ℕ) × S-AsOsStr.as_ref_gives name text × specs.edits.IsRenamed self.bytes.now text result.bytes }` [contract]
- `pub fn with_extension<S: AsOsStr + Drop>(self, extension: S) -> PathBuf (text : List ℕ) × S-AsOsStr.as_ref_gives extension text × specs.parts.Lacks 47 text × (has_name : _) × specs.edits.SetsExtension self.bytes.now text has_name result.bytes } panics_only_if` [contract]
- `pub fn with_added_extension<S: AsOsStr + Drop>(self, extension: S) -> PathBuf (text : List ℕ) × S-AsOsStr.as_ref_gives extension text × specs.parts.Lacks 47 text × (has_name : _) × specs.edits.AddsExtension self.bytes.now text has_name result.bytes } panics_only_if` [contract]
- `impl Debug for RefPath<'_>`
- `impl<'a> IntoOsStr<'a> for RefPath<'a>`
- `impl<'a, 'b> DerefUnsized<'a> for RefPath<'b>`
- `impl<'a> From<&'a str> for RefPath<'a>`
- `impl<'a> From<RefOsStr<'a>> for RefPath<'a>`
- `pub type CowPath<'a> = Cow<RefPath<'a>, PathBuf>`
- `impl<'a, 'q> Like<RefPath<'q>> for RefPath<'a>`
- `impl<'q> Reference for RefPath<'q>`
- `impl IntoOwned for RefPath<'_>`
- `impl<'q> Borrow<RefPath<'q>> for RefPath<'_>`
- `impl<'q> Borrow<RefPath<'q>> for PathBuf`
- `impl<'a> IntoIterator for RefPath<'a>`
- `impl PartialEq for RefPath<'_>`
- `impl Eq for RefPath<'_>`
- `impl PartialOrd for RefPath<'_>`
- `impl Ord for RefPath<'_>`
- `impl Hash for RefPath<'_>`
- `pub(crate) fn split_at_first(bytes: &[u8], wanted: u8) -> Option<(&[u8], &[u8])> elim result [ | Some it ↦ (bytes.now ≡ it.0.now ++ wanted ∷ it.1.now) × specs.parts.Lacks wanted it.0.now | None ↦ specs.parts.Lacks wanted bytes.now ] }` [contract]
- `pub struct StripPrefixError(())`
- `impl fmt::Display for StripPrefixError`
- `impl Error for StripPrefixError`

### std/src/pin.rt
- `pub use ::alloc::pin::*`

### std/src/prelude.rt
- `pub use crate::borrow::ToOwned`
- `pub use crate::boxed::`
- `pub use crate::error::unproved::`
- `pub use crate::slice::`
- `pub use crate::string::`
- `pub use crate::task::FromRawWaker as _`
- `pub use crate::vec::`
- `pub use crate::`
- `pub mod unconfined`
- `pub use crate::rt::`
- `pub use crate::`
- `pub mod v1`
- `pub use super::`

### std/src/process.rt
- `pub use core::process::abort`
- `pub fn exit(code: i32) -> ! panics_only_if`
- `pub fn id() -> u32 panics_only_if`
- `pub struct ExitCode(u8)`
- `impl Model for ExitCode`
- `impl ExitCode`
- `pub const SUCCESS: ExitCode = ExitCode(0)`
- `pub const FAILURE: ExitCode = ExitCode(1)`
- `pub fn to_u8(self) -> u8` [contract]
- `impl Default for ExitCode`
- `impl Debug for ExitCode`
- `impl Debug for Status`
- `impl From<u8> for ExitCode`
- `pub trait Termination`
- `impl Termination for ExitCode`
- `impl Termination for ()`
- `impl<T: Termination, E: Debug + Drop> Termination for Result<T, E>`

### std/src/rc/counts.rt
- `pub(super) struct Observer<T>(pub(super) NonNull<ArcInner<T>>)`
- `unsafe impl<T> Owns for Observer<T>`
- `impl<#[may_dangle] T> Observer<T>`
- `pub(super) fn release(self)`
- `unsafe impl<#[may_dangle] T> Drop for Observer<T>`
- `pub(super) struct Counts<'a, T>(pub(super) NonNull<ArcInner<T>>, pub(super) PhantomData<&'a ()>)`
- `unsafe impl<'a, T> Owns for Counts<'a, T>`
- `impl<'a, T> Counts<'a, T>`
- `pub(super) fn of_owner(owner: &'a Rc<T>) -> Counts<'a, T>`
- `pub(super) fn as_ptr(self) -> *const T`
- `pub(super) fn owners(self) -> usize`
- `pub(super) fn observers(self) -> usize`
- `pub(super) fn try_own(self) -> Option<Rc<T>>`
- `pub(super) fn try_observe(self) -> Option<Observer<T>>`

### std/src/rc/object/counts/unproved.rt
- macro `downcast!`
- `impl<'b> Rc<dyn Any $(+ $bound)* + 'b>`
- `pub fn downcast<T: Any>(self) -> Result<Rc<T>, Self>`

### std/src/rc/object/counts.rt
- `pub(super) struct Owner<D, C, O>`
- `unsafe impl<D, C, O> Owns for Owner<D, C, O>`
- `impl<D, C, O> Owner<D, C, O>`
- `pub(super) fn cell(&self) -> RefTail<'_, D, C>`
- `impl<D: DynDrop, C, #[may_dangle] O> Owner<D, C, O>`
- `pub(super) fn new<U, T>(source: Rc<U>, table: Table<T, D>, tail: Tail<U, T, D, C, O>) -> Owner<D, C, O>` [contract]
- `impl<D> Owner<D, (), D>`
- `pub(super) fn as_ref(&self) -> RefDyn<'_, D>` [contract]
- `pub(super) fn get_mut(&mut self) -> Option<MutDyn<'_, D>> elim result [ | Some value ↦ (value.old ≡ self.old) × (self.new ≡ value.new) | None ↦ self.new ≡ self.old ] }` [contract]
- `unsafe impl<D: DynDrop, C, #[may_dangle] O> Drop for Owner<D, C, O>`
- `pub(super) struct Observer<D, C, O>`
- `unsafe impl<D, C, O> Owns for Observer<D, C, O>`
- `pub(super) fn hide<D: DynDrop, C, #[may_dangle] O, U, T>( source: rc::Observer<U>, table: Table<T, D>, tail: Tail<U, T, D, C, O>, ) -> Observer<D, C, O>`
- `unsafe impl<#[may_dangle] D, #[may_dangle] C, #[may_dangle] O> Drop for Observer<D, C, O>`
- `pub(super) struct Counts<'a, D, C, O>(NonNull<Block<D, C, O>>, NonNull<()>, PhantomData<&'a ()>)`
- `unsafe impl<'a, D, C, O> Owns for Counts<'a, D, C, O>`
- `impl<'a, D, C, O> Counts<'a, D, C, O>`
- `pub(super) fn of_owner(owner: &'a Owner<D, C, O>) -> Counts<'a, D, C, O>` [contract]
- `pub(super) fn of_observer(observer: &'a Observer<D, C, O>) -> Counts<'a, D, C, O>`
- `pub(super) fn address(self) -> usize`
- `pub(super) fn owners(self) -> usize`
- `pub(super) fn observers(self) -> usize`
- `pub(super) fn try_own(self) -> Option<Owner<D, C, O>>` [contract]
- `pub(super) fn try_observe(self) -> Option<Observer<D, C, O>>`

### std/src/rc/object.rt
- `impl<D> Model for RcDyn<D>`
- `impl<D, C, O> Owner<D, C, O>`
- `impl<D, C, O> Clone for Owner<D, C, O>`
- `impl<D: DynDrop, C, #[may_dangle] O> MaybeObserver<D, C, O>`
- `impl<D, C, O> MaybeObserver<D, C, O>`
- `impl<D, C, O> Clone for MaybeObserver<D, C, O>`
- `impl<D, C, O> Drop for MaybeObserver<D, C, O>`

### std/src/rc/raw.rt
- `impl<T> Rc<T>`
- `pub fn into_raw(this: Rc<T>) -> *const T where T: Drop, total_if` [contract]
- `pub unsafe fn from_raw(value: *const T) -> Rc<T> ghost model:`

### std/src/rc/weak.rt
- `pub struct Weak<T>(NonNull<ArcInner<T>>)`
- `unsafe impl<T> Owns for Weak<T>`
- `impl<T> Rc<T>`
- `pub fn downgrade(this: &Rc<T>) -> Weak<T>`
- `pub fn strong_count(this: &Rc<T>) -> usize`
- `pub fn weak_count(this: &Rc<T>) -> usize`
- `pub fn as_ptr(this: &Rc<T>) -> *const T`
- `pub fn ptr_eq(this: &Rc<T>, other: &Rc<T>) -> bool` [contract]
- `impl<T> Weak<T>`
- `pub const fn new() -> Weak<T>`
- `pub(super) fn into_observer(self) -> Option<Observer<T>>`
- `pub fn upgrade(&self) -> Option<Rc<T>>`
- `pub fn strong_count(&self) -> usize`
- `pub fn weak_count(&self) -> usize`
- `pub fn ptr_eq(&self, other: &Weak<T>) -> bool`
- `pub fn as_ptr(&self) -> *const T`
- `impl<T> Clone for Weak<T>`
- `unsafe impl<#[may_dangle] T> Drop for Weak<T>`
- `impl<T> Default for Weak<T>`
- `impl<T> Debug for Weak<T>`

### std/src/rc.rt
- `pub use crate::shared::`
- `pub use crate::shared::`
- `pub use object::`
- `pub use weak::Weak`
- `pub struct Rc<T>(NonNull<ArcInner<T>>)`
- `unsafe impl<T> Owns for Rc<T>`
- `impl<T> Rc<T>`
- `pub fn new(value: T) -> Rc<T>` [contract]
- `pub fn as_ref(&self) -> &T` [contract]
- `pub fn into_inner(this: Rc<T>) -> Option<T>` [contract]
- `pub fn try_unwrap(this: Rc<T>) -> Result<T, Rc<T>>` [contract]
- `pub fn get_mut(this: &mut Rc<T>) -> Option<&mut T> elim result [ | Some value ↦ (value.old ≡ this.old) × (this.new ≡ value.new) | None ↦ this.new ≡ this.old ] }` [contract]
- `impl<T: Clone + Drop> Rc<T>`
- `pub fn make_mut(this: &mut Rc<T>) -> &mut T total_if` [contract]
- `pub fn unwrap_or_clone(this: Rc<T>) -> T` [contract]
- `impl<T> Deref for Rc<T>`
- `impl<T> AsRef<T> for Rc<T>`
- `impl<'a, T> ToTarget for &'a Rc<T>`
- `impl<T> Clone for Rc<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for Rc<T>`
- `impl<T: Default> Default for Rc<T>`
- `impl<T> From<T> for Rc<T>`
- `impl<T> From<Box<T>> for Rc<T>`
- `impl<T: PartialEq> PartialEq for Rc<T>`
- `impl<T: Eq> Eq for Rc<T>`
- `impl<T: PartialOrd> PartialOrd for Rc<T>`
- `impl<T: Ord> Ord for Rc<T>`
- `impl<T: Hash> Hash for Rc<T>`

### std/src/rt/expect.rt
- `pub trait Expect`
- `impl<T> Expect for Option<T>`
- `impl<T, E: Debug> Expect for Result<T, E>`
- `pub trait ExpectErr`
- `impl<T: Debug, E> ExpectErr for Result<T, E>`
- `pub trait Unwrap`
- `impl<T, E: Debug> Unwrap for Result<T, E>`
- `pub trait UnwrapErr`
- `impl<T: Debug, E> UnwrapErr for Result<T, E>`

### std/src/rt.rt
- `pub use expect::`
- `pub fn enter_main(_: ())`
- `pub fn leave_main(status: u8) -> u8` [contract]
- `pub fn panic(message: Arguments<'_>) -> !` [contract]
- `pub(crate) fn end_in_panic() -> !` [contract]
- `pub fn comparison_failed<L: Debug, R: Debug>(operator: &str, left: &L, right: &R, note: Arguments<'_>) -> !` [contract]
- `pub fn panic_with(message: &str) -> !` [contract]
- `pub fn panic_with_note(message: &str, note: Arguments<'_>) -> !` [contract]
- `pub fn assertion_failed(condition: &str) -> !` [contract]
- `pub fn plain_comparison_failed<L: Debug, R: Debug>(operator: &str, left: &L, right: &R) -> !` [contract]

### std/src/shared/weak.rt
- macro `weak_form!`
- `impl$(<$T>)? $Strong$(<$T>)?`
- `pub fn downgrade(this: &Self) -> $Weak$(<$T>)?`
- `pub fn weak_count(this: &Self) -> usize`
- `impl$(<$T>)? $Weak$(<$T>)?`
- `pub fn strong_count(&self) -> usize`
- `pub fn weak_count(&self) -> usize`
- `pub fn ptr_eq(&self, other: &Self) -> bool`
- `impl$(<$T>)? Clone for $Weak$(<$T>)?`
- `impl$(<$T>)? Debug for $Weak$(<$T>)?`
- `pub struct ArcWeakSlice<T>(sync::Weak<BoxSlice<T>>)`
- `pub struct RcWeakSlice<T>(rc::Weak<BoxSlice<T>>)`
- `pub struct ArcWeakStr(sync::Weak<BoxStr>)`
- `pub struct RcWeakStr(rc::Weak<BoxStr>)`
- `impl<T> ArcWeakSlice<T>`
- `pub fn upgrade(&self) -> Option<ArcSlice<T>>`
- `impl<T> RcWeakSlice<T>`
- `pub fn upgrade(&self) -> Option<RcSlice<T>>`
- `impl ArcWeakStr`
- `pub fn upgrade(&self) -> Option<ArcStr>`
- `impl RcWeakStr`
- `pub fn upgrade(&self) -> Option<RcStr>`

### std/src/shared.rt
- `pub use weak::`
- macro `shared_slice!`
- `pub struct $Slice<T>($Pointer<BoxSlice<T>>)`
- `impl<T> $Slice<T>`
- `pub fn as_ref(&self) -> &[T]` [contract]
- `pub fn strong_count(this: &Self) -> usize`
- `impl<T> AsSlice<T> for $Slice<T>`
- `impl<T> DerefSlice for $Slice<T>`
- `impl<'a, T> ToTarget for &'a $Slice<T>`
- `impl<T> Clone for $Slice<T>`
- `impl<T> Default for $Slice<T>`
- `impl<T> From<BoxSlice<T>> for $Slice<T>`
- `impl<T> From<Vec<T>> for $Slice<T>`
- `impl<'a, T: Clone> From<CowSlice<'a, T>> for $Slice<T>`
- `impl<'a, T: Clone> From<&'a [T]> for $Slice<T>`
- `impl<T> FromIterator<T> for $Slice<T>`
- `impl<T, const N: usize> From<[T`
- `impl<T> ArcSlice<T>`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool` [contract]
- `impl<T> RcSlice<T>`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool` [contract]
- `impl<T> Model for ArcSlice<T>`
- `impl<T> Model for RcSlice<T>`
- macro `shared_text!`
- `pub struct $Text($Pointer<BoxStr>)`
- `impl $Text`
- `pub fn as_ref(&self) -> &str` [contract]
- `pub fn strong_count(this: &Self) -> usize`
- `impl AsStr for $Text`
- `impl DerefStr for $Text`
- `impl<'a> ToTarget for &'a $Text`
- `impl Clone for $Text`
- `impl Default for $Text`
- `impl From<BoxStr> for $Text`
- `impl From<String> for $Text`
- `impl<'a> From<CowStr<'a>> for $Text`
- `impl From<&str> for $Text`
- `impl ArcStr`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool` [contract]
- `impl Model for ArcStr`
- `impl PartialEq for ArcStr`
- `impl Eq for ArcStr`
- `impl Hash for ArcStr`
- `impl PartialOrd for ArcStr`
- `impl Ord for ArcStr`
- `impl RcStr`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool` [contract]
- `impl Model for RcStr`
- `impl PartialEq for RcStr`
- `impl Eq for RcStr`
- `impl Hash for RcStr`
- `impl PartialOrd for RcStr`
- `impl Ord for RcStr`
- `impl<T: Debug> Debug for ArcSlice<T>`
- `impl<T: Debug> Debug for RcSlice<T>`
- `impl Debug for ArcStr`
- `impl Debug for RcStr`
- `impl Display for ArcStr`
- `impl Display for RcStr`
- `impl ArcStr`
- `pub(crate) fn text(&self) -> &str` [contract]
- `impl<T> ArcSlice<T>`
- `pub(crate) fn elements(&self) -> &[T]` [contract]
- `impl RcStr`
- `pub(crate) fn text(&self) -> &str` [contract]
- `impl<T> RcSlice<T>`
- `pub(crate) fn elements(&self) -> &[T]` [contract]

### std/src/signal.rt
- `pub enum Signal`
- `impl Signal`
- `pub fn number(self) -> u32` [contract]
- `pub fn from_number(number: u32) -> Option<Signal>` [contract]
- `pub struct Signals(OwnedFd)`
- `impl Model for Signals`
- `impl Signals`
- `pub fn new(signals: &[Signal]) -> io::Result<Signals> always io`
- `pub fn wait(&self) -> io::Result<Signal> always io`
- `pub fn close(self) -> io::Result<usize> always io`
- `impl Drop for Signals`
- `impl AsFd for Signals`
- `impl AsRawFd for Signals`

### std/src/slice/cached_keys.rt
- `pub fn sort_by_keys<T, K, F, C>(items: &mut [T], mut key_of: F, mut compare: C) where K: Drop, C: FnMut(&K, &K) -> Ordering + Unconditional + Drop, F: FnMut(&T) -> K + Drop, (state : F) (x : T) (_ : specs.calls.Reaches F-FnMut.post key_of state) (_ : specs.sort.IsAmong items.old x) → F-FnMut.pre state (record` [contract]

### std/src/slice/copies.rt
- `pub trait Repeat`
- `impl<'a, T: Copy> Repeat for &'a [T]`
- `pub trait Separator<T>: Copy`
- `impl<'a, T> Separator<T> for &'a T`
- `impl<'a, T> Separator<T> for &'a [T]`
- `pub(super) fn joined_len<T, P: AsSlice<T>>(parts: &[P], between: usize) -> usize`
- `pub trait JoinSlices<S>`
- `impl<'a, T: Clone, S: Separator<T>> JoinSlices<S> for &'a [Vec<T>]`
- `impl<'a, 'b, T: Clone, S: Separator<T>> JoinSlices<S> for &'a [&'b [T]]`
- `impl<'a, T: Clone, const N: usize, S: Separator<T>> JoinSlices<S> for &'a [[T`
- `pub trait ToAsciiCase`
- macro `in_case!`
- `impl<'a> ToAsciiCase for &'a [u8]`

### std/src/slice/sort.rt
- `pub trait Sort<'a>`
- `impl<'a, T> Sort<'a> for &'a mut [T]`
- `pub(crate) fn sort_with_buffer<T, O: Order<T> + Drop>(items: &mut [T], order: O) (cmp : T → T → specs.cmp.Ordering) → specs.cmp.IsTotalOrder cmp × O-Order.goes_by order cmp → specs.sort.Sorts cmp items }` [contract]

### std/src/slice.rt
- `pub(crate) mod cached_keys`
- `pub use copies::`
- `pub use core::slice::`
- `pub use core::slice::`
- `pub use sort::Sort`
- `pub(crate) use sort::sort_with_buffer`
- `pub trait ToVec`
- `impl<'a, T: Clone> ToVec for &'a [T]`
- `pub trait Concat`
- `impl<'a, T: Clone> Concat for &'a [Vec<T>]`
- `impl<'a, 'b, T: Clone> Concat for &'a [&'b [T]]`
- `impl<'a, T: Clone, const N: usize> Concat for &'a [[T`

### std/src/slot.rt
- `pub use ::alloc::slot::*`

### std/src/string/decoding.rt
- `pub struct FromUtf16Error(())`
- `impl String`
- `pub fn from_utf8_lossy(bytes: &[u8]) -> CowStr<'_>`
- `pub unsafe fn from_utf8_unchecked(bytes: Vec<u8>) -> String` [contract]
- `pub fn from_utf16(units: &[u16]) -> Result<String, FromUtf16Error>`
- `pub fn from_utf16_lossy(units: &[u16]) -> String`
- `impl FromUtf8Error`
- `pub fn into_bytes(self) -> Vec<u8>` [contract]

### std/src/string/drain.rt
- `pub struct Drain<'a>`
- `impl<'a> Model for Drain<'a>`
- `impl String`
- `pub fn drain<R: RangeBounds<usize> + Drop>(&mut self, range: R) -> Drain<'_> specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. (result.others ≡ specs.str.replaced self.old start end []) × (result.left ≡ specs.str.between self.old start end) } panics_only_if` [contract]
- `impl Drain<'_>`
- `pub fn as_str(&self) -> &str` [contract]
- `impl<level m> Drop<m> for Drain<'_>`
- `impl Iterator for Drain<'_>`
- `impl DoubleEndedIterator for Drain<'_>`
- `impl FusedIterator for Drain<'_>`
- `impl Debug for Drain<'_>`

### std/src/string/editing.rt
- `impl String`
- `pub fn as_ref(&self) -> &str` [contract]
- `pub fn capacity(&self) -> usize`
- `pub fn reserve(&mut self, additional: usize)` [contract]
- `pub fn reserve_exact(&mut self, additional: usize)` [contract]
- `pub fn try_reserve(&mut self, additional: usize) -> Result<(), AllocError>` [contract]
- `pub fn try_push_str(&mut self, text: &str) -> Result<(), AllocError>` [contract]
- `pub fn try_push(&mut self, character: char) -> Result<(), AllocError>` [contract]
- `pub fn shrink_to(&mut self, capacity: usize)` [contract]
- `pub fn shrink_to_fit(&mut self)` [contract]
- `pub fn leak<'a>(self) -> &'a str` [contract]
- `pub fn make_ascii_lowercase(&mut self)` [contract]
- `pub fn make_ascii_uppercase(&mut self)` [contract]
- `pub fn retain<F: FnMut(char) -> bool + Unconditional + Drop>(&mut self, keep: F) (all kept : List ℕ) × specs.utf8.Encodes all self.old × specs.vec.Retains (λ state it. F-FnMut.post state it.now) keep all kept × (self.new ≡ specs.utf8.encode_all kept) }` [contract]
- `pub fn replace_range<R: RangeBounds<usize> + Drop>(&mut self, range: R, text: &str) specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. self.new ≡ specs.str.replaced self.old start end text.now } panics_only_if` [contract]
- `pub fn extend_from_within<R: RangeBounds<usize> + Drop>(&mut self, range: R) specs.bound.Picks (R-RangeBounds.starts_at range) (R-RangeBounds.ends_at range) (length self.old) λ start end. self.new ≡ self.old ++ specs.str.between self.old start end } panics_only_if` [contract]

### std/src/string/from_str.rt
- `pub trait StrExt`
- `impl StrExt for &str`
- `pub trait Join`
- `impl<S: BorrowStr> Join for &[S]`

### std/src/string/splicing.rt
- `pub(super) fn splice(bytes: &mut Vec<u8>, start: usize, end: usize, text: &[u8])` [contract]
- `pub(super) fn sift<F: FnMut(char) -> bool + Unconditional + Drop>(bytes: &mut [u8], mut keep: F) -> usize (all kept : List ℕ) × specs.utf8.Encodes all bytes.old × specs.vec.Retains (λ state it. F-FnMut.post state it.now) keep all kept × (take result bytes.new ≡ specs.utf8.encode_all kept) }` [contract]
- `pub(super) fn char_range(text: &str, start: usize) -> (char, usize) panics_only_if` [contract]

### std/src/string/unproved.rt
- `impl String`
- `pub unsafe fn as_mut_vec(&mut self) -> &mut Vec<u8>`

### std/src/string.rt
- `pub use decoding::FromUtf16Error`
- `pub use drain::Drain`
- `pub use from_str::`
- `pub struct String`
- `impl Model for String`
- `impl Clone for String`
- `pub struct FromUtf8Error`
- `impl FromUtf8Error`
- `pub fn as_bytes(&self) -> &[u8]` [contract]
- `pub fn utf8_error(&self) -> Utf8Error`
- `impl String`
- `pub const fn new() -> String` [contract]
- `pub fn with_capacity(capacity: usize) -> String` [contract]
- `pub fn from_utf8(bytes: Vec<u8>) -> Result<String, FromUtf8Error>` [contract]
- `pub(crate) fn from_valid(bytes: Vec<u8>) -> String` [contract]
- `pub fn into_bytes(self) -> Vec<u8>` [contract]
- `pub(crate) fn into_valid(self) -> Vec<u8>` [contract]
- `pub fn as_bytes(&self) -> &[u8]` [contract]
- `pub fn as_str(&self) -> &str` [contract]
- `pub fn len(&self) -> usize` [contract]
- `pub fn is_empty(&self) -> bool` [contract]
- `pub fn push_str(&mut self, text: &str)` [contract]
- `pub fn push(&mut self, character: char)` [contract]
- `pub fn pop(&mut self) -> Option<char>` [contract]
- `pub fn clear(&mut self)` [contract]
- `impl String`
- `pub fn truncate(&mut self, len: usize) panics_only_if` [contract]
- `pub fn split_off(&mut self, position: usize) -> String panics_only_if` [contract]
- `pub fn insert_str(&mut self, position: usize, text: &str) panics_only_if` [contract]
- `pub fn insert(&mut self, position: usize, character: char) panics_only_if` [contract]
- `pub fn remove(&mut self, position: usize) -> char (rest : List ℕ) × specs.utf8.IsFirst (drop position self.old) result rest × (self.new ≡ take position self.old ++ rest) } panics_only_if` [contract]
- `impl DerefStr for String`
- `impl Default for String`
- `impl Pattern for &String`
- `impl From<&str> for String`
- `impl From<&String> for String`
- `impl From<char> for String`
- `impl FromStr for String`
- `impl TryFrom<Vec<u8>> for String`
- `impl AsStr for String`
- `impl AsSlice<u8> for String`
- `impl PartialEq for String`
- `impl Eq for String`
- `impl Hash for String`
- `impl PartialOrd for String`
- `impl Ord for String`
- `impl Add<&str> for String`
- `impl AddAssign<&str> for String`
- `impl Extend<char> for String`
- `impl<'a> Extend<&'a char> for String`
- `impl<'a> Extend<&'a str> for String`
- `impl Extend<String> for String`
- `impl FromIterator<char> for String`
- `impl<'a> FromIterator<&'a char> for String`
- `impl<'a> FromIterator<&'a str> for String`
- `impl FromIterator<String> for String`
- `pub trait ToString`
- `impl<T: crate::fmt::Display> ToString for T`
- `impl<'a> ToTarget for &'a String`

### std/src/sync/arc/adding.rt
- macro `max_count!`
- `pub(super) unsafe fn add_one<'a>(count: *mut usize) ghost it:`
- `pub(super) unsafe fn try_add_one<'a>(count: *mut usize) -> bool ghost sharing:`
- `pub(super) fn owners_in(count: usize) -> usize`
- `pub(super) fn may_retry(count: usize) -> bool`

### std/src/sync/arc/counts.rt
- `pub(super) struct Observer<T>(pub(super) NonNull<ArcInner<T>>)`
- `unsafe impl<T> Owns for Observer<T>`
- `unsafe impl<T: Send + Sync> Send for Observer<T>`
- `unsafe impl<T: Send + Sync> Sync for Observer<T>`
- `impl<#[may_dangle] T> Observer<T>`
- `pub(super) fn release(self)`
- `unsafe impl<#[may_dangle] T> Drop for Observer<T>`
- `pub(super) struct Counts<'a, T>(pub(super) NonNull<ArcInner<T>>, pub(super) PhantomData<&'a ()>)`
- `unsafe impl<'a, T> Owns for Counts<'a, T>`
- `impl<'a, T> Counts<'a, T>`
- `pub(super) fn of_owner(owner: &'a Arc<T>) -> Counts<'a, T>`
- `pub(super) fn as_ptr(self) -> *const T`
- `pub(super) fn address(self) -> usize`
- `pub(super) fn owners(self) -> usize`
- `pub(super) fn observers(self) -> usize`
- `pub(super) fn try_own(self) -> Option<Arc<T>>`
- `pub(super) fn observe(self) -> Observer<T>`

### std/src/sync/arc/object/counts/unproved.rt
- macro `downcast!`
- `impl<'b> Arc<dyn Any $(+ $bound)* + 'b>`
- `pub fn downcast<T: Any>(self) -> Result<Arc<T>, Self>`

### std/src/sync/arc/object/counts.rt
- macro `round_up!`
- macro `field!`
- macro `value_offset!`
- `pub(crate) use`
- `pub(crate) type Block<D, C, O> = (D, UnsafeCell<C>, O)`
- `pub(super) struct Owner<D, C, O>`
- `unsafe impl<D, C, O> Owns for Owner<D, C, O>`
- `unsafe impl<D: Send, C: Send + Sync, O: Send + Sync> Send for Owner<D, C, O>`
- `unsafe impl<D: Send, C: Send + Sync, O: Send + Sync> Sync for Owner<D, C, O>`
- `impl<D, C, O> Owner<D, C, O>`
- `pub(super) fn cell(&self) -> RefTail<'_, D, C>`
- `impl<D: DynDrop, C, #[may_dangle] O> Owner<D, C, O>`
- `pub(super) fn new<U, T>(source: Arc<U>, table: Table<T, D>, tail: Tail<U, T, D, C, O>) -> Owner<D, C, O>` [contract]
- `impl<D> Owner<D, (), D>`
- `pub(super) fn as_ref(&self) -> RefDyn<'_, D>` [contract]
- `pub(super) fn get_mut(&mut self) -> Option<MutDyn<'_, D>> elim result [ | Some value ↦ (value.old ≡ self.old) × (self.new ≡ value.new) | None ↦ self.new ≡ self.old ] }` [contract]
- `impl<D, C, O> Clone for Owner<D, C, O>`
- `unsafe impl<D: DynDrop, C, #[may_dangle] O> Drop for Owner<D, C, O>`
- `pub(super) struct Observer<D, C, O>`
- `unsafe impl<D, C, O> Owns for Observer<D, C, O>`
- `unsafe impl<D: Send, C: Send + Sync, O: Send + Sync> Send for Observer<D, C, O>`
- `unsafe impl<D: Send, C: Send + Sync, O: Send + Sync> Sync for Observer<D, C, O>`
- `pub(super) fn hide<D: DynDrop, C, #[may_dangle] O, U, T>( source: arc::Observer<U>, table: Table<T, D>, tail: Tail<U, T, D, C, O>, ) -> Observer<D, C, O>`
- `unsafe impl<#[may_dangle] D, #[may_dangle] C, #[may_dangle] O> Drop for Observer<D, C, O>`
- `pub(super) struct Counts<'a, D, C, O>(NonNull<Block<D, C, O>>, NonNull<()>, PhantomData<&'a ()>)`
- `unsafe impl<'a, D, C, O> Owns for Counts<'a, D, C, O>`
- `impl<'a, D, C, O> Counts<'a, D, C, O>`
- `pub(super) fn of_owner(owner: &'a Owner<D, C, O>) -> Counts<'a, D, C, O>`
- `pub(super) fn of_observer(observer: &'a Observer<D, C, O>) -> Counts<'a, D, C, O>`
- `pub(super) fn address(self) -> usize`
- `pub(super) fn owners(self) -> usize`
- `pub(super) fn observers(self) -> usize`
- `pub(super) fn try_own(self) -> Option<Owner<D, C, O>>`
- `pub(super) fn observe(self) -> Observer<D, C, O>`

### std/src/sync/arc/object/forms.rt
- macro `counted_pointers!`
- `impl<D $(, $cell)*> $strong<D $(, $cell)*>`
- `pub fn downgrade(this: &Self) -> $weak<D $(, $cell)*>`
- `pub fn strong_count(this: &Self) -> usize`
- `pub fn weak_count(this: &Self) -> usize`
- `pub fn ptr_eq(this: &Self, other: &Self) -> bool`
- `impl<D $(, $cell)*> Clone for $strong<D $(, $cell)*>`
- `impl<D: DynDrop $(, $cell)*> Drop for $strong<D $(, $cell)*>`
- `impl<D $(, $cell)*> $weak<D $(, $cell)*>`
- `pub const fn new() -> Self`
- `pub fn upgrade(&self) -> Option<$strong<D $(, $cell)*>>`
- `pub fn strong_count(&self) -> usize`
- `pub fn weak_count(&self) -> usize`
- `pub fn ptr_eq(&self, other: &Self) -> bool`
- `impl<D $(, $cell)*> Clone for $weak<D $(, $cell)*>`
- `impl<D $(, $cell)*> Drop for $weak<D $(, $cell)*>`
- `impl<D $(, $cell)*> Debug for $weak<D $(, $cell)*>`
- macro `pointers_to_dyns!`
- `pub struct $plain<D>(Owner<D, (), D>)`
- `pub struct WeakDyn<D>(MaybeObserver<D, (), D>)`
- `impl<T, D: DynDrop> FromSized<$sized<T>> for $plain<D>`
- `impl<T, D: DynDrop> FromSized<Weak<T>> for WeakDyn<D>`
- `impl<D> $plain<D>`
- `pub fn as_ref(&self) -> RefDyn<'_, D>` [contract]
- `pub fn get_mut(this: &mut Self) -> Option<MutDyn<'_, D>> elim result [ | Some value ↦ (value.old ≡ this.old) × (this.new ≡ value.new) | None ↦ this.new ≡ this.old ] }` [contract]
- `impl<'a, D> DerefUnsized<'a> for $plain<D>`
- `pub struct $tail<D, C, O>(Owner<D, C, O>)`
- `pub struct WeakTail<D, C, O>(MaybeObserver<D, C, O>)`
- `impl<U, D: DynDrop, C: FromSizedCell<U, Bounds = D, Outer = O>, O> FromSized<$sized<U>> for $tail<D, C, O>`
- `impl<U, D: DynDrop, C: FromSizedCell<U, Bounds = D, Outer = O>, O> FromSized<Weak<U>> for WeakTail<D, C, O>`
- `impl<'a, D, C: LendCell<'a, D>, O> DerefUnsized<'a> for $tail<D, C, O>`
- macro `from_boxed_dyn!`
- `impl<D: DynDrop> From<BoxDyn<D>> for $plain<D>`
- `pub(crate) use`

### std/src/sync/arc/object.rt
- `pub(crate) use counts::`
- `pub(crate) use forms::`
- `impl<D> Model for ArcDyn<D>`
- `impl<D, C, O> Owner<D, C, O>`
- `impl<D: DynDrop, C, #[may_dangle] O> MaybeObserver<D, C, O>`
- `impl<D, C, O> MaybeObserver<D, C, O>`
- `impl<D, C, O> Clone for MaybeObserver<D, C, O>`
- `impl<D, C, O> Drop for MaybeObserver<D, C, O>`

### std/src/sync/arc/raw.rt
- `impl<T> Arc<T>`
- `pub fn into_raw(this: Arc<T>) -> *const T where T: Drop, total_if` [contract]
- `pub unsafe fn from_raw(value: *const T) -> Arc<T> ghost model:`

### std/src/sync/arc/weak.rt
- `pub struct Weak<T>(NonNull<ArcInner<T>>)`
- `unsafe impl<T> Owns for Weak<T>`
- `unsafe impl<T: Send + Sync> Send for Weak<T>`
- `unsafe impl<T: Send + Sync> Sync for Weak<T>`
- `impl<T> Arc<T>`
- `pub fn downgrade(this: &Arc<T>) -> Weak<T>`
- `pub fn strong_count(this: &Arc<T>) -> usize`
- `pub fn weak_count(this: &Arc<T>) -> usize`
- `pub fn as_ptr(this: &Arc<T>) -> *const T`
- `pub fn ptr_eq(this: &Arc<T>, other: &Arc<T>) -> bool` [contract]
- `impl<T> Weak<T>`
- `pub const fn new() -> Weak<T>`
- `pub(super) fn into_observer(self) -> Option<Observer<T>>`
- `pub fn upgrade(&self) -> Option<Arc<T>> panics_only_if`
- `pub fn strong_count(&self) -> usize`
- `pub fn weak_count(&self) -> usize`
- `pub fn ptr_eq(&self, other: &Weak<T>) -> bool`
- `pub fn as_ptr(&self) -> *const T`
- `impl<T> Clone for Weak<T>`
- `unsafe impl<#[may_dangle] T> Drop for Weak<T>`
- `impl<T> Default for Weak<T>`
- `impl<T> Debug for Weak<T>`

### std/src/sync/arc.rt
- `pub use object::`
- `pub(crate) use object::`
- `pub use weak::Weak`
- `pub struct Arc<T>(NonNull<ArcInner<T>>)`
- `pub(crate) struct ArcInner<T>`
- `unsafe impl<T> Owns for Arc<T>`
- `unsafe impl<T: Send + Sync> Send for Arc<T>`
- `unsafe impl<T: Send + Sync> Sync for Arc<T>`
- `impl<T> Arc<T>`
- `pub fn new(value: T) -> Arc<T>` [contract]
- `pub fn as_ref(&self) -> &T` [contract]
- `pub fn into_inner(this: Arc<T>) -> Option<T>` [contract]
- `pub fn try_unwrap(this: Arc<T>) -> Result<T, Arc<T>>` [contract]
- `pub fn get_mut(this: &mut Arc<T>) -> Option<&mut T> elim result [ | Some value ↦ (value.old ≡ this.old) × (this.new ≡ value.new) | None ↦ this.new ≡ this.old ] }` [contract]
- `pub(crate) fn with_one_owner<T>(value: T) -> NonNull<ArcInner<T>>` [contract]
- `impl<T: Clone + Drop> Arc<T>`
- `pub fn make_mut(this: &mut Arc<T>) -> &mut T total_if` [contract]
- `pub fn unwrap_or_clone(this: Arc<T>) -> T` [contract]
- `impl<T> Deref for Arc<T>`
- `impl<T> AsRef<T> for Arc<T>`
- `impl<'a, T> ToTarget for &'a Arc<T>`
- `impl<T> Clone for Arc<T>`
- `unsafe impl<#[may_dangle] T: Drop> Drop for Arc<T>`
- `impl<T: Default> Default for Arc<T>`
- `impl<T> From<T> for Arc<T>`
- `impl<T> From<Box<T>> for Arc<T>`
- `impl<T: PartialEq> PartialEq for Arc<T>`
- `impl<T: Eq> Eq for Arc<T>`
- `impl<T: PartialOrd> PartialOrd for Arc<T>`
- `impl<T: Ord> Ord for Arc<T>`
- `impl<T: Hash> Hash for Arc<T>`

### std/src/sync/barrier.rt
- `pub struct Barrier`
- `impl Barrier`
- `pub const fn new(threads: usize) -> Barrier`
- `pub fn wait(&self) -> BarrierWaitResult panics_only_if`
- `impl Debug for Barrier`
- `pub struct BarrierWaitResult`
- `impl BarrierWaitResult`
- `pub fn is_leader(&self) -> bool`

### std/src/sync/futex.rt
- `pub(crate) const fn zero() -> AtomicU32`
- `pub(crate) fn wait(word: &AtomicU32, expected: u32) panics_only_if`
- `pub(crate) fn wake_all(word: &AtomicU32)`
- `pub(crate) fn wake_one(word: &AtomicU32)`
- `pub(crate) fn wait_at_most(word: &AtomicU32, expected: u32, timeout: Duration)`
- `pub(crate) fn wait_timeout(word: &AtomicU32, expected: u32, timeout: Duration) -> bool`
- `pub(crate) fn yield_now()`

### std/src/sync/keyed_mutex.rt
- `pub struct KeyedMutex<T: HasKey>(EntryMutex<Entry<T>>)`
- `impl<T: HasKey> Model for KeyedMutex<T>`
- `impl<T: HasKey> KeyedMutex<T>`
- `pub fn new(value: T) -> KeyedMutex<T>` [contract]
- `pub fn with<R, F: FnOnce(&mut T) -> R>(&self, work: F) -> R (value : specs.MutValue T) → T-HasKey.key value.old ≡ T-HasKey.key self.now.first → F-FnOnce.pre work value } (value : specs.MutValue T) (output : R) → T-HasKey.key value.old ≡ T-HasKey.key self.now.first → F-FnOnce.post work value output → T-HasKey.key value.new ≡ T-HasKey.key value.old } (value : specs.MutValue T) × (T-HasKey.key value.old ≡ T-HasKey.key self.now.first) × F-FnOnce.post work value result } panics_only_if` [contract]
- `impl<T: HasKey> Entry<T>`
- `unsafe impl<E> Owns for EntryMutex<E>`
- `unsafe impl<E: Send> Send for EntryMutex<E>`
- `unsafe impl<E: Send> Sync for EntryMutex<E>`
- `impl<E> EntryMutex<E>`
- `impl<T: HasKey> EntryMutex<Entry<T>>`
- `unsafe impl<#[may_dangle] E: Drop> Drop for EntryMutex<E>`

### std/src/sync/lazy_lock.rt
- `pub struct LazyLock<T, F = fn() -> T>`
- `impl<T, F: FnOnce() -> T> LazyLock<T, F>`
- `pub const fn new(init: F) -> LazyLock<T, F>`
- `impl<T, F: FnOnce() -> T + Unconditional> LazyLock<T, F>`
- `pub fn force(this: &LazyLock<T, F>) -> &T`
- `impl<T, F: FnOnce() -> T + Unconditional> Deref for LazyLock<T, F>`
- `impl<T: Debug, F> Debug for LazyLock<T, F>`

### std/src/sync/mutex/at_once.rt
- `impl<T, L> Mutex<T, L>`
- `pub fn get_mut(&mut self) -> &mut T`
- `impl<T> Mutex<T>`
- `pub fn try_lock(&self) -> Result<MutexGuard<'_, T>, TryLockError>`

### std/src/sync/mutex/condvar.rt
- `pub struct Condvar`
- `impl Condvar`
- `pub const fn new() -> Condvar`
- `pub fn wait<'a, T>(&self, guard: MutexGuard<'a, T>) -> MutexGuard<'a, T> panics_only_if` [contract]
- `pub fn wait_while<'a, T, F>( &self, mut guard: MutexGuard<'a, T>, mut condition: F, ) -> MutexGuard<'a, T> where F: FnMut(&mut T) -> bool + Unconditional + Drop,` [contract]
- `pub fn listen(&self) -> Listener<'_>`
- `pub fn notify_one(&self)`
- `pub fn notify_all(&self)`
- `pub(crate) fn word(&mut self) -> &mut u32 panics_only_if`
- `pub struct Listener<'a>`
- `impl Listener<'_>`
- `pub fn wait(self) panics_only_if`
- `impl Debug for Condvar`

### std/src/sync/mutex/object.rt
- `pub struct RefMutex<'a, D>(RefTail<'a, D, Mutex<D>>)`
- `impl<D> Copy for RefMutex<'_, D>`
- `impl<D> Clone for RefMutex<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RefMutex<'b, D>`
- `unsafe impl<'a, #[may_dangle] D> LendCell<'a, D> for Mutex<D>`
- `impl<'a, T, D: DynDrop> FromSized<&'a Mutex<T>> for RefMutex<'a, D>`
- `impl<'a, D> RefMutex<'a, D>`
- `pub fn lock(self) -> MutexGuardDyn<'a, D> panics_only_if`
- `pub fn try_lock(self) -> Result<MutexGuardDyn<'a, D>, TryLockError>`
- `pub struct MutexGuardDyn<'b, D>`
- `unsafe impl<'b, D> Owns for MutexGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for MutexGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsizedMut<'a> for MutexGuardDyn<'b, D>`
- `impl<D> Drop for MutexGuardDyn<'_, D>`

### std/src/sync/mutex.rt
- `pub use condvar::`
- `pub use object::`
- `pub struct Mutex<T, L = Unleveled>`
- `unsafe impl<T, L> Owns for Mutex<T, L>`
- `pub enum Unleveled`
- `pub enum Leveled`
- `unsafe impl<level l> Owns for Leveled logic l`
- `unsafe impl Send for Leveled`
- `unsafe impl Sync for Leveled`
- `unsafe impl<T: Send, L: Send + Sync> Sync for Mutex<T, L>`
- `unsafe impl<T: Send, L: Send> Send for Mutex<T, L>`
- `impl<T, L> Mutex<T, L>`
- `pub fn into_inner(self) -> T`
- `impl<T> Mutex<T>`
- `pub const fn new(value: T) -> Mutex<T>`
- `pub fn lock(&self) -> MutexGuard<'_, T> panics_only_if` [contract]
- `pub(crate) fn relock(&self) -> MutexGuard<'_, T> panics_only_if` [contract]
- `pub(crate) fn exchange(&self, value: T) -> T`
- `impl<T> Mutex<T, Leveled>`
- `pub const fn with_level(value: T) -> Mutex<T, Leveled> ghost level:`
- `pub fn lock(&self) -> MutexGuard<'_, T> spec`
- `unsafe impl<#[may_dangle] T: Drop, L> Drop for Mutex<T, L>`
- `impl<T: Default> Default for Mutex<T>`
- `impl<T> From<T> for Mutex<T>`
- `impl<T, L> Debug for Mutex<T, L>`
- `pub struct MutexGuard<'a, T>`
- `unsafe impl<'a, T> Owns for MutexGuard<'a, T>`
- `unsafe impl<T: Sync> Sync for MutexGuard<'_, T>`
- `impl<T> MutexGuard<'_, T>`
- `pub fn unlock(self) spec`
- `impl<T> Drop for MutexGuard<'_, T>`
- `impl<T> Deref for MutexGuard<'_, T>`
- `impl<T> DerefMut for MutexGuard<'_, T>`

### std/src/sync/once.rt
- `pub struct Once`
- `impl Once`
- `pub const fn new() -> Once`
- `pub fn is_completed(&self) -> bool`
- `pub fn call_once<F: FnOnce() + Unconditional + Drop>(&self, work: F) panics_only_if`
- `impl Debug for Once`

### std/src/sync/once_lock.rt
- `pub struct OnceLock<T>`
- `impl<T> OnceLock<T>`
- `pub const fn new() -> OnceLock<T>`
- `pub fn set(&self, value: T) -> Result<(), T> panics_only_if` [contract]
- `pub fn get_mut(&mut self) -> Option<&mut T>`
- `pub fn into_inner(self) -> Option<T>`
- `pub fn take(&mut self) -> Option<T>`
- `impl<T> OnceLock<T>`
- `pub fn get(&self) -> Option<&T>`
- `pub fn get_or_init<F: FnOnce() -> T + Unconditional + Drop>(&self, init: F) -> &T panics_only_if`
- `pub fn wait(&self) -> &T panics_only_if`
- `impl<T> Default for OnceLock<T>`
- `impl<T: Drop> From<T> for OnceLock<T>`
- `impl<T: Clone + Drop> Clone for OnceLock<T>`
- `impl<T: Debug> Debug for OnceLock<T>`

### std/src/sync/promise.rt
- `pub struct Brand<B>(PhantomData<*mut B>)`
- `unsafe impl<B> Owns for Brand<B>`
- `impl<B> Brand<B>`
- `pub fn with_level(self) -> Brand<B> ghost level:`
- `pub trait Branded<R>`
- `pub fn with_brand<R, W: Branded<R>>(work: W) -> R` [contract]
- `impl Condvar`
- `pub fn promise<'a, B>(&'a mut self, brand: Brand<B>) -> (Promise<'a, B>, Waiter<'a, B>, Flag<B>) spec`
- `pub struct Promise<'a, B>`
- `unsafe impl<'a, B> Owns for Promise<'a, B>`
- `unsafe impl<B> Send for Promise<'_, B>`
- `impl<B> Promise<'_, B>`
- `pub fn notify_all(self, flag: &mut Flag<B>) spec`
- `impl<B: 'static> Promise<'static, B>`
- `pub fn spawn<level l, F>(self, work: F) where Self: Send, F: FnOnce(Self) + OnAccount + Send + 'static, logic l spec`
- `pub struct Flag<B>`
- `unsafe impl<B> Owns for Flag<B>`
- `unsafe impl<B> Send for Flag<B>`
- `impl<B> Drop for Flag<B>`
- `pub struct Waiter<'a, B>`
- `unsafe impl<'a, B> Owns for Waiter<'a, B>`
- `unsafe impl<B> Send for Waiter<'_, B>`
- `impl<B> Drop for Waiter<'_, B>`
- `impl<B> Waiter<'_, B>`
- `pub fn split(self) -> (Self, Self) panics_only_if` [contract]
- `pub fn finds_set(&mut self, flag: &mut Flag<B>) -> bool panics_only_if` [contract]
- `pub fn sleep(&mut self) total_if` [contract]
- `pub fn wait<'m, T>( &mut self, mutex: &'m Mutex<T, Leveled>, guard: MutexGuard<'m, T>, ) -> MutexGuard<'m, T> spec`

### std/src/sync/rw_lock/guards.rt
- `pub(super) const LESS_READER: u32 = !READER + 1`
- `pub(super) const LESS_WRITER: u32 = !WRITER + 1`
- `pub struct RwLockReadGuard<'a, T>`
- `unsafe impl<'a, T> Owns for RwLockReadGuard<'a, T>`
- `unsafe impl<T: Sync> Sync for RwLockReadGuard<'_, T>`
- `impl<T> Drop for RwLockReadGuard<'_, T>`
- `impl<T> Deref for RwLockReadGuard<'_, T>`
- `pub struct RwLockWriteGuard<'a, T>`
- `unsafe impl<'a, T> Owns for RwLockWriteGuard<'a, T>`
- `unsafe impl<T: Sync> Sync for RwLockWriteGuard<'_, T>`
- `impl<'a, T> RwLockWriteGuard<'a, T>`
- `pub fn downgrade(this: RwLockWriteGuard<'a, T>) -> RwLockReadGuard<'a, T>` [contract]
- `impl<T> Drop for RwLockWriteGuard<'_, T>`
- `impl<T> Deref for RwLockWriteGuard<'_, T>`
- `impl<T> DerefMut for RwLockWriteGuard<'_, T>`

### std/src/sync/rw_lock/object.rt
- `pub struct RefRwLock<'a, D>(RefTail<'a, D, RwLock<D>>)`
- `impl<D> Copy for RefRwLock<'_, D>`
- `impl<D> Clone for RefRwLock<'_, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RefRwLock<'b, D>`
- `unsafe impl<'a, #[may_dangle] D> LendCell<'a, D> for RwLock<D>`
- `impl<'a, T, D: DynDrop> FromSized<&'a RwLock<T>> for RefRwLock<'a, D>`
- `impl<'a, D> RefRwLock<'a, D>`
- `pub fn read(self) -> RwLockReadGuardDyn<'a, D> panics_only_if`
- `pub fn try_read(self) -> Result<RwLockReadGuardDyn<'a, D>, TryLockError>`
- `pub fn write(self) -> RwLockWriteGuardDyn<'a, D> panics_only_if`
- `pub fn try_write(self) -> Result<RwLockWriteGuardDyn<'a, D>, TryLockError>`
- `pub struct RwLockReadGuardDyn<'b, D>`
- `unsafe impl<'b, D> Owns for RwLockReadGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RwLockReadGuardDyn<'b, D>`
- `impl<D> Drop for RwLockReadGuardDyn<'_, D>`
- `pub struct RwLockWriteGuardDyn<'b, D>`
- `unsafe impl<'b, D> Owns for RwLockWriteGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsized<'a> for RwLockWriteGuardDyn<'b, D>`
- `impl<'a, 'b: 'a, D> DerefUnsizedMut<'a> for RwLockWriteGuardDyn<'b, D>`
- `impl<D> Drop for RwLockWriteGuardDyn<'_, D>`

### std/src/sync/rw_lock.rt
- `pub use guards::`
- `pub use object::`
- `pub struct RwLock<T, L = Unleveled>`
- `unsafe impl<T, L> Owns for RwLock<T, L>`
- `unsafe impl<T: Send + Sync, L: Send + Sync> Sync for RwLock<T, L>`
- `unsafe impl<T: Send, L: Send> Send for RwLock<T, L>`
- `impl<T, L> RwLock<T, L>`
- `pub fn into_inner(self) -> T`
- `pub fn get_mut(&mut self) -> &mut T`
- `impl<T> RwLock<T>`
- `pub const fn new(value: T) -> RwLock<T>`
- `pub fn read(&self) -> RwLockReadGuard<'_, T> panics_only_if` [contract]
- `pub fn write(&self) -> RwLockWriteGuard<'_, T> panics_only_if` [contract]
- `pub fn try_read(&self) -> Result<RwLockReadGuard<'_, T>, TryLockError>`
- `pub fn try_write(&self) -> Result<RwLockWriteGuard<'_, T>, TryLockError>`
- `impl<T> RwLock<T, Leveled>`
- `pub const fn with_level(value: T) -> RwLock<T, Leveled> ghost level:`
- `pub fn read(&self) -> RwLockReadGuard<'_, T> spec`
- `pub fn write(&self) -> RwLockWriteGuard<'_, T> spec`
- `unsafe impl<#[may_dangle] T: Drop, L> Drop for RwLock<T, L>`
- `impl<T: Default> Default for RwLock<T>`
- `impl<T> From<T> for RwLock<T>`
- `impl<T: Debug> Debug for RwLock<T>`
- `pub enum TryLockError`
- `impl Error for TryLockError`
- `impl Display for TryLockError`

### std/src/sync/tails.rt
- `impl<T, D: DynDrop> FromSizedCell<Mutex<T>> for Mutex<D>`
- `impl<T, D: DynDrop> FromSizedCell<RwLock<T>> for RwLock<D>`

### std/src/sync.rt
- `pub(crate) mod futex`
- `pub mod promise`
- `pub use arc::`
- `pub use crate::shared::`
- `pub use barrier::`
- `pub use core::sync::`
- `pub use crate::shared::`
- `pub(crate) use arc::`
- `pub(crate) use arc::`
- `pub use keyed_mutex::KeyedMutex`
- `pub use lazy_lock::LazyLock`
- `pub use mutex::`
- `pub use once::Once`
- `pub use once_lock::OnceLock`
- `pub use rw_lock::`

### std/src/task/raw.rt
- `pub struct RawWakerVTable`
- `impl RawWakerVTable`
- `pub const fn new( clone: unsafe fn(*const ()) -> RawWaker, wake: unsafe fn(*const ()), wake_by_ref: unsafe fn(*const ()), drop: unsafe fn(*const ()), ) -> RawWakerVTable where unsafe fn(*const ()) -> RawWaker: Unconditional, unsafe fn(*const ()): Unconditional,`
- `pub struct RawWaker`
- `impl RawWaker`
- `pub const fn new(data: *const (), vtable: &'static RawWakerVTable) -> RawWaker`
- `impl Debug for RawWakerVTable`
- `impl Debug for RawWaker`
- `pub trait FromRawWaker`
- `impl FromRawWaker for Waker`
- `unsafe impl Send for Boxed`
- `unsafe impl Sync for Boxed`
- `impl Task for Boxed`
- `impl Drop for Boxed`

### std/src/task.rt
- `pub use core::task::`
- `pub use raw::`
- `pub trait Wake`
- `impl<W: Wake + Drop + Send + Sync + 'static> From<Arc<W>> for Waker`
- `impl<W: Wake + Drop + Send + Sync + 'static> Task for Shared<W>`

### std/src/third_party/digits/decimal.rt
- `pub(crate) const ROOM: usize = 48`
- `pub(crate) fn spell(buffer: &mut [u8`
- `pub(crate) fn put_four(buffer: &mut [u8`

### std/src/third_party/digits.rt
- `pub(crate) mod decimal`

### std/src/third_party/equivalent/traits.rt
- `pub trait LooseEquivalent<K>: Copy + LooseHash`
- `pub trait LooseComparable<K>: Copy`
- `impl<T: LooseHash + LooseEq, K: Borrow<T>> LooseEquivalent<K> for &T`
- `impl<T: LooseOrd, K: Borrow<T>> LooseComparable<K> for &T`

### std/src/third_party/equivalent.rt
- `pub(crate) mod traits`

### std/src/third_party/llvm_libc/error_texts.rt
- `pub(crate) const UNKNOWN_ERROR: &str = "Unknown error"`
- `pub(crate) fn error_text(code: i32) -> Option<&'static str>`
- macro `failed_print_text!`
- `pub(crate) use failed_print_text`

### std/src/third_party/llvm_libc.rt
- `pub(crate) mod error_texts`

### std/src/third_party/parker/token.rt
- `pub(crate) struct Token(AtomicU32)`
- `impl Token`
- `pub(crate) fn new() -> Token`
- `pub(crate) fn unpark(&self)`
- `pub(crate) fn park(&self) panics_only_if`
- `pub(crate) fn park_timeout(&self, timeout: Duration)`

### std/src/third_party/parker.rt
- `pub(crate) mod token`

### std/src/third_party.rt
- `pub(crate) mod digits`
- `pub(crate) mod equivalent`
- `pub(crate) mod llvm_libc`
- `pub(crate) mod parker`

### std/src/thread/builder.rt
- `pub struct Builder`
- `impl Builder`
- `pub fn new() -> Builder`
- `pub fn name(self, _name: String) -> Builder`
- `pub fn stack_size(self, size: usize) -> Builder`
- `pub fn spawn<level l, F, T>(self, work: F) -> io::Result<JoinHandle<T>> where F: FnOnce() -> T + Send + Drop + 'static, T: Drop + Send + 'static, logic l specs.thread.promising (λ ends it. result-source.decode ends result-model ≡ Ok it) λ ends model. Lift` [contract]
- `pub fn spawn_scoped<'env, level l, F, T>( self, scope: &Scope<'env>, work: F, ) -> io::Result<ScopedJoinHandle<'env, T>> where F: FnOnce() -> T + Send + Drop + 'env, T: Send + Drop + 'env, logic l specs.thread.promising (λ ends it. result-source.decode ends result-model ≡ Ok it) λ ends model. Lift` [contract]
- `pub(super) fn or_error<H, F: Drop>(started: Result<H, F>) -> io::Result<H> panics_only_if` [contract]

### std/src/thread/current.rt
- `pub struct Thread(Arc<State>)`
- `pub struct ThreadId(usize)`
- `impl Thread`
- `pub(crate) fn new(name: Option<String>) -> Thread`
- `pub fn id(&self) -> ThreadId`
- `pub fn name(&self) -> Option<&str>`
- `pub fn unpark(&self)`
- `pub(crate) fn enter(self)`
- `impl Debug for Thread`
- `pub fn current() -> Thread`
- `pub fn park() panics_only_if`
- `pub fn park_timeout(timeout: Duration)`

### std/src/thread/ending.rt
- `pub(crate) struct Ending(ManuallyDrop<Held<()>>)`
- `impl Ending`
- `pub(crate) fn of(handle: JoinHandle<()>) -> Ending`
- `pub(super) fn of_scoped(handle: ScopedJoinHandle<'_, ()>) -> Ending`
- `pub(crate) fn wait(&mut self)`
- `impl Drop for Ending`

### std/src/thread/local_key.rt
- `pub use access::`
- macro `thread_local!`
- `impl $crate::thread::local_key::Declaration<$type> for $name::__LocalKey`
- `pub type Flag = bool`
- `pub trait Declaration<T>`
- `pub struct AccessError(())`
- `impl Debug for AccessError`
- `impl Display for AccessError`
- `impl Error for AccessError`
- `pub struct LocalKey<T, D>(pub PhantomData<(T, D)>)`
- `impl<T, D> Copy for LocalKey<T, D>`
- `impl<T, D> Clone for LocalKey<T, D>`
- `impl<T: Drop, D: Declaration<T>> LocalKey<T, D>`
- `pub const fn new() -> Self`
- `pub fn with<F: FnOnce(&T) -> R + Unconditional, R>(&self, borrower: F) -> R`
- `pub fn try_with<F: FnOnce(&T) -> R + Unconditional + Drop, R>( &self, borrower: F, ) -> Result<R, AccessError>`
- `impl<T: Drop, D: Declaration<Cell<T>>> LocalKey<Cell<T>, D>`
- `pub fn get(&self) -> T where T: Copy,`
- `pub fn set(&self, value: T)`
- `pub fn replace(&self, value: T) -> T`
- `pub fn take(&self) -> T where T: Default,`
- `impl<T: Drop, D: Declaration<RefCell<T>>> LocalKey<RefCell<T>, D>`
- `pub fn with_borrow<F: FnOnce(&T) -> R + Unconditional, R>(&self, borrower: F) -> R`
- `pub fn with_borrow_mut<F: FnOnce(&mut T) -> R + Unconditional, R>(&self, borrower: F) -> R`
- `pub fn set(&self, value: T)`
- `pub fn replace(&self, value: T) -> T`
- `pub fn take(&self) -> T where T: Default,`

### std/src/thread/orphans.rt
- `pub(super) struct Claim<T>`
- `impl<T> Drop for Claim<T>`
- `pub(super) struct Claims<T>`
- `pub(super) fn claims<T>() -> Claims<T>`
- `pub(super) fn scoped_claims<T>(is_early: bool) -> Claims<T>`
- `impl Claim<()>`
- `pub(super) fn none() -> Claim<()>`
- `impl<T> Claim<T>`
- `pub(super) fn give_up(self) -> Left<T>`
- `pub(super) fn is_last(&self) -> bool`
- `pub(super) fn next(self) -> Next<T>`
- `pub(super) enum Next<T>`
- `pub(super) enum Owed<T>`
- `pub(super) fn settle<T: Drop>(owed: Owed<T>) panics_only_if`
- `pub(super) enum Left<T>`
- `pub(super) fn reap<T: Drop + 'static>(joiner: Joiner<T>) total_if`
- `pub(super) struct Held<T>`
- `impl<T> Held<T>`
- `pub(super) fn into_joiner(mut self) -> Joiner<T>` [contract]
- `pub(super) fn release(&mut self) -> Claim<T>`
- `impl<T: Drop> Drop for Held<T>`

### std/src/thread/parallelism.rt
- `pub fn available_parallelism() -> io::Result<NonZero<usize>> always io`

### std/src/thread/scoped/deferred.rt
- `pub struct Deferred`
- `unsafe impl Owns for Deferred`
- `unsafe impl Send for Deferred`
- `impl Deferred`
- `pub fn run(self) panics_only_if`
- `impl Drop for Deferred`
- `pub(super) fn prepare<'env, F>(scope: &Scope<'env>, work: F) -> Deferred where F: FnOnce() + Send + 'env, ghost may_panic:`

### std/src/thread/scoped/handle.rt
- `pub struct ScopedJoinHandle<'env, T>`
- `impl<'env, T> Model for ScopedJoinHandle<'env, T>`
- `impl<'env, T: Drop> ScopedJoinHandle<'env, T>`
- `pub fn is_finished(&self) -> bool`
- `pub fn join(self) -> T panics_only_if` [contract]
- `pub(in crate::thread) fn into_held(self) -> Held<T>`
- `pub(super) fn started<F>(child: Joiner<T>, claim: Claim<T>) -> Result<Self, F> panics_only_if` [contract]
- `pub(super) fn refused<F>(work: F, _mine: Claim<T>, _theirs: Claim<T>) -> Result<Self, F> panics_only_if` [contract]
- `impl<'env, T: Drop> Drop for ScopedJoinHandle<'env, T>`

### std/src/thread/scoped.rt
- `pub use deferred::Deferred`
- `pub use handle::ScopedJoinHandle`
- `pub fn scope<'env, F, T>(work: F) -> T where F: FnOnce(&Scope<'env>) -> T, panics_only_if` [contract]
- `pub struct Scope<'env>`
- `unsafe impl<'env> Owns for Scope<'env>`
- `unsafe impl Sync for Scope<'_>`
- `impl<'env> Scope<'env>`
- `pub fn spawn<level l, F, T>(&self, work: F) -> ScopedJoinHandle<'env, T> where F: FnOnce() -> T + Send + 'env, T: Send + Drop + 'env, logic l specs.thread.promising (λ ends it. result-source.decode ends result-model ≡ it) λ ends model. Lift` [contract]
- `pub fn spawn_with_stack<level l, F, T>( &self, stack_size: usize, work: F, ) -> ScopedJoinHandle<'env, T> where F: FnOnce() -> T + Send + 'env, T: Send + Drop + 'env, logic l specs.thread.promising (λ ends it. result-source.decode ends result-model ≡ it) λ ends model. Lift` [contract]
- `pub(crate) fn spawn_to_end<F>(&self, work: F) -> Ending where F: FnOnce() + Unconditional + Send + 'env,`
- `pub(crate) fn try_spawn_to_end<F>(&self, stack_size: usize, work: F) -> io::Result<Ending> where F: FnOnce() + Unconditional + Send + Drop + 'env,`
- `pub fn defer<F>(&self, work: F) -> io::Result<Deferred> where F: FnOnce() + Send + 'env,` [contract]
- `pub fn defer_without_panics<F>(&self, work: F) -> Deferred where F: FnOnce() + Send + 'env, panics_only_if` [contract]
- `pub(super) fn try_start<level l, F, T>( &self, is_early: bool, stack_size: usize, work: F, ) -> Result<ScopedJoinHandle<'env, T>, F> where F: FnOnce() -> T + Send + 'env, T: Send + Drop + 'env, logic l specs.thread.promising (λ ends it. result-source.decode ends result-model ≡ Ok it) λ ends model. Lift` [contract]
- `pub(crate) unsafe fn wait_for_all(running: *mut u32) ghost pool:`

### std/src/thread/sleeping.rt
- `pub fn sleep(duration: Duration)`
- `pub fn try_sleep(duration: Duration) -> io::Result<()>`

### std/src/thread.rt
- `pub mod local_key`
- `pub use builder::Builder`
- `pub use current::`
- `pub(crate) use ending::Ending`
- `pub use local_key::`
- `pub use parallelism::available_parallelism`
- `pub use scoped::`
- `pub(crate) use scoped::wait_for_all`
- `pub use sleeping::`
- `pub use os::thread_local`
- `pub fn panicking() -> bool`
- `pub fn yield_now()`
- `pub fn join<A, B, First, Second>(first: First, second: Second) -> (A, B) where A: Send, First: FnOnce() -> A + Send, Second: FnOnce() -> B, total_if` [contract]
- `pub fn join_with_stack<A, B, First, Second>( stack_size: usize, first: First, second: Second, ) -> (A, B) where A: Send, First: FnOnce() -> A + Send, Second: FnOnce() -> B, total_if` [contract]
- `pub fn spawn<level l, T, F>(work: F) -> JoinHandle<T> where F: FnOnce() -> T + Send + 'static, T: Drop + Send + 'static, logic l specs.thread.promises (specs.thread.handle_of result-model) λ ends model. Lift` [contract]
- `pub fn spawn_with_stack<level l, T, F>( stack_size: usize, work: F, ) -> JoinHandle<T> where F: FnOnce() -> T + Send + 'static, T: Drop + Send + 'static, logic l specs.thread.promises (specs.thread.handle_of result-model) λ ends model. Lift` [contract]
- `pub fn spawn_detached<F: FnOnce() + Send + 'static>(work: F) total_if` [contract]
- `pub fn spawn_detached_with_stack<F: FnOnce() + Send + 'static>(stack_size: usize, work: F) total_if` [contract]
- `pub fn spawn_endless<F: FnOnce() + Send + 'static>(work: F) spec`
- `pub(crate) fn note_spawn()`
- `pub(crate) fn make_room()`
- `pub(crate) fn has_spawned() -> bool`
- `pub(crate) struct Errand<A, F>`
- `pub(crate) unsafe fn run_owing<A, F: FnOnce(A) + OnAccount>(job: *mut Errand<A, F>) spec rows`
- `pub struct JoinHandle<T>(Held<T>)`
- `unsafe impl<T> Owns for JoinHandle<T>`
- `unsafe impl<T: Send> Send for JoinHandle<T>`
- `unsafe impl<T: Send> Sync for JoinHandle<T>`
- `impl<T> JoinHandle<T>`
- `pub fn join(self) -> T total_if`
- `impl<T: Drop> Drop for JoinHandle<T>`
- `unsafe impl<T> Owns for Joiner<T>`
- `unsafe impl<T: Send> Send for Joiner<T>`
- `unsafe impl<T: Send> Sync for Joiner<T>`
- `impl<T> Joiner<T>`
- `impl<T> Drop for Joiner<T>`
- `impl<T> Copy for Child<T>`
- `impl<T> Clone for Child<T>`

### std/src/time/clock.rt
- `pub(super) struct Reading`
- `impl Reading`
- `pub(super) const ZERO: Reading = Reading`
- `pub(super) fn new(secs: i64, nanos: u64) -> Reading`
- `pub(super) fn parts(self) -> (i64, u32)`
- `pub(super) fn since(self, earlier: Reading) -> Option<Duration>` [contract]
- `pub(super) fn checked_add(self, duration: Duration) -> Option<Reading>` [contract]
- `pub(super) fn checked_sub(self, duration: Duration) -> Option<Reading>` [contract]
- `pub(super) fn now(is_monotonic: bool) -> Reading always io`
- `pub(super) fn try_monotonic() -> io::Result<Reading>`
- `pub(super) fn try_realtime() -> io::Result<Reading> always io`
- `pub(super) fn debug(self, name: &str, f: &mut Formatter<'_>) -> fmt::Result`
- `pub(crate) fn encoded(secs: u64, fraction: u32) -> [u8`

### std/src/time/instant.rt
- `pub struct Instant(Reading)`
- `impl Instant`
- `pub fn now() -> Instant always io`
- `pub fn try_now() -> io::Result<Instant>`
- `pub fn elapsed(&self) -> Duration always io`
- `pub fn duration_since(&self, earlier: Instant) -> Duration` [contract]
- `pub fn saturating_duration_since(&self, earlier: Instant) -> Duration` [contract]
- `pub fn checked_duration_since(&self, earlier: Instant) -> Option<Duration>` [contract]
- `pub fn checked_add(&self, duration: Duration) -> Option<Instant>` [contract]
- `pub fn checked_sub(&self, duration: Duration) -> Option<Instant>` [contract]
- `impl Add<Duration> for Instant`
- `impl AddAssign<Duration> for Instant`
- `impl Sub<Duration> for Instant`
- `impl SubAssign<Duration> for Instant`
- `impl Sub for Instant`
- `impl Debug for Instant`

### std/src/time/system.rt
- `pub const UNIX_EPOCH: SystemTime = SystemTime(Reading::ZERO)`
- `pub struct SystemTime(Reading)`
- `impl SystemTime`
- `pub const UNIX_EPOCH: SystemTime = UNIX_EPOCH`
- `pub(crate) fn from_unix(secs: i64, nanos: u64) -> SystemTime`
- `pub(crate) fn to_unix(self) -> (i64, u32)`
- `pub fn now() -> SystemTime always io`
- `pub fn elapsed(&self) -> Result<Duration, SystemTimeError> always io`
- `pub fn try_elapsed(&self) -> io::Result<Duration> always io`
- `pub fn duration_since(&self, earlier: SystemTime) -> Result<Duration, SystemTimeError>` [contract]
- `pub fn checked_add(&self, duration: Duration) -> Option<SystemTime>` [contract]
- `pub fn checked_sub(&self, duration: Duration) -> Option<SystemTime>` [contract]
- `impl Add<Duration> for SystemTime`
- `impl AddAssign<Duration> for SystemTime`
- `impl Sub<Duration> for SystemTime`
- `impl SubAssign<Duration> for SystemTime`
- `impl Debug for SystemTime`
- `pub struct SystemTimeError(Duration)`
- `impl SystemTimeError`
- `pub fn duration(&self) -> Duration` [contract]
- `impl Debug for SystemTimeError`
- `impl Display for SystemTimeError`
- `impl Error for SystemTimeError`

### std/src/time.rt
- `pub use core::time::`
- `pub(crate) use clock::encoded`
- `pub use instant::Instant`
- `pub use system::`

### std/src/vec/reusing.rt
- `pub fn from_zero<T: Literal>(value: T, len: usize) -> Vec<T>` [contract]
- `impl Literal for RefCStr<'_>`
- `pub trait ExtendZeroed`
- `impl<T: Zeroable + Copy> ExtendZeroed for Vec<T>`

### std/src/vec.rt
- `pub use ::alloc::vec::*`
- `pub use reusing::`
- `impl From<String> for Vec<u8>`
- macro `vec!`
- `impl<T: Debug> Debug for Drain<'_, T>`
- `impl<T: Debug, A: Allocator> Debug for IntoIter<T, A>`

## Compiler built-in macros

Handled by the expander itself (compiler/syntax/expand), in addition to the library's `macro_rules!`:

`builtin!`, `cfg!`, `check_format!`, `column!`, `compile_error!`, `concat!`, `derive_debug!`, `env!`, `file!`, `format_args!`, `format_args_nl!`, `format_value!`, `if_debug_assertions!`, `include_str!`, `line!`, `module_path!`, `option_env!`, `pin!`, `print!`, `print_nl!`, `stringify!`, `with_io_tests!`, `with_tests!`

Notes from the expander source: `include_str!` reads a UTF-8 file inside the crate's own folder and cannot take its path from another macro; `env!`/`option_env!` read `crate_env` from BUILD.bazel.

