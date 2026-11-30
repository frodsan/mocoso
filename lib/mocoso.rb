# frozen_string_literal: true

module Mocoso
  def stub(object, method, result)
    metaclass = object.singleton_class
    original = object.method(method)

    metaclass.send(:undef_method, method)
    metaclass.send(:define_method, method) do |*args|
      result.respond_to?(:call) ? result.call(*args) : result
    end

    yield
  ensure
    metaclass.send(:undef_method, method)
    metaclass.send(:define_method, method, original)
  end

  def expect(object, method, options, &block)
    expectation = ->(*params) do
      with = options.fetch(:with, [])

      if params != with
        raise ExpectationError, "Expected #{ with }, got #{ params }"
      end

      options.fetch(:return)
    end

    stub(object, method, expectation, &block)
  end

  ExpectationError = Class.new(StandardError)
end
