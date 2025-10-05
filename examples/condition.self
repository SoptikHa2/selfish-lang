print("Hello!")
print("Do you like kittens?")
let result :: char <- readChar()

yes(cond=result == 'y', return=end)  # Call into the [yes] action. Use named parameter `cond` to call conditionally.
no(return=end)

:yes
print("Me too!")
return()  # return is called here - parameter set by caller of this frame (who set it to :end action)

:no
print("Shame")
return()

:end
print("Bye")
