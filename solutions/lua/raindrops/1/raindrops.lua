return function(n)
  result = ""
  if n % 3 == 0 then result = result .. "Pling" end
  if n % 5 == 0 then result = result .. "Plang" end
  if n % 7 == 0 then result = result .. "Plong" end
  if result == "" then result = string.format("%d", n) end
  return result
end
