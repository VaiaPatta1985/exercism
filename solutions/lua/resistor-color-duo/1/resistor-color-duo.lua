local something = {}
local color_codes = {'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'}
something.value = function(colors)
  result = 0
  for input_index = 1, 2 do
    for index = 1, 10 do
      if color_codes[index] == colors[input_index] then
        result = 10 * result + index - 1
        break
      end
    end
  end
return result
end
return something
