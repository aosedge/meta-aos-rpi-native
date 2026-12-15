# Do not emit OSC 3008 context escape sequences in shell prompts: serial
# console terminals do not understand them and print them as garbage.
PACKAGECONFIG:remove = "osc-context"
