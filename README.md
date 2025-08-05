# X Lang

## Variables
```
// type inferred as i32
let x = 5

// explicit type
let x: u32 = 5

// mutabililty
x = 6  // error
let mut y = 7
y = 8  // okay
```

## Functions
```
fn add (a: i32, b: i32) -> i32 {
  return a + b
}

let x = add(4, 2)

---- ALT ----
// since add takes an i32 as its first arg, we can use some syntax sugar:

let x = 4.add(3)
------------

// function return value _must_ be assigned
// assign to `_` to ignore
_ = add(4, 2)
```

## Structs
```
struct Vec2 {
  x: i32,
  y: i32,
}

impl Vec2 {
  fn add (mut self: &Vec2, other: Vec2) {
    self.x += other.x
    self.y += other.y
  }
}

---- ALT ----
// Just get rid of the "impl" block all together
// Any function that takes a struct as its first argument can call that function
// on an instance of the struct -- basically just syntax sugar that let's you feel
// like you can "extend" any struct with functionality of your own design -- given
// it doesn't conflict with other functions already defined.

fn add (mut self: *Vec2, other: Vec2) {
  self.y += other.y
  self.x += other.x
}
-------------

let mut pos = Vec2 { x: 4, y: 2 }
let other = Vec2 { x: 5, y: 6 }
pos.add(other)
```

## Enums (Basic)
```
enum Status {
  Ok, // does not equal 0 - this is just a tag
  NotFound,
}

let s = Status.Ok;
match s {
  .Ok => std.debug("everything is ok"),
  .NotFound => {
    // do some stuff...
  }
}
```

## Enums (Advance)
```
enum Event {
  Quit,
  Info { message: str },
}

let ev = Event.Info { message: "hello" }
match ev {
  .Quit => { /* exit */ },
  .Info => std.debug(ev.message),
}

if (ev == .Info) {
  std.debug(ev.message)
}
```

## Enums (Const)
```
enum Color {
  Red = 0xff0000,
  Green = 0x00ff00,
  Blue = 0x0000ff,
}

let mut x = Color.Red & Color.Green

let c = Color.Red;
match c {
  Color.Red => {
    x = x & c
  }
  Color.Green, Color.Blue => {
    x = x | c
  }
}
```

## Arrays
```
let nums: [3]const i32 = [1, 3, 1]
```

## Maps
```
let map: { str -> i32 } = {
  "knight": 1,
  "rook": 3,
  "king": 1,
}
```

## If-Else
```
let x = 5
if x > 4 {
  std.debug("{x} is greater than 4")
} else if x > 3 {
  std.debug("{x} is greater than 3")
} else {
  std.debug("x is {x}")
}

---- ALTS ----
x > 4 ? std.debug("it's four")

std.debug("it's four") if x > 4 else std.debug("it's not four");

std.debug("it's four") if x > 4
```

## Match
```
match 6 {
  1 => std.debug("four"),
  2...5 => std.debug("two to five"),
  6..10 => std.debug("six to nine"),
  11, 22 => std.debug("11 or 22"),
  42, 67...69 => std.debug("42 or 67 to 69");
}
```

## For-Loops
```
// array
let nums = [1, 2, 5, 6]
for x in nums {
  std.debug("{x}")
}
for x, i in nums {
  std.debug("nums[{i}] = {x}")
}

// map
let map = {
  "knight": 1,
  "rook": 3,
  "king": 1,
}
for k, v in map {
  std.debug("{k} = {v}")
}

// range
for x in 1...4 {
  std.debug("{x}")
}
```

## While-Loops
```
fn findRook (arr: []str) -> str? {
  let i = 0;
  while i < 10 and arr.length < i {
    if arr[i] == "rook" { return "rook" }
  }
  return null
}
```

## Arrays
```
let array = [1, 2, 3, 4]
```

# Practice

```
mod rl = import("raylib")

let gpName: char* = rl.GetGamepadName(5);

let points = [/* ... */];
rl.DrawTriangleFan(points, 3, rl.COLOR.)
```
