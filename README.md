# MultiAuth - Multi Signature Wallet Smart Contract

##  Overview
MultiAuth is a simple Multi-Signature Wallet Smart Contract built using Solidity.  
The contract allows multiple owners to manage funds together securely.

A transaction can only be executed after receiving the required number of confirmations from owners.

##  Features

- Multiple wallet owners
- Submit transactions
- Confirm transactions
- Execute transactions after required approvals
- Secure ETH transfer using `call()`
- Transaction confirmation tracking
- Receive ETH directly into contra

##  Tech Stack

- Solidity
- Remix IDE
- Ethereum Virtual Machine (EVM)

##  Workflow

1. Deploy contract with owners and required confirmations  
2. Send ETH to contract  
3. Submit transaction  
4. Confirm transaction  
5. Execute transaction

##  Security Concepts Learned

- Access Control using Modifiers  
- Multi-owner Authorization  
- Transaction Validation  
- Secure ETH Transfer  
- State Management  



##  Learning Outcome

This project helped me understand:

- Structs  
- Mappings  
- Modifiers  
- Events  
- Smart contract transaction flow  
- Decentralized wallet architecture
