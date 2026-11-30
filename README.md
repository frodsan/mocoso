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

- `stub` saves the original method as a `Method` object, then defines the replacement on the object's singleton class. An `ensure` block puts the original back, even when the block raises. Only that object changes. No class is reopened and nothing global is patched.
- `expect` works like `stub`, but raises `ExpectationError` if the method is called with arguments other than `with:`. Leave out `with:` to expect no arguments.
- It works with any test framework, because it only needs a block.

## Why

I wrote Mocoso to find out how small a stub and mock library could be in Ruby. It uses only what the language already has: singleton classes, `Method` objects, `define_method` and `ensure`.
