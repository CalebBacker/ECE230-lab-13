# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

### Compare and contrast One Hot and Binary encodings
They are the same logically. They both do the same thing, however one hot requires more D flip flops to represent the same number of states as binary.
### Which method did your team find easier, and why?
The logic of ne hot is simpler, one D flip flop for each state, but the binary is much more compact so we liked that one.
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
If reasources aren't an issue than one hot can be a good implementation, but when trying to save resources and have as 
little impact as possible on the system as possible then binary is the better choice.
