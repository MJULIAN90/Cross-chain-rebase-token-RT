//SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {Vault} from "../src/Vault.sol";

contract DepositScript is Script {
  uint256 private constant SEND_VALUE = 0.01 ether;

  function depositFunds(address vault) public {
    Vault(payable(vault)).deposit{value: SEND_VALUE}();
  }

  function run(address vault) external payable {
    depositFunds(vault);
  }
}

contract ReedeemScript is Script {
  function redeemFunds(address vault) public {
    Vault(payable(vault)).redeem(type(uint256).max);
  }

  function run(address _vault) external {
    redeemFunds(_vault);
  }
}