// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract MyMultiToken is ERC1155, Ownable {
    uint256 public constant GOLD = 0;
    uint256 public constant SWORD = 1;
    uint256 public constant UNIQUE_SHIELD = 2;

    constructor(address initialOwner) 
        ERC1155("https://example.com/metadata/{id}.json") 
        Ownable(initialOwner) 
    {
        _mint(initialOwner, GOLD, 10**18, "");        
        _mint(initialOwner, SWORD, 100, "");          
        _mint(initialOwner, UNIQUE_SHIELD, 1, "");    
    }

   
    function mint(address to, uint256 id, uint256 amount, bytes memory data) public onlyOwner {
        _mint(to, id, amount, data);
    }

    
    function mintBatch(address to, uint256[] memory ids, uint256[] memory amounts, bytes memory data) public onlyOwner {
        _mintBatch(to, ids, amounts, data);
    }
}