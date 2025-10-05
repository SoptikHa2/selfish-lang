# At startup, the stack contains an empty frame.
# We are entering a new basic block. (In this language, there are no functions)

# We will be handling the following code:
let counter :: Int <- 0
let inc :: Action <- self
counter <- counter + 1
inc(return=self)  # the return=self is implicit if left out. # End of BB

# There are three variables in the BB.
# First, counter: 0x4
# Then, action. (0xC)
#   Actions are represented on stack in the following way: it contains the previous [ebp] (0x4).
#   Then, it contains the stack size (0x4)
#   Last, it contains the target PC (0x4)
# Then, the implicit return action (0xC)

# Let's make space on stack for them
sub esp, 0x1C

# |                        |
# esp (-1Ch)               ebp

# Line 1
let counter :: Int <- 0
# Counter gets deduced to be [ebp-0h] in compile time
# |                    1  |
# esp (-1Ch)              ebp

# Line 2: inc <- self
let inc :: Action <- self
# We save the current stack setup, and PC. Variables MAY change and its FINE.
# |                 PC    Stack size  Ebp  | Counter |
# |                 0x2,  0x1C        0x0     1      |
# esp (-1Ch)                                         ebp

# Line 3: update counter
# |                 PC    Stack size  Ebp  | Counter |
# |                 0x2,  0x1C        0x0     2      |
# esp (-1Ch)                                         ebp
add [ebp-0h], 1

# Line 4: call into the action
# This will involve: first, saving the return onto stack
# | PC   St. size Ebp  | PC    Stack size  Ebp  | Counter |
# | 0x4    0x1C   0x0    0x2,  0x1C        0x0     2      |
# esp (-1Ch)                                              ebp

# Second, all calls are stackcalls. We just pass the address in [eax]
mov eax, [ebp-10h]

# Now, we are ready to execute the action. We will create new frame with data from the old one.
# Note that we cannot remove the old frame, there might be call somewhere.
# This is extremely bad idea, and we are here for them.

# | PC   St. size Ebp  | PC    Stack size  Ebp  | Counter | PC   St. size Ebp  | PC    Stack size  Ebp  | Counter |
# | 0x4    0x1C   0x0    0x2,  0x1C        0x0     2      | 0x4    0x1C   0x0    0x2,  0x1C        0x0     2      |
# esp                                                     ebp
move 0x1C bytes, starting at 0x0, into 0x1Ch (esp).
jump to 0x2

# (now, we have [return] available. We can always call it via return())
# However, beware! The following is UB:
let foo :: Action <- self
return()
foo()
# Why? During execution of this code, at the second line, we call return - which MAY NOT be defined if foo wasn't called, but naturally executed that.
# So it is in general bad idea to do stuff like this. Forward declaration should be used.

# This allows one to call an action that is declared further in the code.

foo()

:foo
return()

# This kind of declaration gets saved onto the stack at the beginning of the program.
# Typically in this case, the stack of the action would be almost empty:

# | PC     Stack size  Ebp |
# | 0xfoo  0           0x0 |


