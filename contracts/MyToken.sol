// SPDX-License-Identifier: MIT

pragma solidity ^0.8.34;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MyToken is ERC20, Ownable {
    constructor(address account, address initialOwner)
        ERC20("MyToken", "MTK") 
        Ownable(initialOwner) {
            _mint(account, 1000000 * (10 ** decimals()));
        }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}


