module Enumerable
  # Your code goes here
  def my_each_with_index
    if block_given?
      i = 0
      while i < self.length
        yield(self[i], i)
        i += 1
      end
    end
    return self
  end

  def my_select
    selected = []
    if block_given?
      self.my_each do |item|
        if yield(item)
          selected << item
        end
      end
      return selected
    end
  end

  def my_all?
    self.my_each do |item|
      if yield(item)
        next
      else
        return false
      end
    end
    return true
  end

  def my_any?
    self.my_each do |item|
      if yield(item)
        return true
      else
        next
      end
    end
    return false
  end

  def my_none?
    self.my_each do |item|
      if yield(item)
        return false
      else 
        next
      end
    end
    return true
  end

  def my_count
    if block_given?
      counter = 0
      self.my_each do |item|
        if yield(item)
          counter += 1
        else
          next
        end
      end
      return counter
    else
      return self.length
    end
  end

  def my_map
    if block_given?
      new_array = []
      self.my_each do |item|
        new_array << yield(item)
      end
      return new_array
    end
  end

  def my_inject(num)
    reduced = num
    self.my_each do |item|
      reduced = yield(reduced, item)
    end
    return reduced
  end
end

# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  # Define my_each here

  def my_each 
    if block_given?
      i = 0
      while i < self.length
        yield(self[i])
        i += 1
      end
    end
    return self
  end
end

