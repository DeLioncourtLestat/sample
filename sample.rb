# frozen_string_literal: true

# Symbols model
class BaseSymbol
  attr_reader :weight, :payouts

  def initialize(weight:, payouts:)
    @weight = weight
    @payouts = payouts
  end

  def payout(cluzter_size)
    thresholds = payouts.keys.sort
    threshold = thresholds.find { |t| cluzter_size >= t }
    threshold ? payouts[threshold] : 0
  end
end

class Cherry < BaseSymbol
  def initialize
    super(
      weight: 10,
      payout: { 5 => 1.00, 6 => 1.00, 7 => 2.00, 8 => 3.00 }
    )
  end
end

class Mellon < BaseSymbol
  def initialize
    super(
      weight: 8,
      payout: { 5 => 2.00, 6 => 3.00, 7 => 4.00, 8 => 5.00 }
    )
  end
end

class Watermellon < BaseSymbol
  def initialize
    super(
      weight: 6,
      payout: { 5 => 3.00, 6 => 4.00, 7 => 5.00, 8 => 6.00 }
    )
  end
end

class Blackberry < BaseSymbol
  def initialize
    super(
      weight: 4,
      payout: { 5 => 4.00, 6 => 5.00, 7 => 7.00, 8 => 8.00 }
    )
  end
end

class Blueberry < BaseSymbol
  def initialize
    super(
      weight: 2,
      payout: { 5 => 6.00, 6 => 8.00, 7 => 9.00, 8 => 10.00 }
    )
  end
end

class Organge < BaseSymbol
  def initialize
    super(
      weight: 1,
      payout: { 5 => 10.00, 6 => 12.00, 7 => 14.00, 8 => 16.00 }
    )
  end
end

# Execution
class ExecuteCommand
  def perform
    execute_as_subcommand
  rescue StandardError => e
    on_error(e) # Execution error handling -> Log error
  end
end

class FieldGenerator < ExecuteCommand
  attr_reader :weight_sum, :symbols

  def initialize(symbols)
    @symbols = symbols
    @weight_sum = symbols.sum {|s| s.weight}
  end

  def execute_as_subcommand
    field = (0..6).map do |row|
      (0..6).map do |row_index|
        get_random_symbol
      end
    end
  end

  private

  def get_random_symbol
    random_number = SecureRandom.random_number(@weight_sum)

    sum_iterator = 0
    found_symbol = Cherry.new # Fallback -> bad solution
    symbols.each do |symbol|
      if (random_number > sum_iterator) && (random_number <= sum_iterator + symbol.weight)
        found_symbol = symbol
        break
      else
        sum_iterator += symbol.weight
      end
    end

    found_symbol
  end
end

class CombinationFinder < ExecuteCommand
  def execute_as_subcommand; end
end

class WinChecker < ExecuteCommand
  def execute_as_subcommand; end
end

# Engine
class Engine
  attr_reader :symbols, :field_generator, :combination_finder, :win_win_checkerfinder

  def initialize(field_fenerator, combination_finder, win_finder)
    @field_generator = field_generator
    @combination_finder = combination_finder
    @win_checker = win_checker
  end

  def execute
    # generate field
    field = field_generator.perform

    # find combination
    combination = combination_finder.perform(field)

    # check win
    win_checker.perform(combination)
  end
end

symbols = [Cherry.new, Mellon.new, Watermellon.new, Blackberry.new, Blueberry.new, Organge.new]
field_generator = FieldGenerator.new(symbols)

