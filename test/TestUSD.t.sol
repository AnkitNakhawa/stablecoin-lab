// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {testUSD} from "../src/TestUSD.sol";

contract TestUSDTest is Test {
    testUSD public token;
    address owner = address(this);
    address alice = address(0x1);
    address bob = address(0x2);

    function setUp() public {
        token = new testUSD();
    }

    function testMint() public {
        token.mint(alice, 1000e18);
        assertEq(token.balanceOf(alice), 1000e18);
    }

    function testTransfer() public {
        token.mint(alice, 1000e18);
        vm.prank(alice);
        assertTrue(token.transfer(bob, 500e18));
        assertEq(token.balanceOf(bob), 500e18);
    }

    function testBurn() public {
        token.mint(alice, 1000e18);
        vm.prank(alice);
        token.burn(300e18);
        assertEq(token.balanceOf(alice), 700e18);
    }
}