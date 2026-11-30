# frozen_string_literal: true

module Mocoso
  def stub(object, method, result)
    original = object.method(method)
    singleton = object.singleton_class
    singleton.remove_method(method) if original.owner == singleton

    singleton.define_method(method) do |*args, **kwargs, &block|
      result.respond_to?(:call) ? result.call(*args, **kwargs, &block) : result
    end

    begin
      yield
    ensure
      singleton.remove_method(method)
      singleton.define_method(method, original) if original.owner == singleton
    end
  end

  def expect(object, method, options, &block)
    with = options.fetch(:with, [])
    value = options.fetch(:return)
    called = false

    expectation = ->(*params) do
      raise ExpectationError, "Expected #{with}, got #{params}" if params != with

      called = true
      value
    end

    stub(object, method, expectation, &block).tap do
      raise ExpectationError, "Expected #{method} to be called with #{with}" unless called
    end
  end

  ExpectationError = Class.new(StandardError)
end
