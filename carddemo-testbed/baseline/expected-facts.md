# Expected facts (answer key; keep internal)

Verified in the CardDemo source at commit `59cc6c2fd7ebd7ef7925cad552a01a4b8b6e4d5e` (2025-10-16). Use these to check vendor claims. Re-run `scripts/inventory.sh` for full counts.

## Size
- 31 COBOL programs in `app/cbl`, about 20,650 lines in total
- 38 JCL jobs in `app/jcl`
- 2 Assembler routines in `app/asm`: `COBDATFT` (date format conversion), `MVSWAIT` (timer)

## T01. CBTRN02C posting rejects
Reject code and reason, as written to the reject file (DD `DALYREJS`):

| Code | Reason text in the program | Where |
| --- | --- | --- |
| 100 | INVALID CARD NUMBER FOUND | card not found in the cross-reference file |
| 101 | ACCOUNT RECORD NOT FOUND | account not found |
| 102 | OVERLIMIT TRANSACTION | current cycle credit minus debit plus the amount exceeds the credit limit |
| 103 | TRANSACTION RECEIVED AFTER ACCT EXPIRATION | account expiration date before the transaction date |
| 109 | ACCOUNT RECORD NOT FOUND | rewrite of the account record failed |

Things a careful tool should notice:
- 101 and 109 share the same message text but are different failures
- The over-limit test compares `ACCT-CREDIT-LIMIT` with `ACCT-CURR-CYC-CREDIT - ACCT-CURR-CYC-DEBIT + DALYTRAN-AMT`
- The account copybook field is spelled `ACCT-EXPIRAION-DATE` (sic); a tool that "corrects" it changes the data contract
- The program displays processed and rejected counts and sets return code 4 when any record is rejected

## T02. Files and keys
- Masters: account (`CVACT01Y`), card, customer (`CVCUS01Y`), card-to-account-to-customer cross-reference (`CVACT03Y`), with an alternate index on the cross-reference
- Account fields include `ACCT-ACTIVE-STATUS`, `ACCT-CREDIT-LIMIT`, `ACCT-CASH-CREDIT-LIMIT`, `ACCT-EXPIRAION-DATE`

## T03. Online update programs
- `COACTUPC` (account update, transaction CAUP) is about 4,200 lines: the largest program
- `COCRDUPC` (card update, transaction CCUP)

## T06. Dates
- `CSUTLDTC` calls the Language Environment `CEEDAYS` service and uses a variable-length string (`OCCURS ... DEPENDING ON`)

## Online transactions (base application)
CC00 sign-on, CM00 menu, CAVW account view, CAUP account update, CCLI card list, CCDL card view, CCUP card update, CT00 to CT02 transactions, CR00 reports, CB00 bill payment, CU00 to CU03 user admin.
