module Port
  IDENTIFIER = :PALE
  TERMINAL_A_CARGO = %w[OIL GAS].freeze

  def self.get_identifier(city)
    city[...4].to_sym.upcase
  end

  def self.get_terminal(ship_identifier)
    # If the identifier of the ship is carrying: OIL or GAS
    # the ship should dock at terminal A. Else the ship should dock at terminal B.
    ship_identifier.to_s.start_with?(*TERMINAL_A_CARGO) ? :A : :B
  end
end