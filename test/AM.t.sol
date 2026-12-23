// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {AM} from "../src/AM.sol";

contract AMTest is Test {
    AM internal token;
    address internal deployer;
    address internal alice;
    address internal bob;

    uint256 internal constant INITIAL_SUPPLY = 1_000_000 * 10 ** 18;

    function setUp() public {
        deployer = makeAddr("deployer");
        alice = makeAddr("alice");
        bob = makeAddr("bob");

        vm.prank(deployer);
        token = new AM();
    }

    function testMetadata() public view {
        assertEq(token.name(), "AM");
        assertEq(token.symbol(), "AMK");
        assertEq(token.decimals(), 18);
    }

    function testInitialSupplyIsMintedToDeployer() public view {
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
        assertEq(token.balanceOf(deployer), INITIAL_SUPPLY);
        assertEq(token.balanceOf(alice), 0);
    }

    function testInitialSupplyConstantMatchesSupply() public view {
        assertEq(token.INITIAL_SUPPLY(), INITIAL_SUPPLY);
    }

    function testTransfer() public {
        uint256 amount = 250 * 10 ** 18;

        vm.prank(deployer);
        assertTrue(token.transfer(alice, amount));

        assertEq(token.balanceOf(deployer), INITIAL_SUPPLY - amount);
        assertEq(token.balanceOf(alice), amount);
    }

    function testTransferEmitsEvent() public {
        uint256 amount = 1 * 10 ** 18;

        vm.expectEmit(true, true, false, true);
        emit IERC20.Transfer(deployer, alice, amount);

        vm.prank(deployer);
        token.transfer(alice, amount);
    }

    function testTransferRevertsWhenBalanceIsInsufficient() public {
        uint256 amount = 1;

        vm.prank(alice);
        vm.expectRevert();
        token.transfer(deployer, amount);
    }

    function testApproveAndTransferFrom() public {
        uint256 allowanceAmount = 100 * 10 ** 18;
        uint256 transferAmount = 40 * 10 ** 18;

        vm.prank(deployer);
        assertTrue(token.approve(alice, allowanceAmount));
        assertEq(token.allowance(deployer, alice), allowanceAmount);

        vm.prank(alice);
        assertTrue(token.transferFrom(deployer, bob, transferAmount));

        assertEq(token.allowance(deployer, alice), allowanceAmount - transferAmount);
        assertEq(token.balanceOf(deployer), INITIAL_SUPPLY - transferAmount);
        assertEq(token.balanceOf(bob), transferAmount);
        assertEq(token.balanceOf(alice), 0);
    }

    function testTransferFromRevertsWhenAllowanceIsInsufficient() public {
        vm.prank(deployer);
        token.approve(alice, 10);

        vm.prank(alice);
        vm.expectRevert();
        token.transferFrom(deployer, bob, 11);
    }

    function testTransferToZeroAddressReverts() public {
        vm.prank(deployer);
        vm.expectRevert();
        token.transfer(address(0), 1);
    }

    function testFuzzTransfer(address recipient, uint256 amount) public {
        vm.assume(recipient != address(0));
        vm.assume(recipient != deployer);
        amount = bound(amount, 0, INITIAL_SUPPLY);

        vm.prank(deployer);
        assertTrue(token.transfer(recipient, amount));

        assertEq(token.balanceOf(deployer), INITIAL_SUPPLY - amount);
        assertEq(token.balanceOf(recipient), amount);
    }
}
