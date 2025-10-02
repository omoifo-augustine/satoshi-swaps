# 🟠 SatoshiSwaps

**Decentralized Derivatives Trading on Bitcoin’s Layer 2**

SatoshiSwaps is a **trustless, Bitcoin-secured options and perpetuals trading protocol** built on **Stacks**, enabling permissionless leveraged derivatives directly secured by Bitcoin finality. It introduces core primitives for financial contracts such as call/put options, perpetual futures, and margin-based trading, all with transparent logic and decentralized settlement.

---

## 📘 Overview

* **Protocol Type**: Decentralized Derivatives (Options + Perpetuals)
* **Chain**: [Stacks](https://stacks.co/) (secured by Bitcoin)
* **Language**: [Clarity](https://docs.stacks.co/write-smart-contracts/clarity-language)
* **Security Guarantees**: Bitcoin-final settlement
* **Access Model**: Permissionless, non-custodial

---

## ⚙️ System Overview

SatoshiSwaps is composed of a single on-chain Clarity smart contract that manages:

* **Options contracts** (European-style, long-only, call/put)
* **Perpetual futures positions** (margin, leverage, liquidation)
* **On-chain accounting** of user balances, collateral, and settlement

The protocol uses native Stacks functionality for token transfers and settlement while enforcing margin requirements, leverage caps, and expiry conditions on-chain.

---

## 📐 Contract Architecture

### Constants

* **Protocol Governance**: `CONTRACT_OWNER` (deployer)
* **Limits**: `MAX_LEVERAGE = 10x`, `LIQUIDATION_THRESHOLD = 80%`
* **Precision**: Funding rates calculated in `FUNDING_RATE_PRECISION`

### Error Codes

All major failure states are defined as constants for traceability:

| Error Code | Description          |
| ---------- | -------------------- |
| `u100`     | Not authorized       |
| `u101`     | Invalid amount       |
| `u102`     | Option not found     |
| `u103`     | Option expired       |
| `u104`     | Insufficient balance |
| `u105`     | Position not found   |
| `u106`     | Insufficient margin  |
| `u107`     | Position liquidated  |
| `u108`     | Invalid leverage     |

---

## 🧱 Data Structures

### Data Variables

| Variable                | Description                              |
| ----------------------- | ---------------------------------------- |
| `next-option-id`        | Incremental ID for newly created options |
| `next-position-id`      | Incremental ID for perpetual positions   |
| `current-stx-price`     | STX price in micro-STX (for valuation)   |
| `funding-rate`          | Perpetuals funding rate (global)         |
| `total-long-positions`  | Total long perpetual exposure            |
| `total-short-positions` | Total short perpetual exposure           |

### Storage Maps

* **Options (`options`)**

  * Maps `uint` ID → `option` object:

    ```clojure
    {
      creator: principal,
      strike-price: uint,
      expiry: uint,
      amount: uint,
      premium: uint,
      exercised: bool,
      option-type: "call" | "put"
    }
    ```

* **User Balances (`user-balances`)**

  * Tracks STX balances by principal

* **Perpetual Positions (`positions`)**

  * Stores each open perpetual futures position:

    ```clojure
    {
      trader: principal,
      size: uint,
      entry-price: uint,
      margin: uint,
      leverage: uint,
      is-long: bool,
      liquidated: bool,
      last-funding-payment: uint
    }
    ```

* **User Position Index (`user-positions`)**

  * Maps each user to a list of position IDs (max 100 per user)

---

## 🚀 Core Features

### ✅ Options Trading (Call / Put)

| Function             | Purpose                                                        |
| -------------------- | -------------------------------------------------------------- |
| `create-option`      | Allows any user to define a new option (call/put)              |
| `buy-option`         | Purchases the option by paying the premium to creator          |
| `exercise-option`    | Exercises the option (transfers amount) if valid and unexpired |
| `get-option`         | Retrieves option details                                       |
| `get-next-option-id` | Gets the next option ID                                        |
| `is-option-expired`  | Checks if option has expired                                   |

Options are non-transferable once purchased. Settlement is performed directly in STX using logic based on the option type (call/put).

---

## 🔐 Margin & Perpetuals (COMING SOON)

The contract includes a stub for perpetuals functionality. The structure is in place with position tracking, margin enforcement, and liquidation states. Functions for trading and funding will be implemented in future versions.

---

## 📊 Data Flow (Options Trading)

```text
[User] → create-option() 
       → [Protocol stores in options map]

[Buyer] → buy-option(option-id)
        → [Transfers premium to creator]

[Holder] → exercise-option(option-id)
         → [Transfers STX based on option type + strike price]
```

---

## 🛠️ Deployment & Testing

To deploy or test this contract:

```bash
clarinet test
clarinet check
clarinet console
```

Ensure you have [Clarinet](https://docs.hiro.so/clarinet) installed and configured with a local Stacks testnet or devnet environment.

---

## 📌 Roadmap

* ✅ Options Trading (Phase 1)
* 🔄 Perpetual Futures (Phase 2)

  * Position opening/closing
  * Dynamic funding rates
  * On-chain liquidation logic
* 🔒 Vault Collateralization (Phase 3)

  * BTC-backed collateral via sBTC or similar mechanisms

---

## 🤝 Contributing

Pull requests, feedback, and issue reports are welcome. Please fork the repository, make your changes, and submit a PR against the `dev` branch.

---

## 🧾 License

MIT License © 2025 SatoshiSwaps contributors
