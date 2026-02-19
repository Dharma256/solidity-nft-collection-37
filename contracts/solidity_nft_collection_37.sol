// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Solidity_Nft_Collection_37
/// @notice A (4, 6) Execute smart contract for solidity-nft-collection-37
/// @author Generated for Dharma256
contract Solidity_Nft_Collection_37 {
    string public constant NAME = "Solidity_Nft_Collection_37";
    string public constant VERSION = "1.0.0";
    address public owner;

    event Initialized(address indexed owner);
    event ExecuteOccurred(address indexed user, uint256 value);

    constructor() {
        owner = msg.sender;
        emit Initialized(owner);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    function Execute(uint256 value) external {
        emit ExecuteOccurred(msg.sender, value);
    }

    function withdraw() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
