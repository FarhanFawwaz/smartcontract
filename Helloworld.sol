// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HelloWorld {

    // State variable untuk menyimpan pesan
    string private message;

    // Constructor untuk set pesan awal saat deploy
    constructor(string memory _message) {
        message = _message;
    }

    // Fungsi view untuk membaca pesan
    function getMessage() public view returns (string memory) {
        return message;
    }

    // Fungsi update untuk mengubah pesan
    function setMessage(string memory _newMessage) public {
        message = _newMessage;
    }
}