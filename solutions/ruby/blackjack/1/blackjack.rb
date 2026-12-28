module Blackjack
  CARD_VALUES = {
    'ace' =>	11,
    'eight' =>	8,
    'two' =>	2,
    'nine' =>	9,
    'three' =>	3,
    'ten' =>	10,
    'four' =>	4,
    'jack' =>	10,
    'five' =>	5,
    'queen' =>	10,
    'six' =>	6,
    'king' =>	10,
    'seven' =>	7
  }.freeze

  def self.parse_card(card)
    CARD_VALUES.fetch(card, 0)
  end

  def self.card_range(card1, card2)
    score = parse_card(card1) + parse_card(card2)
    case score
    when 4..11 then 'low'
    when 12..16 then'mid'
    when 17..20 then'high'
    when 21 then'blackjack'
    end
  end

  def self.first_turn(card1, card2, dealer_card)
    return 'P' if card1 == card2 && card1 == 'ace'

    dealer_value = parse_card(dealer_card)
    case card_range(card1, card2)
    when 'blackjack'
      if dealer_value >= 10
        'S'
      else
        'W'
      end

    when 'high' then 'S'
    when 'mid'
      if dealer_value >= 7
        'H'
      else
        'S'
      end

    when 'low' then 'H'
    end
  end
end