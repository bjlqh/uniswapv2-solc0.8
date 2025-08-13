// SPDX-License-Identifier: GPL-3.0-or-later
pragma solidity ^0.8.4;

import "forge-std/console.sol";
import {Test} from "forge-std/Test.sol";
import {UniswapV2Factory} from "../contracts/UniswapV2Factory.sol";
import {ERC20} from "../contracts/test/ERC20.sol";

contract UniswapV2FactoryTest is Test {
    UniswapV2Factory factory;
    ERC20 tokenA;
    ERC20 tokenB;

    function setUp() public {
        factory = new UniswapV2Factory(address(this));
        tokenA = new ERC20("Token A", "TKA", 1000 * 1e18);
        tokenB = new ERC20("Token B", "TKB", 1000 * 1e18);
    }

    function testCreatePair() public {
        address pair = factory.createPair(address(tokenA), address(tokenB));
        assertTrue(pair != address(0));
        console.log("pair address: ", pair);
        console.log("all pair length: ",factory.allPairsLength());
        assertEq(factory.allPairsLength(), 1);
    }
}