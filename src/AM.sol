// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @title AM
/// @notice A minimal ERC-20 token with a fixed initial supply.
contract AM is ERC20 {
    uint256 public constant INITIAL_SUPPLY = 1_000_000 * 10 ** 18;

    constructor() ERC20("AM", "AMK") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}
