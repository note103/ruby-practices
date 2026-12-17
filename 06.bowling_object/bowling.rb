# frozen_string_literal: true

require_relative 'frame'
require_relative 'shot'

class Bowling
  def initialize(shot_results)
    @frames = []
    build_frames(shot_results)
  end

  def build_frames(shot_results)
    current_frame = Frame.new
    shot_results.each do |shot_result|
      shot = Shot.new(shot_result)
      current_frame.add_shot(shot.result)

      if current_frame.shots.size == 2
        @frames << current_frame
        current_frame = Frame.new
      end
    end

    @frames << current_frame unless current_frame.shots.empty?
  end

  def score
    total_score = 0
    @frames.each_with_index do |frame, index|
      next_frame = @frames[index + 1]
      next_next_frame = @frames[index + 2]

      if index < 10
        if frame.strike?
          total_score += frame.sum
          if next_frame
            total_score += next_frame.sum
            if next_frame.strike? && next_next_frame
              total_score += next_next_frame.shots.first
            end
          end
        elsif frame.spare?
          total_score += 10
          total_score += next_frame.shots.first if next_frame
        else
          total_score += frame.sum
        end
      end
    end
    total_score
  end
end
