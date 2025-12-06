;; PPCoin - A SIP-010 Fungible Token
;; PPCoin is a fungible token implementation following the SIP-010 standard

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-insufficient-balance (err u102))
(define-constant err-invalid-amount (err u103))

;; Define the FT
(define-fungible-token ppcoin)

;; Token configuration
(define-data-var token-name (string-ascii 32) "PPCoin")
(define-data-var token-symbol (string-ascii 10) "PPC")
(define-data-var token-decimals uint u6)
(define-data-var token-uri (optional (string-utf8 256)) none)

;; SIP-010 Standard Functions

;; Transfer tokens
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
    (begin
        (asserts! (or (is-eq tx-sender sender) (is-eq contract-caller sender)) err-not-token-owner)
        (asserts! (> amount u0) err-invalid-amount)
        (try! (ft-transfer? ppcoin amount sender recipient))
        (match memo to-print (print to-print) 0x)
        (ok true)
    )
)

;; Get token name
(define-read-only (get-name)
    (ok (var-get token-name))
)

;; Get token symbol
(define-read-only (get-symbol)
    (ok (var-get token-symbol))
)

;; Get token decimals
(define-read-only (get-decimals)
    (ok (var-get token-decimals))
)

;; Get balance of an account
(define-read-only (get-balance (account principal))
    (ok (ft-get-balance ppcoin account))
)

;; Get total supply
(define-read-only (get-total-supply)
    (ok (ft-get-supply ppcoin))
)

;; Get token URI
(define-read-only (get-token-uri)
    (ok (var-get token-uri))
)

;; Admin Functions

;; Mint new tokens (only contract owner)
(define-public (mint (amount uint) (recipient principal))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (asserts! (> amount u0) err-invalid-amount)
        (ft-mint? ppcoin amount recipient)
    )
)

;; Burn tokens from sender's account
(define-public (burn (amount uint))
    (begin
        (asserts! (> amount u0) err-invalid-amount)
        (ft-burn? ppcoin amount tx-sender)
    )
)

;; Set token URI (only contract owner)
(define-public (set-token-uri (new-uri (optional (string-utf8 256))))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (var-set token-uri new-uri)
        (ok true)
    )
)

;; Initialize with initial supply
(begin
    (try! (ft-mint? ppcoin u1000000000000 contract-owner))
)
