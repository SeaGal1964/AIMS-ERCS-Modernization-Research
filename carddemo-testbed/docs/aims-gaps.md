# What CardDemo cannot test

CardDemo covers rule extraction, data conversion, batch flows and screen-to-API work well. It does not cover these AIMS traits. Test them later on real AIMS edits, inside the IRS boundary, once the internal IRMs and record layouts are available.

| Gap | Why it matters for AIMS | How to test it later |
| --- | --- | --- |
| No outside system of record | AIMS posts to Master File and gets results back on Master File's cycle, including unpostables | Simulate a posting queue with delayed results and rejects |
| No statute or hold model | ASED, statute alpha codes, freezes and bankruptcy suspense drive what AIMS allows | Write test cases from the public IRMs and Document 6209 |
| No command-code interface | AIMS is driven by IDRS command codes (AM424, AMSTU, AMCLS and others) | Map command codes to service operations; test with the AMCLS and AMAXU edits from IRM 2.8.6 and 2.8.7 |
| One record per account | AIMS controls many tax modules per taxpayer and per case | Add multi-module scenarios to the test data |
| No reporting cycles | AIMS has a fiscal-year close and a correction cutoff | Test period close and corrections after the cutoff |
| Smaller than AIMS | About 20,600 lines of COBOL | Ask the vendor for results on a system of AIMS's size |
