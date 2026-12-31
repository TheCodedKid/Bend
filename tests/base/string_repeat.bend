# String.repeat matches repeated concatenation and handles large counts
# without overflowing the call stack.
import Base

def model() -> {
  [
    String.repeat("ab", 0n),
    String.repeat("ab", 1n),
    String.repeat("ab", 2n),
    String.repeat("ab", 3n),
    String.repeat("ab", 5n),
    String.repeat("ab", 7n),
    String.repeat("ab", 8n),
    String.repeat("", 10n)
  ] == ["", "ab", "abab", "ababab", "ababababab", "ababababababab", "abababababababab", ""]
  : List<String>
}:
  {==}

def main() -> IO(Unit):
  do IO<Unit>:
    IO.print(String.repeat("ab", 0n))
    IO.print(String.repeat("ab", 1n))
    IO.print(String.repeat("ab", 2n))
    IO.print(String.repeat("ab", 3n))
    IO.print(String.repeat("ab", 5n))
    IO.print(String.repeat("ab", 7n))
    IO.print(String.repeat("ab", 8n))
    IO.print(Bool.show(String.is_empty(String.repeat("", 100000n))))
    IO.print(String.take(String.repeat("ab", 1000n), 6n))

#|
#|ab
#|abab
#|ababab
#|ababababab
#|ababababababab
#|abababababababab
#|True
#|ababab
