# frozen_string_literal: true

require_relative 'frame'
require_relative 'shot'

class Bowling
  def initialize(shot_results)
    @frames = []
    build_frames(shot_results)
  end

  def total_score
    total_score = 0
    @frames.each_with_index do |frame, index|
      total_score += frame_score(frame, index) if index < 10
    end
    total_score
  end

  private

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

  def frame_score(frame, index)
    next_frame = @frames[index + 1]
    next_next_frame = @frames[index + 2]

    if frame.strike?
      strike_score(frame, next_frame, next_next_frame)
    elsif frame.spare?
      spare_score(frame, next_frame)
    else
      frame.sum
    end
  end

  def strike_score(frame, next_frame, next_next_frame)
    if next_frame.strike? && next_next_frame
      frame.sum + next_frame.sum + next_next_frame.shots.first
    elsif next_frame
      frame.sum + next_frame.sum
    end
  end

  def spare_score(frame, next_frame)
    frame.sum + next_frame.shots.first
  end
end
