=begin
Write your code for the 'Acronym' exercise in this file. Make the tests in
`acronym_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/acronym` directory.
=end



module Acronym

  def self.abbreviate(string)
    res = ""
    for word in string.gsub(/[^a-zA-Z0-9\s\-]/i, '').split(/[\-\s]/) do
      if !word.empty?
        res << word[0].upcase
      end
    end
    return res
  end
end
