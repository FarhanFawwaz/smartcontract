// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HelloWorld {

    string private message;
    address public owner;
    uint public updateCount;

    // Constructor
    constructor(string memory _message) {
        message = _message;
        owner = msg.sender;
    }

    // Modifier untuk hanya owner
    modifier onlyOwner() {
        require(msg.sender == owner, "Bukan owner!");
        _;
    }

    // View message
    function getMessage() public view returns (string memory) {
        return message;
    }

    // Update message (hanya owner)
    function setMessage(string memory _newMessage) public onlyOwner {
        message = _newMessage;
        updateCount++; // hitung berapa kali diubah
    }

    // Fungsi tambahan 1: cek siapa owner
    function getOwner() public view returns (address) {
        return owner;
    }

    // Fungsi tambahan 2: reset message
    function resetMessage() public onlyOwner {
        message = "Default Message";
    }

    // Fungsi tambahan 3: jumlah update
    function getUpdateCount() public view returns (uint) {
        return updateCount;
    }
}