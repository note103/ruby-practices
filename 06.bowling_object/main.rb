# frozen_string_literal: true

require_relative 'bowling'

input_scores = ARGV[0]
shot_results = input_scores.split(',')

bowling = Bowling.new(shot_results)
total_score = bowling.total_score

puts total_score
