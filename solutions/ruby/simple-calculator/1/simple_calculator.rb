class SimpleCalculator
  ALLOWED_OPERATIONS = ['+', '/', '*'].freeze

  class UnsupportedOperation < StandardError
  end

  def self.calculate(first, second, operation)
    raise UnsupportedOperation, 'Illegal operation' unless ALLOWED_OPERATIONS.include? operation
    raise ArgumentError, 'Invalid argument' unless [first, second].all?(Integer)

    begin
      "#{first} #{operation} #{second} = #{first.public_send(operation, second)}"
    rescue ZeroDivisionError
      'Division by zero is not allowed.'
    end
  end
end
