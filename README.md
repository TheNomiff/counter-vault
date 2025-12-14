# CounterVault

## About the Project

CounterVault is a **minimal owner-controlled smart contract** built to solidify Solidity fundamentals without relying on tutorials.
The goal of this project is not complexity, but **clarity** — understanding how deployment, state changes, permissions, and transactions actually work on-chain.

This project was built using **Foundry + VS Code**, deployed via scripts, interacted with using `cast`, and security-tested by simulating an attacker account.

---

## What This Project Demonstrates

* Writing a smart contract from scratch (no copy-paste tutorials)
* Owner-only access control using a modifier
* Custom errors for gas-efficient reverts
* Deploying contracts using Foundry scripts
* Sending transactions and reading state via CLI
* Verifying security by attempting unauthorized access

---

## Contract Overview: `CounterVault.sol`

### Purpose

A simple on-chain counter where:

* Anyone can **read** the counter value
* Only the **owner** can modify the counter
* Unauthorized users are reverted with a custom error

---

### Key Concepts Used

* `immutable` owner
* `modifier` for access control
* `custom error` instead of string-based require
* Separation of **read (view)** vs **write (transaction)** functions

---

## Smart Contract Code

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// gas ussage : 328261
error NotOwner();

contract CounterVault {
    // State variables
    uint256 public count;
    address immutable owner;

    // Modifier
    modifier ownerOnly() {
        if (msg.sender != owner) {
            revert NotOwner();
        }
        _;
    }

    // Constructor
    constructor() {
        owner = msg.sender;
    }

    // Read function (no gas)
    function getCounter() public view returns (uint256) {
        return count;
    }

    // Increment counter (owner only)
    function increment() public ownerOnly {
        count++;
    }

    // Decrement counter (owner only)
    function decrement() public ownerOnly {
        require(count > 0, "count is zero");
        count--;
    }

    // Reset counter (owner only)
    function reset() public ownerOnly {
        count = 0;
    }
}
```

---

## Deployment Script: `DeployCounterVault.s.sol`

### Purpose

This script deploys the `CounterVault` contract using Foundry's scripting system and broadcasts the transaction to the selected network (Anvil / Testnet).

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/CounterValut.sol";

contract DeployCounterVault is Script {
    function run() external {
        vm.startBroadcast();
        new CounterVault();
        vm.stopBroadcast();
    }
}
```

---

## Environment Setup

Create a `.env` file:

```env
RPC_URL=http://127.0.0.1:8545
PRIVATE_KEY=0xYOUR_PRIVATE_KEY
```

Load environment variables before running commands:

```bash
source .env
```

---

## Deployment (Using Foundry)

```bash
forge build

forge script script/DeployCounterVault.s.sol:DeployCounterVault \
--rpc-url $RPC_URL \
--private-key $PRIVATE_KEY \
--broadcast
```

---

## Contract Interaction (Using `cast`)

### Read Counter (No Gas)

```bash
cast call <CONTRACT_ADDRESS> "getCounter()" --rpc-url $RPC_URL | cast --to-dec
```

---

### Increment Counter (Transaction)

```bash
cast send <CONTRACT_ADDRESS> "increment()" \
--rpc-url $RPC_URL \
--private-key $PRIVATE_KEY
```

---

### Decrement Counter (Transaction)

```bash
cast send <CONTRACT_ADDRESS> "decrement()" \
--rpc-url $RPC_URL \
--private-key $PRIVATE_KEY
```

---

### Reset Counter (Transaction)

```bash
cast send <CONTRACT_ADDRESS> "reset()" \
--rpc-url $RPC_URL \
--private-key $PRIVATE_KEY
```

---

## Security Test: Unauthorized Access (Attack Simulation)

A second Anvil account (non-owner) was used to attempt calling `increment()`.

Expected result:

* Transaction reverted
* Custom error `NotOwner()` triggered
* State remained unchanged

This confirms the **owner-only access control works correctly**.

---

## Screenshots & Proof of Work

> 📸 Add screenshots below to document each step:

* Initial `getCounter()` call
* After `increment()`
* After `decrement()`
* After `reset()`
* Unauthorized (attacker) transaction revert

## Visual Proof & Execution Screenshots

Below are screenshots documenting compilation, deployment, state changes, and security testing.

### 1️⃣ Contract Compilation

![Contract Compilation](./images/counterVaultDeployinRemix.png)

---

### 2️⃣ Deployment (VS Code vs Remmix / Foundry)

![Deploying via VS Code](./images/countervaultdeployinvscode.png)
![Deploying via Remix](./images/deploythroughremix.png)
![Sign via MetaMask](./images/signmetamask.png)

---

### 3️⃣ Initial Counter Read

![Initial getCounter Call](./images/callgetCount.png)

---

### 4️⃣ Increment Transaction

![Increment Call](./images/callincrement.png)

---

### 5️⃣ Counter After Increment

![Counter After Increment](./images/countafterincrement.png)

---

### 6️⃣ Decrement Transaction

![Decrement Call](./images/calldecrement.png)

---

### 7️⃣ Security Test – Unauthorized Access (Attack)

![Unauthorized Attack Revert](./images/testattack.png)

---

## Learning Outcome

This project helped me deeply understand:

* How Solidity access control actually works
* Difference between calls vs transactions
* How Foundry scripts deploy contracts
* How state changes are confirmed on-chain
* Why custom errors and modifiers are critical for security

---

## Status

✅ Completed (Day 11)

---

> This project focuses on **clarity over complexity**. Advanced concepts like events, tests, and Etherscan verification will be added in upcoming iterations.
