local something = {}
local color_codes = {'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'}
local prefixes = {'kilo', 'mega', 'giga'}
something.label = function(c1, c2, c3)
  result = 0
  colors = {c1, c2}
  for input_index = 1, 2 do
    for index = 1, 10 do
      if color_codes[index] == colors[input_index] then
        result = 10 * result + index - 1
        break
      end
    end
  end
  for index = 1, 10 do
    if color_codes[index] == c3 then
      break
    else
      result = result * 10
    end
  end
  prefix = ""
  if result ~= 0 then
    for index = 3, 1, -1 do
      if result % 1000^index == 0 then
        prefix = prefixes[index]
        result = result / 1000^index
        break
      end
    end
  end
  base_unit = result == 1 and "ohm" or "ohms"
  return result, prefix .. base_unit
end
return something
