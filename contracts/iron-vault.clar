;; IronVault is a trustless digital inheritance protocol architected
;; for the Bitcoin-secured economy via Stacks Layer 2. It reimagines
;; legacy distribution through a programmable estate framework that:
;;
;;  - Authenticates death events via decentralized oracle consensus
;;  - Unlocks wealth in programmable phases to reduce shock transfer
;;  - Secures NFT-based digital heirlooms through provable reassignment
;;  - Resolves disputes using multi-party consensus with auditability
;;  - Eliminates centralized executors via automated smart enforcement
;;  - Maintains selective privacy through hashed will documents
;;
;; IronVault bridges the permanence of Bitcoin with the flexibility
;; of smart contract logic, allowing wealth to flow beyond lifetimes
;; without intermediaries, legal bottlenecks, or loss of digital legacy.

;; CONTRACT STATE VARIABLES

(define-data-var contract-owner principal tx-sender)
(define-map oracles
  principal
  bool
)
(define-data-var required-confirmations uint u2)
(define-data-var confirmation-count uint u0)

(define-map beneficiaries
  { beneficiary: principal }
  {
    share: uint,
    claimed: bool,
    time-lock: uint,
    nft-tokens: (list 10 uint),
  }
)

(define-map nft-ownership
  uint
  principal
)

(define-data-var total-shares uint u100)
(define-data-var is-active bool true)
(define-data-var death-confirmed bool false)
(define-data-var last-will-hash (buff 32) 0x)
(define-data-var inheritance-tax uint u2)

;; ERROR CONSTANTS

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-ALREADY-CLAIMED (err u101))
(define-constant ERR-INVALID-SHARE (err u102))
(define-constant ERR-NOT-ACTIVE (err u103))
(define-constant ERR-DEATH-NOT-CONFIRMED (err u104))
(define-constant ERR-TIME-LOCK (err u105))
(define-constant ERR-INVALID-NFT (err u106))
(define-constant ERR-INSUFFICIENT-CONFIRMATIONS (err u107))
(define-constant ERR-PHASE-1-NOT-CLAIMED (err u108))
(define-constant ERR-ALREADY-VOTED (err u109))
(define-constant ERR-NO-DISPUTE (err u110))
(define-constant ERR-INVALID-PRINCIPAL (err u111))
(define-constant ERR-INVALID-LOCK-PERIOD (err u112))
(define-constant ERR-INVALID-NFT-LIST (err u113))
(define-constant ERR-INVALID-HASH (err u114))
(define-constant ERR-DISPUTE-EXISTS (err u115))
(define-constant ERR-INVALID-CONFIRMATION-COUNT (err u116))

;; UTILITY FUNCTIONS

(define-private (check-nft-validity
    (token-id uint)
    (previous-valid bool)
  )
  (and previous-valid (> token-id u0))
)

(define-private (valid-nft-list (nft-list (list 10 uint)))
  (fold check-nft-validity nft-list true)
)

;; ADMINISTRATIVE OPERATIONS

(define-public (initialize-contract (oracle-list (list 5 principal)))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    (fold add-oracle oracle-list true)
    (ok true)
  )
)

(define-private (add-oracle
    (oracle principal)
    (previous bool)
  )
  (begin
    (map-set oracles oracle true)
    true
  )
)