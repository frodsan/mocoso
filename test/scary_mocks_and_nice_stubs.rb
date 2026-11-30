# frozen_string_literal: true

require "bundler/setup"
require "cutest"
require_relative "../lib/mocoso"

class Subject
  def foo
    "foo"
  end

  def bar
    "bar"
  end

  def baz(value)
    value
  end

  def kw(value:)
    value
  end

  def each_item
    yield "item"
  end

  def self.foo
    "foo"
  end

  private

  def secret
    "secret"
  end
end

include Mocoso

setup do
  Subject.new
end

test "raises error if block is not given" do |subject|
  assert_raise { stub(subject, :foo, "foo") }
end

test "raises error if object not respond to the given method" do |subject|
  assert_raise(NameError) { stub(subject, :nan, nil) }
end

test "stubbed method return new value" do |subject|
  before = subject.foo

  stub(subject, :foo, "new foo") do
    assert_equal "new foo", subject.foo
  end

  assert_equal before, subject.foo
end

test "stubs singleton method" do
  before = Subject.foo

  stub(Subject, :foo, "new foo") do
    assert_equal "new foo", Subject.foo
  end

  assert_equal before, Subject.foo
end

test "stubs method with a callable object" do |subject|
  before = subject.foo

  stub(subject, :foo, -> { "new foo" }) do
    assert_equal "new foo", subject.foo
  end

  assert_equal before, subject.foo
end

test "stubs method with a callable object that requires arguments" do |subject|
  before = subject.foo

  stub(subject, :foo, ->(a) { "new #{ a }" }) do
    assert_equal "new foo", subject.foo("foo")
  end

  assert_equal before, subject.foo
end

test "succeeds if expectations are met" do |subject|
  expect(subject, :baz, with: ["value"], return: "result") do
    assert_equal "result", subject.baz("value")
  end

  assert_equal "baz", subject.baz("baz")
end

test "raises an error if expectation are not met" do |subject|
  expect(subject, :baz, with: ["value"], return: "result") do
    assert_raise(Mocoso::ExpectationError) { subject.baz("another") }
    subject.baz("value")
  end
end

test "expectation without with option defaults to empty array" do |subject|
  expect(subject, :foo, return: "new foo") do
    assert_equal "new foo", subject.foo
  end
end

test "expectation with multiple arguments" do |subject|
  expect(
    subject,
    :foo,
    with: ["new foo", { optional: true }],
    return: "new foo"
  ) do
    assert_equal "new foo", subject.foo("new foo", optional: true)
  end
end

test "stubs method with a callable object that takes keyword arguments" do |subject|
  stub(subject, :kw, ->(value:) { "new #{value}" }) do
    assert_equal "new foo", subject.kw(value: "foo")
  end

  assert_equal "foo", subject.kw(value: "foo")
end

test "passes the block to the callable object" do |subject|
  stub(subject, :each_item, ->(&block) { block.call("new item") }) do
    assert_equal "new item", subject.each_item { |item| item }
  end

  assert_equal "item", subject.each_item { |item| item }
end

test "leaves no singleton methods behind" do |subject|
  stub(subject, :foo, "new foo") {}

  assert_equal [], subject.singleton_methods
end

test "keeps private methods private" do |subject|
  stub(subject, :secret, "new secret") {}

  assert !subject.respond_to?(:secret)
end

test "raises the original error if object not respond to the given method" do |subject|
  error = assert_raise(NameError) { stub(subject, :nan, nil) }

  assert error.message.include?("Subject")
end

test "raises an error if expectation is never called" do |subject|
  assert_raise(Mocoso::ExpectationError) do
    expect(subject, :foo, return: "new foo") {}
  end
end

test "raises an error before the block runs if return option is missing" do |subject|
  ran = false

  assert_raise(KeyError) { expect(subject, :foo, with: []) { ran = true } }
  assert !ran
end

test "expectation returns the block result" do |subject|
  assert_equal "block", expect(subject, :foo, return: "new foo") { subject.foo && "block" }
end
