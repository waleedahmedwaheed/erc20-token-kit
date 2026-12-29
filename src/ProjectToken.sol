// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title ProjectToken
/// @notice ERC-20 token with owner minting and holder burning.
contract ProjectToken is ERC20, ERC20Burnable, Ownable {
    uint256 public immutable maxSupply;

    error MaxSupplyExceeded();
    error ZeroAddress();

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 initialSupply,
        uint256 maxSupply_,
        address owner_
    ) ERC20(name_, symbol_) Ownable(owner_) {
        if (owner_ == address(0)) revert ZeroAddress();
        if (initialSupply > maxSupply_) revert MaxSupplyExceeded();
        maxSupply = maxSupply_;
        if (initialSupply > 0) {
            _mint(owner_, initialSupply);
        }
    }

    function mint(address to, uint256 amount) external onlyOwner {
        if (to == address(0)) revert ZeroAddress();
        if (totalSupply() + amount > maxSupply) revert MaxSupplyExceeded();
        _mint(to, amount);
    }
}
