# Learning Rust with the kit

A hands-on course in the kit's own toolchain: you write real code from the
first lesson, the editor and bacon tell you what's wrong, and each lesson adds
one piece to a small program you can actually use, **`liczby`**. It reads a
birth date and prints its life path number and the personal day numbers for
the coming week.

- **Time:** 12 lessons of 20–40 minutes. One a day works well, and
  `gnc-breaks` will remind you to rest the hand.
- **You need:** `gnc-rust install` done ([rust.md](rust.md)), and one editor:
  LazyVim (`nvim`), Helix (`hx`) or Fresh. The lessons work the same in all three.
- **Stuck?** The finished program is at the end of this page
  ([Appendix: the finished code](#appendix-the-finished-code)).

The numerology rules here (master numbers 11, 22 and 33; day, month and year
reduced separately) are one common way to count. If you count differently,
change the code. The tests are where you write your rules down.

---

## Lesson 0: the workspace

```
cd ~/git
cargo new liczby      # a project: Cargo.toml + src/main.rs
cd liczby
gnc-rust here         # bacon opens in the column to the right
nvim src/main.rs      # or: hx src/main.rs / fresh src/main.rs
```

You now have two columns on workspace `code`: the editor and bacon.
**Mod + e / d** moves between them. Leave bacon running the whole course.
Every time you save, it rebuilds and shows the errors, worst first.

### The loop you'll use all the time

| In bacon | Does |
|---|---|
| F6 | `cargo check`: does it compile? (fastest) |
| F7 | `cargo clippy`: compiles, plus advice on better Rust |
| F8 | run the tests |
| F9 | run the program |
| `h` / `t` | scroll down / up through the messages |

| In the editor | LazyVim | Helix |
|---|---|---|
| explain the thing under the cursor | `K` | `Space k` |
| go to its definition | `g d` | `g d` |
| next / previous error | `] d` / `[ d` | `] d` / `[ d` |
| fix it for me (code actions) | `Space c a` | `Space a` |
| rename everywhere | `Space c r` | `Space r` |
| all errors in a list | `Space x x` | `Space d` |

In Fresh, all of these are in the command palette (Ctrl+P). Type "definition",
"rename", "code action" and so on.

**Exercise.** Save `src/main.rs` without changes and watch bacon go green.
Press F9: it prints `Hello, world!`.

---

## Lesson 1: values, `let` and `mut`

Replace `main.rs` with:

```rust
fn main() {
    let year = 1995;
    let total = 0;
    total = total + year;
    println!("{total}");
}
```

Save. bacon shows **`error[E0384]: cannot assign twice to immutable variable`**.
In Rust a value can't change unless you say so. Change it to
`let mut total = 0;`, save, and the error is gone.

Learn to read the compiler's messages. They point to the exact spot and
usually say how to fix it. With the cursor on the error, the code action key
(LazyVim `Space c a`, Helix `Space a`) often applies the fix for you.

- **Types:** `1995` is a number. Hover over `year` (`K` / `Space k`) and the
  editor shows `i32`. Write `let year: u32 = 1995;` to choose an unsigned
  number. That's what we'll use, because dates are never negative.
- **Shadowing:** `let year = year + 1;` makes a *new* `year`. That's allowed
  even without `mut`.

**Exercise.** Print `08.07.1995` with three variables: `day`, `month` and
`year`. Use `println!("{day:02}.{month:02}.{year}")`, where `:02` pads with a
zero.

---

## Lesson 2: functions, loops, and your first test

The sum of a number's digits is the basic step of numerology:

```rust
fn digit_sum(mut n: u32) -> u32 {
    let mut sum = 0;
    while n > 0 {
        sum += n % 10; // the last digit
        n /= 10;       // drop it
    }
    sum // no `;`: the last expression is the return value
}

fn main() {
    println!("{}", digit_sum(1995)); // 24
}
```

Now a test. Add this at the bottom of `main.rs`:

```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn digit_sum_adds_digits() {
        assert_eq!(digit_sum(1995), 24);
        assert_eq!(digit_sum(7), 7);
    }
}
```

Press **F8** in bacon: one test passed. Change `24` to `25`, save, and bacon
shows the failure with both values. Change it back.

**Exercise.** Write `fn reduce(n: u32) -> u32`. It keeps calling `digit_sum`
while the number is bigger than 9, so `reduce(39)` gives 3 (39 → 12 → 3).
Write its test first, watch it fail (F8), then make it pass.

---

## Lesson 3: `match`, and master numbers

`11`, `22` and `33` are not reduced. `match` and `matches!` check a value
against patterns:

```rust
fn is_master(n: u32) -> bool {
    matches!(n, 11 | 22 | 33)
}

fn reduce(mut n: u32, keep_masters: bool) -> u32 {
    while n > 9 && !(keep_masters && is_master(n)) {
        n = digit_sum(n);
    }
    n
}
```

`match` is the full form, and it must cover every case:

```rust
let kind = match n {
    11 | 22 | 33 => "master",
    1..=9 => "single",
    _ => "not reduced yet", // `_` = everything else
};
```

Delete the `_` line and save: bacon says the match is not *exhaustive*.
The compiler checks that you didn't forget a case.

**Exercise.** Add tests: `reduce(29, true) == 11` and `reduce(29, false) == 2`.

---

## Lesson 4: ownership and borrowing (the big one)

Every value has one *owner*. Passing a `String` to a function moves it there:

```rust
fn shout(text: String) -> String {
    text.to_uppercase()
}

fn main() {
    let name = String::from("ola");
    let loud = shout(name);
    println!("{name} {loud}");
}
```

bacon: **`error[E0382]: borrow of moved value: name`**. `name` moved into
`shout`, so `main` doesn't have it any more. There are two fixes. Try both:

1. **Lend it:** `fn shout(text: &str) -> String` and call `shout(&name)`.
   `&` means "look at it, don't take it". This is the usual fix.
2. **Copy it:** `shout(name.clone())`. Simple, but it makes a copy.

Rules of thumb:

- Functions that only read text take `&str`. Functions that keep it take `String`.
- Small values like `u32` and `bool` are copied, never moved. That's why
  `digit_sum(n)` never caused this.
- `&mut x` lends something to change. Only one `&mut` at a time.

Take your time with this lesson. Everything after it builds on it.

**Exercise.** Write `fn first_part(text: &str) -> &str`, which returns the
text before the first `.` (use `text.split('.').next()`). It returns a piece
of the text it was given without copying anything.

---

## Lesson 5: structs

From here on, the code goes into `src/lib.rs`. Create the file. Cargo builds
it as the *library* `liczby`, and `main.rs` uses it. Move `digit_sum`, `reduce`
and the tests there, and add `pub` before each `fn`. Then:

```rust
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Date {
    pub day: u32,
    pub month: u32,
    pub year: u32,
}

pub fn life_path(birth: Date) -> u32 {
    let sum = reduce(birth.day, true) + reduce(birth.month, true) + reduce(birth.year, true);
    reduce(sum, true)
}
```

In `main.rs`:

```rust
use liczby::{life_path, Date};

fn main() {
    let birth = Date { day: 8, month: 7, year: 1995 };
    println!("{birth:?}: life path {}", life_path(birth));
}
```

`derive` writes code for you: `Debug` lets you print with `{:?}`,
`PartialEq` lets you compare with `==` in tests, and `Copy` makes `Date` copy
like a number. Remove `Copy, Clone` and see what bacon says about `birth` in
`main`. It's lesson 4's error again.

**Exercise.** Test that `life_path` of 8.7.1995 is 3 (8 + 7 + 6 = 21 → 3).

---

## Lesson 6: `impl`, `Option` and `Result`

Methods go in an `impl` block. Reading a date can fail, so the function
returns `Result`, which is either `Ok(value)` or `Err(reason)`:

```rust
#[derive(Debug, PartialEq, Eq)]
pub enum ParseError {
    WrongShape,
    NotANumber(String),
    OutOfRange,
}

impl Date {
    pub fn parse(text: &str) -> Result<Date, ParseError> {
        let parts: Vec<&str> = text.trim().split('.').collect();
        if parts.len() != 3 {
            return Err(ParseError::WrongShape);
        }
        let number = |part: &str| {
            part.parse::<u32>()
                .map_err(|_| ParseError::NotANumber(part.to_string()))
        };
        let date = Date {
            day: number(parts[0])?,
            month: number(parts[1])?,
            year: number(parts[2])?,
        };
        if !(1..=31).contains(&date.day) || !(1..=12).contains(&date.month) {
            return Err(ParseError::OutOfRange);
        }
        Ok(date)
    }
}
```

There are three new things here:

- An **enum** whose variants carry data: `NotANumber(String)` remembers which
  part was wrong.
- **`?`**: "if this is an `Err`, return it right away; otherwise give me the
  value inside". It replaces most error-handling boilerplate.
- **`|part| …`** is a *closure*, a small function written inline.

`Option` is the same idea for "maybe nothing": `Some(x)` or `None`. Rust has
no `null`.

**Exercise.** Test all three errors: `"8-7-1995"`, `"08.xx.1995"` and
`"32.07.1995"`. Example: `assert_eq!(Date::parse("8-7-1995"), Err(ParseError::WrongShape));`

---

## Lesson 7: iterators and closures

Rewrite `digit_sum` as one chain of iterator steps:

```rust
pub fn digit_sum(n: u32) -> u32 {
    n.to_string()              // "1995"
        .chars()               // '1' '9' '9' '5'
        .filter_map(|c| c.to_digit(10)) // 1 9 9 5 (skips anything that isn't a digit)
        .sum()                 // 24
}
```

Press F8. The tests from lesson 2 still pass, which is exactly what they're
for. Hover over each step (`K` / `Space k`) to see what type flows through it.

Iterators are lazy: nothing happens until `.sum()`, `.collect()` or a `for`
loop asks for the values. Useful steps include `map`, `filter`, `take(7)`,
`enumerate`, `zip`, `rev`, `count` and `max`.

**Exercise.** Print the life path of every birthday in July 1995 with
`(1..=31).map(|day| Date { day, month: 7, year: 1995 })` and a `for` loop.
Then count how many are master numbers with `.filter(…).count()`.

---

## Lesson 8: traits

A trait is a set of methods that a type promises to have. `Display` decides
how `{}` prints a value:

```rust
use std::fmt;

impl fmt::Display for Date {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{:02}.{:02}.{}", self.day, self.month, self.year)
    }
}
```

Now `println!("{birth}")` prints `08.07.1995`, and `birth.to_string()` works
too. Implement `Display` for `ParseError` in the same way, with a `match` over
its three variants and a readable message for each. Then add
`impl std::error::Error for ParseError {}`. It's empty, because the trait
needs nothing more, but it lets `?` turn your error into a general one in the
next lesson.

**Exercise.** Test it: `assert_eq!(Date::parse("08.07.1995").unwrap().to_string(), "08.07.1995");`

---

## Lesson 9: a real command line program

```rust
use std::process::ExitCode;

use liczby::{life_path, Date};

fn main() -> ExitCode {
    let Some(arg) = std::env::args().nth(1) else {
        eprintln!("usage: liczby DD.MM.YYYY");
        return ExitCode::from(2);
    };
    match run(&arg) {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("liczby: {e}");
            ExitCode::FAILURE
        }
    }
}

fn run(arg: &str) -> Result<(), Box<dyn std::error::Error>> {
    let birth = Date::parse(arg)?;
    println!("{birth}: life path {}", life_path(birth));
    Ok(())
}
```

`Box<dyn Error>` means "any error at all", so `?` works on every kind. Try it
in the terminal:

```
cargo run -- 08.07.1995     # 08.07.1995: life path 3
cargo run -- 08.13.1995     # liczby: no such day or month
cargo run                   # usage: liczby DD.MM.YYYY
```

bacon's F9 runs it without arguments. To give it one, add this to a
`bacon.toml` next to `Cargo.toml` (`bacon --init` makes the file):

```toml
[jobs.run]
command = ["cargo", "run", "--", "08.07.1995"]
need_stdout = true
```

---

## Lesson 10: crates (other people's code)

The standard library has no calendar, so add one:

```
cargo add chrono
```

That adds a line to `Cargo.toml`, and cargo downloads it at the next build.
Then add personal days to `lib.rs` (with tests!):

```rust
pub fn personal_year(birth: Date, year: u32) -> u32 {
    reduce(reduce(birth.day, false) + reduce(birth.month, false) + reduce(year, false), false)
}

pub fn personal_day(birth: Date, date: Date) -> u32 {
    let month = reduce(personal_year(birth, date.year) + reduce(date.month, false), false);
    reduce(month + reduce(date.day, false), false)
}
```

And the next 7 days in `run`:

```rust
use chrono::{Datelike, Days, Local};

let today = Local::now().date_naive();
for i in 0..7 {
    let d = today + Days::new(i);
    let date = Date { day: d.day(), month: d.month(), year: d.year() as u32 };
    println!("{date}  personal day {}", personal_day(birth, date));
}
```

`Datelike` is a trait. `.day()` only exists once the trait is in scope.
Remove it from the `use` line and read what bacon suggests.

Docs for any crate, offline: `cargo doc --open` builds docs for your project
*and* everything it uses.

---

## Lesson 11: debugging

Put a breakpoint inside `personal_day`, then run the program step by step:

- **LazyVim:** `Space d b` sets a breakpoint. `Space d r` (Rust debuggables)
  picks what to run. Then `Space d c` continue, `Space d O` step over,
  `Space d i` step into. The panels show the variables.
- **Helix** (experimental): `Space G b` sets a breakpoint, `Space G l`
  launches (choose *binary*, path `target/debug/liczby`), then `Space G n`
  next and `Space G i` step in.

Often quicker: `dbg!(month)` prints the file, line and value, and returns the
value, so you can wrap any expression in it. Remove it when done (clippy, F7,
reminds you).

---

## Lesson 12: keep it clean

- **Format:** LazyVim and Helix format on save with rustfmt. Anywhere:
  `cargo fmt`.
- **Clippy** (F7) for advice. Fix what it says until bacon is clean. It's
  the fastest way to learn idiomatic Rust.
- **just** for the commands you repeat. Make a `justfile` next to `Cargo.toml`:

  ```
  check:
      cargo clippy -- -D warnings
      cargo fmt --check
      cargo nextest run

  install:
      cargo install --path .
  ```

  `just check` runs everything before a commit. `just install` puts `liczby`
  in `~/.cargo/bin`, so it works from any folder:
  `liczby 08.07.1995`.

**Final exercise.** Add `--week` and `--month` options (look at
`std::env::args().collect::<Vec<_>>()` and `match` on it). When that feels
clumsy, `cargo add clap --features derive` and rewrite it with clap. That's
how real Rust programs read options.

---

## After the course

- **Rustlings**: about 90 small exercises with the compiler as the teacher.
  `cargo install rustlings`, `rustlings init`, `cd rustlings`, `rustlings`.
  It watches your files like bacon does. `n` next, `h` hint, `l` list, `q` quit.
- **The Rust Book**, offline: `rustup doc --book`. Chapters 4 (ownership),
  9 (errors), 10 (traits) and 13 (iterators) go deeper into lessons 4, 6, 8 and 7.
- **Rust by Example**, offline: `rustup doc --rust-by-example`. The standard
  library: `rustup doc --std`.
- **A real project:** a small tool you'd use. Something for the blog
  schedule, or a TUI with `ratatui` that you drive with e h t d.

## Appendix: the finished code

`src/lib.rs`:

```rust
//! liczby: numerology numbers from a birth date.
use std::fmt;

/// A calendar date, as typed: day, month, year.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Date {
    pub day: u32,
    pub month: u32,
    pub year: u32,
}

/// Everything that can be wrong with a typed date.
#[derive(Debug, PartialEq, Eq)]
pub enum ParseError {
    WrongShape,
    NotANumber(String),
    OutOfRange,
}

impl fmt::Display for ParseError {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match self {
            ParseError::WrongShape => write!(f, "write the date as DD.MM.YYYY"),
            ParseError::NotANumber(part) => write!(f, "'{part}' is not a number"),
            ParseError::OutOfRange => write!(f, "no such day or month"),
        }
    }
}

impl std::error::Error for ParseError {}

impl Date {
    /// "08.07.1995" -> Date { day: 8, month: 7, year: 1995 }
    pub fn parse(text: &str) -> Result<Date, ParseError> {
        let parts: Vec<&str> = text.trim().split('.').collect();
        if parts.len() != 3 {
            return Err(ParseError::WrongShape);
        }
        let number = |part: &str| {
            part.parse::<u32>()
                .map_err(|_| ParseError::NotANumber(part.to_string()))
        };
        let date = Date {
            day: number(parts[0])?,
            month: number(parts[1])?,
            year: number(parts[2])?,
        };
        if !(1..=31).contains(&date.day) || !(1..=12).contains(&date.month) {
            return Err(ParseError::OutOfRange);
        }
        Ok(date)
    }
}

impl fmt::Display for Date {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{:02}.{:02}.{}", self.day, self.month, self.year)
    }
}

/// 1995 -> 1 + 9 + 9 + 5 = 24
pub fn digit_sum(n: u32) -> u32 {
    n.to_string().chars().filter_map(|c| c.to_digit(10)).sum()
}

/// Add up digits until one is left (or a master number, when kept).
pub fn reduce(mut n: u32, keep_masters: bool) -> u32 {
    while n > 9 && !(keep_masters && matches!(n, 11 | 22 | 33)) {
        n = digit_sum(n);
    }
    n
}

/// Day, month and year reduced on their own, then together.
pub fn life_path(birth: Date) -> u32 {
    let sum = reduce(birth.day, true) + reduce(birth.month, true) + reduce(birth.year, true);
    reduce(sum, true)
}

pub fn personal_year(birth: Date, year: u32) -> u32 {
    reduce(
        reduce(birth.day, false) + reduce(birth.month, false) + reduce(year, false),
        false,
    )
}

pub fn personal_day(birth: Date, date: Date) -> u32 {
    let month = reduce(
        personal_year(birth, date.year) + reduce(date.month, false),
        false,
    );
    reduce(month + reduce(date.day, false), false)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn digit_sum_adds_digits() {
        assert_eq!(digit_sum(1995), 24);
        assert_eq!(digit_sum(7), 7);
    }

    #[test]
    fn reduce_keeps_master_numbers_when_asked() {
        assert_eq!(reduce(39, true), 3); // 39 -> 12 -> 3
        assert_eq!(reduce(29, true), 11); // 29 -> 11, kept
        assert_eq!(reduce(29, false), 2); // 29 -> 11 -> 2
    }

    #[test]
    fn parses_a_date() {
        let d = Date::parse("08.07.1995").unwrap();
        assert_eq!(d, Date { day: 8, month: 7, year: 1995 });
        assert_eq!(d.to_string(), "08.07.1995");
    }

    #[test]
    fn rejects_bad_dates() {
        assert_eq!(Date::parse("8-7-1995"), Err(ParseError::WrongShape));
        assert_eq!(
            Date::parse("08.xx.1995"),
            Err(ParseError::NotANumber("xx".into()))
        );
        assert_eq!(Date::parse("32.07.1995"), Err(ParseError::OutOfRange));
    }

    #[test]
    fn life_path_of_a_known_date() {
        let birth = Date::parse("08.07.1995").unwrap();
        assert_eq!(life_path(birth), 3); // 8 + 7 + 6 = 21 -> 3
    }

    #[test]
    fn personal_day_is_one_digit() {
        let birth = Date::parse("08.07.1995").unwrap();
        for day in 1..=31 {
            let d = Date { day, month: 12, year: 2026 };
            assert!((1..=9).contains(&personal_day(birth, d)));
        }
    }
}
```

`src/main.rs`:

```rust
use std::process::ExitCode;

use chrono::{Datelike, Days, Local};
use liczby::{Date, life_path, personal_day};

fn main() -> ExitCode {
    let Some(arg) = std::env::args().nth(1) else {
        eprintln!("usage: liczby DD.MM.YYYY");
        return ExitCode::from(2);
    };
    match run(&arg) {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("liczby: {e}");
            ExitCode::FAILURE
        }
    }
}

fn run(arg: &str) -> Result<(), Box<dyn std::error::Error>> {
    let birth = Date::parse(arg)?;
    println!("{birth}: life path {}", life_path(birth));
    let today = Local::now().date_naive();
    for i in 0..7 {
        let d = today + Days::new(i);
        let date = Date {
            day: d.day(),
            month: d.month(),
            year: d.year() as u32,
        };
        println!("{date}  personal day {}", personal_day(birth, date));
    }
    Ok(())
}
```
