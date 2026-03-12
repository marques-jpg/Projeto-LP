# Star Battle Logic Puzzle Solver (Prolog)

## Overview
This repository contains a Logic Programming project developed in **Prolog**. The primary goal of this project is to algorithmically solve "Star Battle" (also known as Two Not Touch) logic puzzles. 

In this puzzle, the objective is to place a specific number of stars (`e`) in a grid so that each row, column, and custom-shaped region contains exactly two stars. Additionally, stars cannot touch each other, not even diagonally (surrounded by points/empty spaces `p`).

## Project Structure
The project is divided into three main Prolog files:
* **`projecto.pl`**: The core of the solver. It contains the main recursive loop (`resolve/2`) and the logical deduction rules used to solve the puzzle.
* **`codigoAuxiliar.pl`**: An auxiliary file containing helper predicates to manipulate the grid, extract coordinates for rows, columns, and irregular regions, and define base topological patterns.
* **`puzzles.pl`**: A knowledge base containing initial board states, region definitions (for both 9x9 and 4x4 grids), and their corresponding solutions.

## Key Features & Deduction Rules
The solver uses a purely deductive approach (without brute-force guessing) by iteratively applying a set of logical rules until the puzzle is completed:
* **Constraint Satisfaction (`fechaListaCoordenadas/2`):** Checks rows, columns, and regions to see if the required number of stars is already met. If a region has 2 stars, all remaining empty cells are filled with dots (`p`). If a region has 1 star and only 1 empty cell left, it forces a star into that cell.
* **Adjacency Rules (`inserePontosVolta/2`):** Whenever a star is placed, the program automatically surrounds it with dots in all 8 adjacent directions (horizontal, vertical, and diagonal), preventing invalid star placements.
* **Pattern Recognition (`aplicaPadroes/2`):** Detects specific geometric sequences of empty cells (such as "Pattern I" and "Pattern T") and applies immediate logical deductions to place stars and dots correctly based on the puzzle's constraints.
* **Iterative Solver (`resolve/2`):** A recursive engine that continually sweeps the board, applying constraints and patterns. It counts the number of unsolved variables before and after each sweep, halting when the board is fully solved (zero variables changed).

## How to Run
To run the solver, you will need a Prolog environment such as **SWI-Prolog**.

1. Load the main project file in the SWI-Prolog terminal:
   ```prolog
   ?- [projecto].

2. Query the regions and the initial board, then call the solver and visualize the result. For example, to solve puzzle 9-1:
   ```Prolog
   ?- regioes(9-1, R), inicial(9, T), resolve(R, T), visualiza(T).

## License

MIT License © 2025 Guilherme Marques.
