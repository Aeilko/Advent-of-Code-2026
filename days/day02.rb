require_relative '../lib/aoc'

module Day02
	extend AOC::Day

	@num = 2
	@ans_test1 = 16
	@ans_test2 = 32

	def self.solve_part1(input)
		pattern = "roygbv"
		vals = {}
		pattern.each_char.with_index do |char, i|
			vals[char] = i
		end

		prev_val = 0
		r = 0
		input.strip.each_char do |c|
			cur_val = vals[c]
			l = cur_val-prev_val
			l = pattern.length + l if l < 1
			r += l
			prev_val = cur_val
		end

		return r
	end

	def self.solve_part2(input)
		pattern = "rvbgyo"

		occs = input.strip.chars.tally

		r = 0
		skips = -1
		pattern.each_char do |c|
			unless occs.key?(c)
				skips += 1
				next
			end
			r += pattern.length-1-skips
			r += (occs[c]-1)*pattern.length

			skips = 0
		end

		return r
	end
end

Day02.run true
