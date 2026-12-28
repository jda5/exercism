class AssemblyLine
  HOURLY_RATE = 221

  def initialize(speed)
    raise ArgumentError, 'Speed must me an interger' unless speed.is_a? Integer
    raise ArgumentError, 'Speed out of range' unless speed.between? 0, 10

    @speed = speed
    @success = calculate_success_rate
  end

  def production_rate_per_hour
    HOURLY_RATE * @speed * @success
  end

  def working_items_per_minute
    (production_rate_per_hour / 60).floor
  end

  private

  def calculate_success_rate
    if @speed.between? 1, 4
      1
    elsif @speed.between? 5, 8
      0.9
    elsif @speed == 9
      0.8
    else
      0.77
    end
  end
end