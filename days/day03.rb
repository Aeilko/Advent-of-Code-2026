require_relative '../lib/aoc'

module Day03
	extend AOC::Day

	@num = 3
	@ans_test1 = 0
	@ans_test2 = 6

	def self.solve_part1(input)
		trees = parse_input(input)

		max = input.lines.length
		r = 0
		trees.each do |x, y|
			max_size = max - [x, y].max
			(1..max_size).each do |size|
				if trees.include?([x+size, y]) && trees.include?([x, y+size]) && trees.include?([x+size, y+size])
					r += 1
				end
			end
		end
		return r
	end

	def self.solve_part2(input)
		trees = parse_input(input)

		max = input.lines.length
		r = 0
		trees.each do |x, y|
			max_size = max - y
			(1..max_size).each do |size|
				(0...size).each do |rot|
					if trees.include?([x+size-rot, y+rot]) && trees.include?([x-rot, y+size-rot]) && trees.include?([x+size-(2*rot), y+size])
						r += 1
					end
				end
			end
		end
		return r
	end

	def self.parse_input(input)
		r = Set.new
		input.strip.each_line.with_index do |line, y|
			line.strip.each_char.with_index do |c, x|
				r.add([x, y]) if c == '#'
			end
		end
		r
	end
end

Day03.run true
