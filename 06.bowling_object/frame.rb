# frozen_string_literal: true

class Frame
  attr_reader :shots

  def initialize
    @shots = []
  end

  def add_shot(shot)
    if shot == 10
      @shots = [10, 0]
    else
      @shots << shot
    end
  end

  def strike?
    shots.first == 10
  end

  def spare?
    shots.sum == 10 && !strike?
  end

  def sum
    shots.sum
  end
end
