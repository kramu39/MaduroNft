// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/MaduroNft.sol";

contract MaduroNftTest is Test {
    MaduroNft nft;
    address alice = address(0x1);
    address bob   = address(0x2);

    function setUp() public {
        nft = new MaduroNft();
    }

    function testOwnerIsDeployer() public {
        assertEq(nft.owner(), address(this));
    }

    function testOwnerCanMintAndTokenURI() public {
        string memory uri = "ipfs://QmExampleMetadata";
        uint256 id = nft.safeMint(alice, uri);
        assertEq(nft.ownerOf(id), alice);
        assertEq(nft.tokenURI(id), uri);
    }

    function testNonOwnerCannotMint() public {
        vm.prank(bob);
        vm.expectRevert(bytes("Ownable: caller is not the owner"));
        nft.safeMint(bob, "ipfs://QmNope");
    }

    function testTokenIdsAutoIncrement() public {
        uint256 id1 = nft.safeMint(alice, "ipfs://one");
        uint256 id2 = nft.safeMint(alice, "ipfs://two");
        assertEq(id1 + 1, id2);
    }
}
