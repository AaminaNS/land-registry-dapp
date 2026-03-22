// SPDX-License-Identifier: MIT
pragma solidity >=0.4.21 <0.7.0;

contract Hello {
    string public message = "Hello from blockchain!";

    function setMessage(string memory newMessage) public {
        message = newMessage;
    }

    function getMessage() public view returns (string memory) {
        return message;
    }
}