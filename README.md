# Student Attendance Smart Contract

## Overview

This project is a simple Solidity smart contract that manages student attendance on-chain. It demonstrates the use of structs, state variables, events, deployment, and interaction using Foundry.

Deployed on: **CoreDAO Testnet2**

---

## Features

- Add a new student
- Update attendance status
- Store students in an array
- Emit events when:
  - A student is added
  - Attendance is updated

---

## Tech Stack

- Solidity
- Foundry (Forge & Cast)
- VS Code
- CoreDAO Testnet2

---

## Contract Structure

**Student Struct**

- name
- age
- present (attendance status)

**State Variable**

- `Student[] public students;`

**Main Functions**

- `addStudent(string name, uint age)`
- `updateAttendance(uint studentId, bool present)`
- `getStudent(uint studentId)`
- `totalStudents()`

---

## Setup

Install Foundry:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

Create a `.env` file:

```
PRIVATE_KEY=0xYOUR_PRIVATE_KEY
RPC_URL=https://rpc.test2.btcs.network
```

---

## Compile

```bash
forge build
```

---

## Deploy

```bash
source .env

forge script script/DeployStudentAttendance.s.sol:DeployStudentAttendance \
  --rpc-url $RPC_URL \
  --broadcast
```

---

## Interact

Set contract address: 0xC0Ec101eE03095d9f3E3a7BEA427833904A28758

```bash
export CONTRACT=YOUR_CONTRACT_ADDRESS
```

Add a student:

```bash
cast send $CONTRACT "addStudent(string,uint256)" "Jimi" 25 \
--rpc-url $RPC_URL --private-key $PRIVATE_KEY
```

Update attendance:

```bash
cast send $CONTRACT "updateAttendance(uint256,bool)" 0 true \
--rpc-url $RPC_URL --private-key $PRIVATE_KEY
```

Read data:

```bash
cast call $CONTRACT "getStudent(uint256)(string,uint256,bool)" 0 \
--rpc-url $RPC_URL
```

---

## Author

Jimi Adetayo
