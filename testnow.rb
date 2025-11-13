require 'byebug'
class CropRatio
  def initialize
    @total_weight = 0
    @crops = Hash.new(0)
  end

  def add(name, crop_weight)
    @crops[name] += crop_weight
    @total_weight += crop_weight
    byebug
  end

  def proportion(name)
    return @crops[name].to_f / @total_weight.to_f
  end

end

crop_ratio = CropRatio.new
crop_ratio.add('Wheat', 4);
crop_ratio.add('Wheat', 5);
crop_ratio.add('Rice', 1);

puts crop_ratio.proportion("Wheat")