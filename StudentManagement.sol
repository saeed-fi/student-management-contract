// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Student information manager (Assignment 4, Section B)
contract StudentManagement {
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    event StudentAdded(uint id, string name, uint age, string department);
    event StudentUpdated(uint id, string name, uint age, string department);

    modifier studentExists(uint _id) {
        require(exists[_id], "Student does not exist");
        _;
    }

    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!exists[_id], "Student already exists");
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");

        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;

        emit StudentAdded(_id, _name, _age, _department);
    }

    function updateStudent(uint _id, string memory _name, uint _age, string memory _department)
        public
        studentExists(_id)
    {
        require(bytes(_name).length > 0, "Name is required");
        require(_age > 0, "Age must be greater than 0");
        require(bytes(_department).length > 0, "Department is required");

        students[_id] = Student(_id, _name, _age, _department);

        emit StudentUpdated(_id, _name, _age, _department);
    }

    function getStudent(uint _id)
        public
        view
        studentExists(_id)
        returns (uint id, string memory name, uint age, string memory department)
    {
        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}
