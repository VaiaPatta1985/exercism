local something = {}
local color_codes = {'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'}
something.colors = function() return color_codes end
something.color_code = function(color)
  for index = 1, 10 do
    if color_codes[index] == color then return index - 1 end
  end
end
return something
