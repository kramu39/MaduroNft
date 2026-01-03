// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "openzeppelin-contracts/token/ERC721/ERC721.sol";
import "openzeppelin-contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "openzeppelin-contracts/access/Ownable.sol";

/// @title MaduroNft — simple, secure ERC721 collectible
/// @notice Only the owner can mint. Uses auto-incrementing token ids and supports token URI storage.
contract MaduroNft is ERC721, ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    constructor() ERC721("MaduroNft", "MADURO") Ownable(msg.sender) {
        _nextTokenId = 1; // start IDs at 1
    }

    /// @notice Mint a new token to `to` with `uri`. Only owner.
    /// @param to recipient address
    /// @param uri metadata URI (IPFS or HTTPS)
    function safeMint(address to, string calldata uri) external onlyOwner returns (uint256) {
        uint256 tokenId = _nextTokenId;
        _nextTokenId = tokenId + 1;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
        return tokenId;
    }

    /// @dev tokenURI implementation from ERC721URIStorage
    function tokenURI(uint256 tokenId) public view override(ERC721, ERC721URIStorage) returns (string memory) {
        return super.tokenURI(tokenId);
    }

    /// @dev supportsInterface override to resolve diamond inheritance
    function supportsInterface(bytes4 interfaceId) public view override(ERC721, ERC721URIStorage) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
