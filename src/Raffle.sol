// Layout of Contract:
// version
// imports
// errors
// interfaces, libraries, contracts
// Type declarations
// State variables
// Events
// Modifiers
// Functions

// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// view & pure functions

// SPDX License Identifier: MIT
pragma solidity ^0.8.19;

import {VRFCoordinatorV2Interface} from "chainlink/src/v0.8/vrf/interfaces/VRFCoordinatorV2Interface.sol";
import {VRFConsumerBaseV2} from "chainlink/src/v0.8/vrf/VRFConsumerBaseV2.sol";

    /*
    * @title A sample Raffle contract
    * @author Patrick Collins
    * @notice This contract is for creating a simple Raffle
    * @dev Implements ChainLink VRFv2.5
    */
contract Raffle is VRFConsumerBaseV2 {
    error SendMoreToEnterRaffle();
    uint256 private immutable i_entranceFee;
    uint256 private immutable i_interval;
    address payable[] private s_players;
    uint256 private s_lastTimestamp;

    /* events */
    event RaffleEntered(address indexed player);

    constructor(uint256 entranceFee, uint256 interval, address vrfCoordinator){
        VRFConsumerBaseV2Plus(vrfCoordinator){
            i_entranceFee = entranceFee;
            i_interval = interval;
            s_lastTimeStamp = block.timestamp;
            i_vrfCoordinator = vrfCoordinator;
        }
    } 

    function enterRaffle() external payable {
        // require(msg.value >= i_entranceFee, "NOT Enough ETH sent!");
        if (msg.value < i_entranceFee) {
            revert SendMoreToEnterRaffle();
        }
        s_players.push(payable(msg.sender));
        emit RaffleEntered(msg.sender);
    }

    function pickWinner() external {
        if block.timestamp - s_lastTimestamp < i_interval {
            revert();
        }

        // Get our Random Number
        // Request RNG
        // Get RNG
    }

    function getEntranceFee() external view returns(uint256){
        return i_entranceFee; 
    }
}