// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "forge-std/Test.sol";
import "../src/NFTCollection.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

contract NFTCollectionTest is Test {
    using Strings for uint256;

    NFTCollection nftCollection;

    string name = "NFT Collection";
    string symbol = "NFTCJ";
    uint nftCollectionMaxSupply = 2;
    string baseURI =
        "ipfs://bafybeihfl2kd6foknqgfp3xyvclzn7leltt7mc2uobs4njm3c6nqd27b2q/";

    address randomUser = vm.addr(1);

    function setUp() public {
        nftCollection = new NFTCollection(
            name,
            symbol,
            nftCollectionMaxSupply,
            baseURI
        );
    }

    function testMintNft() public {
        vm.startPrank(randomUser);

        uint currentTokenIdBeforeMint = nftCollection.getCurrentTokenId();
        assert(currentTokenIdBeforeMint == 0);

        nftCollection.mintNft();

        uint currentTokenIdAfterMint = nftCollection.getCurrentTokenId();
        assert(currentTokenIdAfterMint == 1);

        vm.stopPrank();
    }

    function testCantMintMoreNft() public {
        vm.startPrank(randomUser);

        uint currentTokenIdBeforeMint = nftCollection.getCurrentTokenId();
        assert(currentTokenIdBeforeMint == 0);

        nftCollection.mintNft();

        uint firstMintTokenId = nftCollection.getCurrentTokenId();
        assert(firstMintTokenId == 1);

        nftCollection.mintNft();

        uint secondMintTokenId = nftCollection.getCurrentTokenId();
        assert(secondMintTokenId == 2);

        vm.expectRevert("Sold out");
        nftCollection.mintNft();

        vm.stopPrank();
    }

    function testTokenUri() public {
        vm.startPrank(randomUser);

        nftCollection.mintNft();

        uint tokenId = 0;
        string memory contractTokenUri = nftCollection.tokenURI(tokenId);

        string memory expectedTokenUri = string.concat(
            baseURI,
            tokenId.toString(),
            ".json"
        );

        assert(
            keccak256(bytes(contractTokenUri)) ==
                keccak256(bytes(expectedTokenUri))
        );

        vm.stopPrank();
    }
}
