// SPDX-License-Identifier: MIT

pragma solidity ^0.8.34;

import "remix_tests.sol"; 
import "remix_accounts.sol";
import "../contracts/MyToken.sol";

contract MyTokenTest {
    MyToken token;
    address acc0;
    address acc1;

    function beforeAll() public {
        acc0 = TestsAccounts.getAccount(0); 
        acc1 = TestsAccounts.getAccount(1); 
        token = new MyToken(address(this), acc0);
    }

   
    function testInitialSupply() public {
        uint256 expected = 1000000 * (10 ** uint256(token.decimals()));
        Assert.equal(token.balanceOf(address(this)), expected, "Test contract should have 1M tokens");
    }

   
    function testTransfer() public {
        uint256 amount = 100 * (10 ** uint256(token.decimals()));
        token.transfer(acc1, amount);
        Assert.equal(token.balanceOf(acc1), amount, "Recipient should receive tokens");
    }

   
    function testMintByNonOwnerShouldFail() public {
        try token.mint(acc1, 500) {
            Assert.ok(false, "Should have failed because sender is not owner");
        } catch {
            Assert.ok(true, "Successfully reverted non-owner mint");
        }
    }
}