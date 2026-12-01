require_relative '../lib/aoc'

module Day01
	extend AOC::Day

	@num = 1
	@ans_test1 = 186276
	@ans_test2 = 193050

	def self.solve_part1(input)
		return input.lines.map(&:to_i).tally.sort_by(&:last).last(3).map(&:first).inject(:*)
	end

	def self.solve_part2(input)
		return input.lines.map(&:to_i).tally.sort_by(&:last).first(3).map(&:first).inject(:*)
	end
end

Day01.run true
