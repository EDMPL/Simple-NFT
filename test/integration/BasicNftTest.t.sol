// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {BasicNft} from "src/BasicNft.sol";
import {DeployBasicNft} from "script/DeployBasicNft.s.sol";

contract BasicNFTTest is Test{
    BasicNft basicNft;
    DeployBasicNft public deployer;
    address public USER = makeAddr("user");
    string public constant CHIN = "ipfs://ipfs/bafkreicqqr7cezhuwic5kgyzju5kf6q6t5isxhemjt5pxuxfu2j4lousny";

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testIfNameIsCorrect() public view {
        string memory expectedName = "Chinchilla";
        string memory actualName = basicNft.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));
    }

    function testCanMintAndCreateBalance() public {
        vm.prank(USER);
        basicNft.mintNft(CHIN);

        assert(basicNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(CHIN)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}