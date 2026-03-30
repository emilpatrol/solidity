// SPDX-License-Identifier: MIT

pragma solidity ^0.8.34;

import "remix_tests.sol";
import "remix_accounts.sol";
import "../contracts/MyMultiToken.sol";
import "@openzeppelin/contracts/token/ERC1155/utils/ERC1155Holder.sol";

contract MultiTokenTest is ERC1155Holder {
    MyMultiToken multiToken;
    address acc0;

    function beforeAll() public {
        acc0 = TestsAccounts.getAccount(0);
        multiToken = new MyMultiToken(address(this));
    }

    function testInitialBalances() public {
        Assert.equal(multiToken.balanceOf(address(this), 0), 10**18, "Gold balance incorrect");
        Assert.equal(multiToken.balanceOf(address(this), 2), 1, "Shield balance should be 1");
    }

    function testBatchMint() public {
        uint256[] memory ids = new uint256[](2);
        ids[0] = 0; 
        ids[1] = 1; 
        
        uint256[] memory amounts = new uint256[](2);
        amounts[0] = 500;
        amounts[1] = 10;

        multiToken.mintBatch(acc0, ids, amounts, "");
        Assert.equal(multiToken.balanceOf(acc0, 1), 10, "Swords should be 110 (100+10)");
    }
}