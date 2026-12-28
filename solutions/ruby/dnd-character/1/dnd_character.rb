class DndCharacter
  BASE_HITPOINTS = 10

  ABILITIES = %i[
    strength dexterity constitution intelligence wisdom charisma hitpoints
  ].freeze

  attr_reader :hitpoints, *ABILITIES

  def initialize
    ABILITIES.each { |ability| instance_variable_set("@#{ability}", roll) }
    @hitpoints = BASE_HITPOINTS + DndCharacter.modifier(@constitution)
  end

  def self.modifier(score)
    (score - 10) / 2
  end

  private

  def roll
    rolls = Array.new(4) { rand(1..6) }
    rolls.max(3).sum
  end
end