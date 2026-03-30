// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import "remix_tests.sol";
import "remix_accounts.sol";
import "../contracts/MyNFT.sol";

contract MyNFTTest {
    MyNFT nft;
    address acc0;
    address acc1;

    function beforeAll() public {
        acc1 = TestsAccounts.getAccount(1); 
        
       
        nft = new MyNFT(address(this));
    }


    function testMetadata() public {
        Assert.equal(nft.name(), "MyCollectible", "Wrong name");
        Assert.equal(nft.symbol(), "MC", "Wrong symbol");
    }

   
    function testMinting() public {
       
        nft.safeMint(acc1);
        
        Assert.equal(nft.ownerOf(0), acc1, "Token ID 0 should belong to acc1");
        Assert.equal(nft.balanceOf(acc1), 1, "acc1 should have 1 NFT");
    }

   
    function testTokenIdIncrement() public {
        nft.safeMint(acc1);
        Assert.equal(nft.ownerOf(1), acc1, "Token 1 should belong to Test contract");
    }

   
    function testOwnership() public {
        Assert.equal(nft.owner(), address(this), "Test contract must be the owner");
    }
}