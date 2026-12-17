# frozen_string_literal: true

class Shot
  attr_reader :shot

  def initialize(shot)
    @shot = shot
  end

  def result
    if @shot == 'X'
      10
    else
      @shot.to_i
    end
  end
end
