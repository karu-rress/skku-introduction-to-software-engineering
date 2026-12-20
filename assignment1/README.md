# Homework #1: Manual Test-Case Generation

In the field of software engineering, generating test cases for a target program is a common yet important task. Through this assignment, we want each student to gain hands-on experience in test-case generation.

The goal of this homework is to **manually generate test-cases that maximize code coverage (e.g., the number of covered branches)**, which is a widely used metric for evaluating the quality of the test-cases. Let’s use the example in Figure 1 to understand how branch coverage is measured. Generally, the number of branches in a program is twice the number of if (or while) statements. Since there are two if statements in the example, the total number of branches is 4. We only need two test cases to cover all the branches in Figure 1. For example, the first test case, where x = 90 and y = 25, will cover the two true branches. The second test case, where x = 0 and y = 0, will cover the two false branches. Together, these two test cases successfully cover all four branches. In our homework, we try to generate test-cases that increase the number of covered branches for a real-world opensource C program.

```c
void main(int x, int y) {
    if (x == 90) // True, False -> 2
        printf("X Error");
    if (y == 25) // True, False -> 2
        printf("Y Error");
    // Total branches = 4
}
```
Figure 1. Examples for the number of covered branches.

The target program for this homework is **xorriso**, a command-line tool that creates, modifies, and manages ISO 9660 filesystem images and supports writing them to optical media such as CDs, DVDs, and Blu-ray discs. Your goal is to execute the **xorriso** program with manually written test cases to maximize the number of branches covered during execution. The more branches your test cases cover, the higher your homework score will be. To measure branch coverage, we will use **gcov**, a widely used coverage analysis tool. It will automatically calculate how many branches of the program were executed with your test cases. To help you design more effective test cases for **xorriso**, we also provide a brief guide that explains how the program works and which features you can
test to increase coverage.

**You may submit up to 30 test cases in total (1 ≤ number of test cases ≤ 30)**. The number of branches covered by your test cases may vary, and your score will be based on how many branches are successfully covered. Your task is to write test cases for the **xorriso** program. Each test case should be a single command-line input (examples
in example_testcases.txt), and all of your test cases must be written in studentid_testcases.txt. We will provide detailed instructions on downloading the homework files and running the **xorriso** program. Please follow those instructions carefully.

**Version & Environment**
- Benchmark: xorriso-1.5.8
- Evaluation Environment: **Linux Ubuntu-22.04 LTS**
