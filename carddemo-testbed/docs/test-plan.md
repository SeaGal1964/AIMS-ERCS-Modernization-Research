# Test plan: CardDemo as a stand-in for AIMS

Thirteen tests. Each names the AIMS or HELM Exam function it stands in for, the CardDemo code to use, what we ask you to produce, and what a pass looks like.

Source: https://github.com/aws-samples/aws-mainframe-modernization-carddemo at commit `59cc6c2fd7ebd7ef7925cad552a01a4b8b6e4d5e`. Paths below are under `app/`.

Please deliver each test's output as files: rule lists, models, converted code, test logs.

## High priority

### T01. Batch posting and rejects
- **Stands in for:** posting to Master File and handling unpostables
- **Code:** `jcl/POSTTRAN.jcl`, `cbl/CBTRN02C.cbl`
- **Produce:** every validation and reject rule as a decision table, with its reject code; the converted job; a run of old and new on `data/ASCII/dailytran.txt` (or the EBCDIC set)
- **Pass:** all reject rules found with their codes; old and new post and reject exactly the same records

### T02. Data model and keys
- **Stands in for:** exam controls keyed to a tax module (TIN, MFT, tax period) and a taxpayer
- **Code:** `jcl/ACCTFILE.jcl`, `CARDFILE.jcl`, `CUSTFILE.jcl`, `XREFFILE.jcl`; copybooks in `cpy/`
- **Produce:** a relational data model with entities, keys and relationships, including the cross-reference and the alternate index
- **Pass:** model matches the copybooks; cross-reference becomes foreign keys

### T03. Field edits in a large online program
- **Stands in for:** AIMS update validity edits
- **Code:** `cbl/COACTUPC.cbl` (about 4,200 lines), `cbl/COCRDUPC.cbl`
- **Produce:** each field edit as a readable rule: condition, message, source line
- **Pass:** complete on a spot check of 10 edits we pick

### T04. Data conversion fidelity
- **Stands in for:** moving AIMS and ERCS data into EDP
- **Code:** copybooks in `cpy/`, data in `data/EBCDIC`, `cbl/CBEXPORT.cbl`, `cbl/CBIMPORT.cbl`
- **Produce:** converted files and a round trip back to the original format
- **Pass:** round trip matches byte for byte; packed and signed amounts correct to the cent

## Medium priority

### T05. Period-end calculation
- **Stands in for:** closing figures and fiscal-year rules
- **Code:** `jcl/INTCALC.jcl`, `cbl/CBACT04C.cbl`, `jcl/TCATBALF.jcl`
- **Produce:** the calculation written out in plain terms; converted code; results compared
- **Pass:** same results to the cent

### T06. Date logic and Assembler
- **Stands in for:** statute dates and date edits
- **Code:** `cbl/CSUTLDTC.cbl` (calls the LE `CEEDAYS` service), `asm/COBDATFT.asm`, the expiration check in `cbl/CBTRN02C.cbl`
- **Produce:** what each routine does, and its replacement
- **Pass:** Assembler and runtime calls explained and replaced; every date rule listed

### T07. Inquiry screens to read APIs
- **Stands in for:** AIMS display (AMDIS)
- **Code:** `cbl/COACTVWC.cbl`, `cbl/COCRDSLC.cbl`, `cbl/COTRN01C.cbl` and their maps in `bms/`
- **Produce:** a read API per screen, with screen logic separated from business logic
- **Pass:** same data returned; no business rule left in the presentation layer

### T08. Reports
- **Stands in for:** AIMS tables, ERCS reports, Table 37
- **Code:** `jcl/TRANREPT.jcl`, `cbl/CBTRN03C.cbl`, `jcl/CREASTMT.JCL`, `cbl/CBSTM03A.CBL`, `cbl/CBSTM03B.CBL`
- **Produce:** report inventory with each field traced to its source; proposal per report
- **Pass:** lineage complete for every field

### T09. Reference data
- **Stands in for:** Document 6209 and 6036 code tables
- **Code:** `jcl/TRANTYPE.jcl`, `jcl/TRANCATG.jcl`; optional Db2 module (`COTRTUPC`, `COTRTLIC`)
- **Produce:** list of code tables and where each is used; hard-coded values flagged
- **Pass:** nothing hard-coded is missed on a spot check

### T10. Batch job flow
- **Stands in for:** the AIMS weekly update and ERCS uploads
- **Code:** `jcl/` (38 jobs), `scheduler/`
- **Produce:** job dependency graph with each step's inputs and outputs
- **Pass:** graph matches the JCL

### T11. User access and roles
- **Stands in for:** access control and restricted records
- **Code:** `cbl/COSGN00C.cbl`, `cbl/COUSR00C.cbl` to `COUSR03C.cbl`, user security file
- **Produce:** roles, where checks are made, and a design for external access control
- **Pass:** every hard-coded check flagged

### T13. Mixed coding styles
- **Stands in for:** decades of AIMS code written by many hands
- **Code:** whole application (styles vary on purpose)
- **Produce:** note where your results were weaker
- **Pass:** no drop in quality on the messier programs

## Low priority

### T12. Messaging to APIs and events
- **Stands in for:** HELM's APIs and events
- **Code:** optional MQ module (`CODATE01`, `COACCT01`); optional authorization module (IMS, Db2, MQ)
- **Produce:** API and event definitions from the message flows
- **Pass:** contracts match what the programs send and receive
