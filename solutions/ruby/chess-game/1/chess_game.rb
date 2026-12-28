module Chess
  RANKS = (1..8).freeze
  FILES = ('A'..'H').freeze

  def self.valid_square?(rank, file)
    Chess::RANKS.include?(rank) && Chess::FILES.include?(file)
  end

  def self.nickname(first_name, last_name)
    (first_name[...2] + last_name[-2...]).upcase
  end

  def self.move_message(first_name, last_name, square)
    name = nickname(first_name, last_name)
    return "#{name} moved to #{square}" if square.length == 2 && valid_square?(square[1].to_i, square[0])

    "#{name} attempted to move to #{square}, but that is not a valid square"
  end
end