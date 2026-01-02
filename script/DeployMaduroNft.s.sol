// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../src/MaduroNft.sol";

contract DeployMaduroNft is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY"); // expects private key in env, e.g. 0x...
        vm.startBroadcast(pk);

        MaduroNft nft = new MaduroNft();
        // Optional: mint a sample token
        // nft.safeMint(msg.sender, "ipfs://QmSampleMetadata");

        vm.stopBroadcast();
    }
}
