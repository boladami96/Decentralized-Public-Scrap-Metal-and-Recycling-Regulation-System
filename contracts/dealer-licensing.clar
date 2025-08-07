;; Dealer Licensing Contract
;; Issues and manages permits for scrap metal businesses

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INVALID-INPUT (err u101))
(define-constant ERR-LICENSE-EXISTS (err u102))
(define-constant ERR-LICENSE-NOT-FOUND (err u103))
(define-constant ERR-LICENSE-EXPIRED (err u104))
(define-constant ERR-LICENSE-SUSPENDED (err u105))

;; Data Variables
(define-data-var next-license-id uint u1)
(define-data-var license-fee uint u1000000) ;; 1 STX in microSTX

;; Data Maps
(define-map licenses
  { license-id: uint }
  {
    business-name: (string-ascii 100),
    owner: principal,
    issue-date: uint,
    expiry-date: uint,
    status: (string-ascii 20),
    compliance-score: uint
  }
)

(define-map business-licenses
  { owner: principal }
  { license-id: uint }
)

;; Read-only functions
(define-read-only (get-license (license-id uint))
  (map-get? licenses { license-id: license-id })
)

(define-read-only (get-business-license (owner principal))
  (match (map-get? business-licenses { owner: owner })
    license-data (get-license (get license-id license-data))
    none
  )
)

(define-read-only (is-license-valid (license-id uint))
  (match (get-license license-id)
    license-data
    (and
      (is-eq (get status license-data) "active")
      (> (get expiry-date license-data) block-height)
    )
    false
  )
)

(define-read-only (get-license-fee)
  (var-get license-fee)
)

;; Public functions
(define-public (issue-license (business-name (string-ascii 100)) (applicant principal))
  (let
    (
      (license-id (var-get next-license-id))
      (current-height block-height)
      (expiry-height (+ current-height u52560)) ;; ~1 year in blocks
    )
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (> (len business-name) u0) ERR-INVALID-INPUT)
    (asserts! (is-none (map-get? business-licenses { owner: applicant })) ERR-LICENSE-EXISTS)

    (map-set licenses
      { license-id: license-id }
      {
        business-name: business-name,
        owner: applicant,
        issue-date: current-height,
        expiry-date: expiry-height,
        status: "active",
        compliance-score: u100
      }
    )

    (map-set business-licenses
      { owner: applicant }
      { license-id: license-id }
    )

    (var-set next-license-id (+ license-id u1))
    (ok license-id)
  )
)

(define-public (renew-license (license-id uint))
  (let
    (
      (license-data (unwrap! (get-license license-id) ERR-LICENSE-NOT-FOUND))
      (new-expiry (+ block-height u52560))
    )
    (asserts! (is-eq tx-sender (get owner license-data)) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status license-data) "active") ERR-LICENSE-SUSPENDED)

    (map-set licenses
      { license-id: license-id }
      (merge license-data { expiry-date: new-expiry })
    )
    (ok true)
  )
)

(define-public (suspend-license (license-id uint))
  (let
    (
      (license-data (unwrap! (get-license license-id) ERR-LICENSE-NOT-FOUND))
    )
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)

    (map-set licenses
      { license-id: license-id }
      (merge license-data { status: "suspended" })
    )
    (ok true)
  )
)

(define-public (update-compliance-score (license-id uint) (new-score uint))
  (let
    (
      (license-data (unwrap! (get-license license-id) ERR-LICENSE-NOT-FOUND))
    )
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (<= new-score u100) ERR-INVALID-INPUT)

    (map-set licenses
      { license-id: license-id }
      (merge license-data { compliance-score: new-score })
    )
    (ok true)
  )
)

(define-public (set-license-fee (new-fee uint))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (> new-fee u0) ERR-INVALID-INPUT)
    (var-set license-fee new-fee)
    (ok true)
  )
)
