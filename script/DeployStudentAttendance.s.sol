// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/StudentAttendance.sol";

contract DeployStudentAttendance is Script {
    function run() external returns (StudentAttendance deployed) {
        // reads PRIVATE_KEY from env
        uint256 pk = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(pk);
        deployed = new StudentAttendance();
        vm.stopBroadcast();
    }
}
