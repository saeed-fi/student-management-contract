# Introduction to Blockchain Technology: Assignment 4, Section B

A Solidity smart contract that manages student information.

## Features
- `Student` struct with `id`, `name`, `age` and `department`
- `addStudent` adds a new student and rejects duplicate IDs
- `updateStudent` updates an existing student only
- `getStudent` returns an existing student's details
- Events are emitted when a student is added or updated

## Run in Remix
1. Open `StudentManagement.sol` in https://remix.ethereum.org
2. Compile with Solidity 0.8.20 or later
3. Deploy using a Remix VM environment
4. Call `addStudent`, `getStudent`, `updateStudent`, then `getStudent` again
