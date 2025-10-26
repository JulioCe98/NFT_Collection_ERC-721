// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {NFTCollection} from "../src/NFTCollection.sol";

contract DeployNFTCollection is Script {
    function run() external returns (NFTCollection) {
        uint deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name = "NFT Collection";
        string memory symbol = "NFTCJ";
        uint nftCollectionMaxSupply = 10;
        string
            memory baseURI = "ipfs://bafybeihfl2kd6foknqgfp3xyvclzn7leltt7mc2uobs4njm3c6nqd27b2q/";

        NFTCollection nftCollection = new NFTCollection(
            name,
            symbol,
            nftCollectionMaxSupply,
            baseURI
        );

        vm.stopBroadcast();
        return nftCollection;
    }
}
