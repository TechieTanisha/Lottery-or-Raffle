// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Lottery or Raffle
/// @notice Simple lottery where players pay a fixed fee to enter and the owner picks a winner.
contract LotteryOrRaffle {
    address public owner;
    address[] public players;
    uint256 public ticketPrice;
    bool public isOpen;

    event Entered(address indexed player);
    event WinnerPicked(address indexed winner, uint256 amount);
    event LotteryStatusChanged(bool isOpen);

    constructor() {
        owner = msg.sender;
        ticketPrice = 0.01 ether; // fixed ticket price
        isOpen = true;
    }

    /// @notice Enter the lottery by paying exactly ticketPrice.
    function enterLottery() external payable {
        require(isOpen, "Lottery closed");
        require(msg.value == ticketPrice, "Incorrect ticket price");
        players.push(msg.sender);
        emit Entered(msg.sender);
    }

    /// @notice Owner picks a pseudo-random winner and sends them the pot.
    function pickWinner() external {
        require(msg.sender == owner, "Only owner");
        require(players.length > 0, "No players");

        uint256 random = uint256(
            keccak256(
                abi.encodePacked(block.prevrandao, block.timestamp, players.length)
            )
        );
        uint256 index = random % players.length;
        address winner = players[index];

        uint256 prize = address(this).balance;
        delete players;

        (bool ok, ) = payable(winner).call{value: prize}("");
        require(ok, "Payout failed");

        emit WinnerPicked(winner, prize);
    }

    /// @notice Owner can open or close the lottery for new entries.
    function setLotteryStatus(bool _isOpen) external {
        require(msg.sender == owner, "Only owner");
        isOpen = _isOpen;
        emit LotteryStatusChanged(_isOpen);
    }

    /// @notice View number of players currently in the lottery.
    function getPlayerCount() external view returns (uint256) {
        return players.length;
    }
}

