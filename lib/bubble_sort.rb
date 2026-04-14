
def get_user_input
  puts "Please enter a list of numbers to be sorted, seprated by a ','"
  input = gets.chomp.split(",")
  input = input.map { |item| item.to_i }
end

def bubble_sort(array)
  for i in 0..array.length-2
    if array[i] > array[i+1]
      array[i..i+1] = array[i..i+1].reverse
    end
  end
  if !sorted?(array)
    bubble_sort(array)
  end
  array
end

def sorted?(array)
  sorted = true
  for i in 0..array.length-2
    if array[i] > array[i+1]
      sorted = false
    end
  end
  sorted
end

p bubble_sort([1, 2, 1, 6, 3, 5, 34, 3, 54, 6, 45, 3])
# bubble_sort(get_user_input())