# Lottery or Raffle

## Project Description
Lottery or Raffle is a simple Ethereum smart contract that allows multiple participants to join a lottery by paying a fixed ticket price, after which the contract owner can select a winner who receives the entire collected prize pool. The project demonstrates core Solidity concepts such as payable functions, events, basic access control, and simple pseudo-random winner selection. 

## Project Vision
The vision of Lottery or Raffle is to serve as an educational starting point for understanding how decentralized lotteries and raffles can be implemented on a blockchain. It aims to be clean, minimal, and easy to extend so developers can experiment with more advanced features like verifiable randomness, automation, and richer game mechanics. 

## Key Features
- Fixed ticket price entry model enforced by a payable enter function.  
- Owner-controlled winner selection that transfers the full contract balance to the winning address.  
- Ability for the owner to open or close the lottery to control when players are allowed to enter.  
- Events to track player entries, winner selection, and lottery status changes on-chain.  
- Simple view function to read the current number of participants in the lottery. 

## Future Scope
- Integrate verifiable randomness (e.g., using oracle-based randomness) instead of simple pseudo-random logic.  
- Add time-based rounds, automatic draws, and scheduled lotteries using automation services.  
- Support multiple concurrent lotteries or raffles with varying ticket prices and prize structures.  
- Build a frontend dApp for users to easily enter, monitor, and verify lottery results.  
- Extend access control and governance so a DAO or community can manage and operate the lottery. 


Contract Address : 0xf8e81D47203A594245E36C48e151709F0C19fBe8

<img width="960" height="540" alt="image" src="https://github.com/user-attachments/assets/e0bf386f-df18-444a-a414-7d2407eeba64" />
