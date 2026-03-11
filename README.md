# Binary Decision Diagram (BDD) Evaluator

![Language](https://img.shields.io/badge/Language-C%2B%2B11-blue.svg)
![Platform](https://img.shields.io/badge/Platform-Linux-lightgrey.svg)
![EDA](https://img.shields.io/badge/Area-Logic%20Synthesis-orange.svg)

> A custom BDD construction engine to parse Boolean equations in Sum-of-Product (SOP) form and evaluate the impact of variable orderings on graph size. 

## 📖 Introduction
This project implements a **BDD evaluation tool** designed to explore the ordering effects of Binary Decision Diagrams. It reads Boolean equations and multiple variable orderings, constructing the corresponding BDDs to identify the sequence that yields the **minimum number of nodes**.

It supports:
* Parsing Boolean equations in sum-of-product (SOP) form.
* Handling up to 26 variables per equation (lowercase for plain, uppercase for complement).
* Constructing BDD graph structures from scratch.
* Benchmarking exact node counts against the industry-standard CUDD package.

---

## ✨ Key Features
* **Optimal Ordering Detection**: Evaluates multiple given variable orderings to find the one that minimizes the total BDD node count.
* **From-Scratch Implementation**: Implements the underlying BDD graph data structures and reduction algorithms without solely relying on external libraries.
* **Industry-Standard Benchmarking**: Includes integration with the **CUDD (Colorado University Decision Diagram)** package to verify the accuracy and performance of the custom implementation.

---

## 📊 Performance
The engine is optimized to handle complex SOP expressions within a strict time limit, ensuring efficient memory management and graph traversal.

| Feature | Capability |
| :--- | :--- |
| **Max Variables** | Up to 26 (Tested heavily on ~8 variable cases) |
| **Node Count** | Dynamically reduced (Typical test cases scale up to ~42 nodes) |
| **Runtime limit** | < 300s for hidden large-scale benchmarks |

---

## 🛠️ Build & Usage

### Prerequisites
* **C/C++ Compiler**: GCC or Clang
* **Build System**: GNU Make
* **OS**: Linux server environment (Required for execution and CUDD compatibility)

### Compilation
To build the project, simply navigate to the root directory containing the `Makefile` and run:

    # Clean previous builds and compile
    make clean
    make

### Running the Evaluator
The executable binary file `Bdd` requires an input file containing the SOP equation and orderings, and an output file for the result.

### Usage Syntax

    ./Bdd [input_file] [output_file]

### Example
Here is an example command to run a test case:

    ./Bdd case2.txt out2.txt

* Arguments Explanation:
  * case2.txt: The input file containing the SOP equation and variable orderings.
  * out2.txt: The output file that will contain the minimum number of nodes required.

---

## 📂 Input Format
The input file specifies the Boolean equation on the first line, followed by various variable orderings. Each equation ends with a period (`.`). 

Example `case2.txt`:

    ab+cd.
    acbd.
    abcd.

*(The first ordering evaluates 'a' then 'c', the second evaluates 'a' then 'b', etc.)*

---

## 🔗 References & Acknowledgement

### 📦 Packages
* **CUDD Package**: The Colorado University Decision Diagram package (cudd-3.0.0) is used as an optional benchmarking standard in this project.

### 🎓 Course
The problem formulation, test cases, and CUDD materials were provided by the **Electronic Design Automation (EDA), Spring 2024** course team at the Department of Electrical and Computer Engineering, **National Yang Ming Chiao Tung University (NYCU)**.

---

## ⚠️ License & Academic Integrity

This project is released for **educational and portfolio purposes only**.

* **Copyright**: The implementation code is © 2026 Bo-An Li. All rights reserved.
* **Course Material**: The problem formulation and test cases belong to the NYCU ECE Department course administration.
* **Warning**: If you are a student currently taking this course, **do not copy or plagiarize this code**. Academic dishonesty may lead to severe consequences.