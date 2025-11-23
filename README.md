# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

Summary
Today we learn about D-latches and how they're used to control when a data value is changed
## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
  The problem is that D-latches use statements like always that, which may unintentionally consume more resources.
### What is the meaning of always @(*) in a sensitivity block?
  It means it is always running during simulation.
### What importance is memory to digital circuits?
  Well, let us consider. Every device that we use on a day to day basis is billions of logic gates which are partly used to simulate memory. Memory is needed for obvious reasons like saving
  data.
