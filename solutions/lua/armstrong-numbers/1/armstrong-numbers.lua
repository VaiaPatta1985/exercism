local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  sum = 0
  digits = 0
  test = number
  repeat
    test = math.floor(test / 10)
    digits = digits + 1
  until test == 0
  test = number
  while test > 0 do
    sum = sum + (test % 10)^digits
    test = math.floor(test / 10)
  end
  return sum == number
end

return ArmstrongNumbers
