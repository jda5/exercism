class LogLineParser
  def initialize(line)
    @line = line
    @message = @line.split("]: ").last.strip
    @log_level = @line.split("]: ").first[1..].downcase
  end

  def message
    @message
  end

  def log_level
    @log_level
  end

  def reformat
    "#{@message} (#{@log_level})"
  end
end