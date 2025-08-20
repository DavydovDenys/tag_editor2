# frozen_string_literal: true

class BaseService
  attr_accessor :result
  attr_writer :errors

  def call
    raise NotImplementedError, 'Method "call" must be implemented'
  end

  def self.call(*args, **kwargs, &)
    if kwargs.empty?
      new(*args).call
    else
      new(*args, **kwargs).call
    end
  end

  def errors
    @errors ||= {}
  end

  def success?
    errors.empty?
  end

  def failure?
    !success?
  end
end
