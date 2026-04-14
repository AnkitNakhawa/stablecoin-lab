pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract testUSD is ERC20, Ownable {
    constructor() ERC20("Test USD", "TUSD") Ownable(msg.sender) {}

    function mint(address to, uint256 amt) public onlyOwner {
        _mint(to, amt);
    }

    function burn(uint256 amt) public {
        _burn(msg.sender, amt);
    }
}