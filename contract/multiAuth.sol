// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;

contract MultiAuth {
    address[] public owners;
    mapping(address => bool) public isOwner;
    uint public required;

    modifier onlyOwner() {
        require(isOwner[msg.sender],"not the owner");
        _;
    }


    struct Transaction {
        address to;
        uint value;
        bytes data;
        bool executed;
        uint numConfirmations;

    }

    Transaction[] public transactions;

    mapping(uint => mapping(address => bool)) public isConfirmed;
    // for owner confirm this transaction

    constructor(address[] memory _owners, uint _required) {
       
       required  = _required;
       
       for (uint i = 0; i < _owners.length; i++) {
        isOwner[_owners[i]] = true;

        owners.push(_owners[i]);
       }
    }

    function submitTransaction(address _to, uint _value, bytes memory _data)public onlyOwner {
        transactions.push(Transaction({
            to: _to,
            value: _value,
            data: _data,
            executed: false,
            numConfirmations: 0

        }));
    }

    function confirmTransaction(uint _txIndex) public onlyOwner {
        require(!isConfirmed[_txIndex][msg.sender],"already confirmed");

        isConfirmed[_txIndex][msg.sender] = true;
        transactions[_txIndex].numConfirmations++;

    }

    function executeTransaction(uint _txIndex) public onlyOwner {
        Transaction storage txn = transactions[_txIndex];

        require(txn.numConfirmations >= required, "Not enough approvals");
        require(!txn.executed,"already executed");

        txn.executed = true;

        (bool success, ) = txn.to.call{value: txn.value}(txn.data);
        require(success,"tx failed");
    }

    receive() external payable {}
}
