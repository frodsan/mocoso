# Mocoso [![CI](https://github.com/frodsan/mocoso/actions/workflows/ci.yml/badge.svg)](https://github.com/frodsan/mocoso/actions/workflows/ci.yml)

A Ruby stub and mock library in 25 lines of code.

The whole library is [`lib/mocoso.rb`](lib/mocoso.rb). Read it first, it takes a minute.

## Usage

```ruby
require "mocoso"

include Mocoso

user = User.new

stub(user, :valid?, true) do
  user.valid? # => true
end

user.valid? # => false

expect(User, :find, with: [1], return: user) do
  User.find(1) # => user
  User.find(2) # => raises Mocoso::ExpectationError, "Expected [1], got [2]"
end
```

A stubbed value that responds to `call` runs with the method's arguments:

```ruby
stub(user, :name, ->(prefix) { "#{prefix} Jane" }) do
  user.name("Dr.") # => "Dr. Jane"
end
```

## How it works

- `stub` saves the original method as a `Method` object, then defines the replacement on the object's singleton class. Only that object changes. No class is reopened and nothing global is patched.
- An `ensure` block puts the original method back, even when the block raises.
- `object.method(name)` raises `NameError` for a method the object does not have, so you cannot stub a method that does not exist.
- `expect` is `stub` with a lambda that compares the arguments to `with:` and raises `ExpectationError` when they differ. `with:` defaults to no arguments.
- It works with any test framework, because it only needs a block.
