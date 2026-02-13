// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Attendance {
    struct Student {
        string name;
        uint8 age;
        bool present;
    }

    Student[] public students;

    event StudentAdded(uint256 indexed id, string name);
    event AttendanceUpdated(uint256 indexed id, bool present);

    function addStudent(string memory _name, uint8 _age) public {
        students.push(Student(_name, _age, false));
        emit StudentAdded(students.length - 1, _name);
    }

    function updateAttendance(uint256 _id, bool _present) public {
        require(_id < students.length, "Student does not exist");
        students[_id].present = _present;
        emit AttendanceUpdated(_id, _present);
    }

    function getStudentCount() public view returns (uint256) {
        return students.length;
    }
}