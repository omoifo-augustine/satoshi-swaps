;; Title: SatoshiSwaps
;; 
;; Summary: Decentralized derivatives trading on Bitcoin's Layer 2
;; 
;; Description: Native options and perpetual futures protocol built on Stacks, enabling
;; trustless leveraged trading and hedging strategies backed by Bitcoin finality. Trade
;; crypto-native derivatives with transparent pricing, permissionless access, and BTC security.

;; CONSTANTS - Contract Configuration

(define-constant CONTRACT_OWNER tx-sender)

;; Error Codes
(define-constant ERR_NOT_AUTHORIZED (err u100))
(define-constant ERR_INVALID_AMOUNT (err u101))
(define-constant ERR_OPTION_NOT_FOUND (err u102))
(define-constant ERR_OPTION_EXPIRED (err u103))
(define-constant ERR_INSUFFICIENT_BALANCE (err u104))
(define-constant ERR_POSITION_NOT_FOUND (err u105))
(define-constant ERR_INSUFFICIENT_MARGIN (err u106))
(define-constant ERR_POSITION_LIQUIDATED (err u107))
(define-constant ERR_INVALID_LEVERAGE (err u108))

;; Perpetual Configuration
(define-constant MAX_LEVERAGE u10)
(define-constant LIQUIDATION_THRESHOLD u80) ;; 80% margin threshold
(define-constant FUNDING_RATE_PRECISION u1000000)

;; DATA VARIABLES - Protocol State

(define-data-var next-option-id uint u1)
(define-data-var next-position-id uint u1)
(define-data-var current-stx-price uint u100000) ;; Price in micro-STX
(define-data-var funding-rate uint u0)
(define-data-var total-long-positions uint u0)
(define-data-var total-short-positions uint u0)

;; DATA MAPS - Storage

;; Options Registry
(define-map options
  uint
  {
    creator: principal,
    strike-price: uint,
    expiry: uint,
    amount: uint,
    premium: uint,
    exercised: bool,
    option-type: (string-ascii 4) ;; "call" or "put"
  }
)

;; User Balance Tracking
(define-map user-balances principal uint)

;; Perpetual Futures Positions
(define-map positions
  uint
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
)

;; User Positions Index
(define-map user-positions principal (list 100 uint))

