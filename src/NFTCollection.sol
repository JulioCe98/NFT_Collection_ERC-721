// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

contract NFTCollection is ERC721 {
    using Strings for uint256;

    uint currentTokenId = 0;
    uint nftCollectionMaxSupply;
    string baseURIOfCollection;

    event onMintNFT(uint tokenId);

    constructor(
        string memory name_,
        string memory symbol_,
        uint nftCollectionMaxSupply_,
        string memory baseURI_
    ) ERC721(name_, symbol_) {
        nftCollectionMaxSupply = nftCollectionMaxSupply_;
        baseURIOfCollection = baseURI_;
    }

    function getCurrentTokenId() public view returns (uint tokenId) {
        tokenId = currentTokenId;
    }

    function mintNft() public {
        require(currentTokenId < nftCollectionMaxSupply, "Sold out");
        _safeMint(msg.sender, currentTokenId);

        emit onMintNFT(currentTokenId);

        currentTokenId++;
    }

    function _baseURI() internal view virtual override returns (string memory) {
        return baseURIOfCollection;
    }

    function tokenURI(
        uint256 tokenId
    ) public view virtual override returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return
            bytes(baseURI).length > 0
                ? string.concat(baseURI, tokenId.toString(), ".json")
                : "";
    }
}
