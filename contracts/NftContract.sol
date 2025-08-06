// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract NftContract is ERC721, ERC721URIStorage, Ownable {
    uint256 private _tokenIds;
    
    uint256 public constant MAX_SUPPLY = 10000;
    uint256 public mintPrice = 0.01 ether;
    uint256 public maxMintsPerTx = 10;
    string private _contractURI;
    string private _baseTokenURI;
    bool public mintingEnabled = true;
    
    constructor(
        string memory name,
        string memory symbol,
        string memory contractURI_,
        string memory baseTokenURI_
    ) ERC721(name, symbol) Ownable(msg.sender) {
        _contractURI = contractURI_;
        _baseTokenURI = baseTokenURI_;
    }
    
    function mintTo(address to, string memory tokenURI_) public onlyOwner {
        require(_tokenIds < MAX_SUPPLY, "Max supply reached");
        
        _tokenIds++;
        uint256 newTokenId = _tokenIds;
        
        _safeMint(to, newTokenId);
        _setTokenURI(newTokenId, tokenURI_);
    }
    
    function mint(uint256 quantity) public payable {
        require(mintingEnabled, "Minting is disabled");
        require(quantity > 0 && quantity <= maxMintsPerTx, "Invalid quantity");
        require(_tokenIds + quantity <= MAX_SUPPLY, "Would exceed max supply");
        require(msg.value >= mintPrice * quantity, "Insufficient payment");
        
        for (uint256 i = 0; i < quantity; i++) {
            _tokenIds++;
            uint256 newTokenId = _tokenIds;
            _safeMint(msg.sender, newTokenId);
        }
    }

    function totalSupply() public view returns (uint256) {
        return _tokenIds;
    }

    function contractURI() public view returns (string memory) {
        return _contractURI;
    }

    function setContractURI(string memory contractURI_) public onlyOwner {
        _contractURI = contractURI_;
    }

    function setBaseURI(string memory baseTokenURI_) public onlyOwner {
        _baseTokenURI = baseTokenURI_;
    }

    function _baseURI() internal view virtual override returns (string memory) {
        return _baseTokenURI;
    }

    function setMintPrice(uint256 newPrice) public onlyOwner {
        mintPrice = newPrice;
    }

    function setMaxMintsPerTx(uint256 newMax) public onlyOwner {
        maxMintsPerTx = newMax;
    }

    function toggleMinting() public onlyOwner {
        mintingEnabled = !mintingEnabled;
    }

    function withdraw() public onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds to withdraw");
        
        (bool success, ) = payable(owner()).call{value: balance}("");
        require(success, "Withdrawal failed");
    }
    
    function tokenURI(uint256 tokenId) 
        public 
        view 
        virtual 
        override(ERC721, ERC721URIStorage) 
        returns (string memory) 
    {
        return super.tokenURI(tokenId);
    }
    
    function supportsInterface(bytes4 interfaceId)
        public
        view
        virtual
        override(ERC721, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
    
    function _update(address to, uint256 tokenId, address auth)
        internal
        virtual
        override(ERC721)
        returns (address)
    {
        return super._update(to, tokenId, auth);
    }
    
    function _increaseBalance(address account, uint128 value)
        internal
        virtual
        override(ERC721)
    {
        super._increaseBalance(account, value);
    }
}