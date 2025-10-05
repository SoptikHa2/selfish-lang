# An action is essentially a snapshot of a stack frame that one can bring upon the stack at any given moment.

# Using the [self] keyword saves the current stack frame.
let thisCode :: Action <- self

# When we call thisCode(), we automatically go AFTER the point where self was executed.



# An example of printing numbers 1 to 10:

let counter :: Int <- 1

let loop :: Action = self

print(counter)

# This essentially puts the code back AFTER line 16.
loop(cond=counter <= 10)




# Actions can also be defined further in the code, so we can jump forward.
# An example of something that may be used as a function:
foo(14, return=partTwo)

:foo takes counter :: Int
print("Counter is")
print(counter)
return()


:partTwo

# You can also omit the return parameter, [self] will be used instead
foo(14)
print("Just after the counter!")

