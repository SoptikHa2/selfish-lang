# Selfish allows passing code into actions
# Thus, we can define an IF action ("function") as follows:

# We can surround the action by curly brackets to scope the actions defined
{
:if takes cond :: bool, then :: code, else :: code = {}  # else is optional and has a default. Return is always present by default, and defaults to self when not defined.

then(cond=cond, return=end)
else()  # just execute the fals code. Cond is missing, execute always. Return is missing, return=self (the following line of code)
:end
return()
}

# It can be used like so:
let num :: Int <- 4

# Position-based args
if(num < 8, { 
    print("true")
}, {
    print("false")
})

