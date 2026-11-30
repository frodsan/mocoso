# Mocoso [![CI](https://github.com/frodsan/mocoso/actions/workflows/ci.yml/badge.svg)](https://github.com/frodsan/mocoso/actions/workflows/ci.yml)

A Ruby stub and mock library in [30 lines of code](lib/mocoso.rb).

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

## What it does

- **Stubs**: `stub` replaces a method on one object for the length of a block, then puts the original back, even when the block raises.
- **Mocks**: `expect` works like `stub`, but raises `ExpectationError` if the method is called with arguments other than `with:`, or never called. Leave out `with:` to expect no arguments.
- **No monkey patching**: the replacement lives on the object's singleton class. No class is reopened and nothing global is patched.
- **Any test framework**: it only needs a block.

## Why

I wrote Mocoso to see how little Ruby code it takes to write a stub and mock library.
