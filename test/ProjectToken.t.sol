// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {ProjectToken} from "../src/ProjectToken.sol";

contract ProjectTokenTest is Test {
    ProjectToken internal token;
    address internal owner = address(0xA11CE);
    address internal alice = address(0xB0B);

    function setUp() public {
        token = new ProjectToken("Project Token", "PRJ", 1_000 ether, 5_000 ether, owner);
    }

    function testInitialSupplyGoesToOwner() public view {
        assertEq(token.balanceOf(owner), 1_000 ether);
        assertEq(token.totalSupply(), 1_000 ether);
        assertEq(token.maxSupply(), 5_000 ether);
    }

    function testOwnerCanMintWithinCap() public {
        vm.prank(owner);
        token.mint(alice, 250 ether);
        assertEq(token.balanceOf(alice), 250 ether);
    }

    function testMintRevertsAboveCap() public {
        vm.prank(owner);
        vm.expectRevert(ProjectToken.MaxSupplyExceeded.selector);
        token.mint(alice, 4_001 ether);
    }

    function testHolderCanBurn() public {
        vm.prank(owner);
        token.transfer(alice, 100 ether);
        vm.prank(alice);
        token.burn(40 ether);
        assertEq(token.balanceOf(alice), 60 ether);
        assertEq(token.totalSupply(), 960 ether);
    }
}
