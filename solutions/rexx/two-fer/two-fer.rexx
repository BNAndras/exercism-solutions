TwoFer : procedure
  parse arg name
  if name = '' then name = 'you'
  return changestr("X", "One for X, one for me.", name)