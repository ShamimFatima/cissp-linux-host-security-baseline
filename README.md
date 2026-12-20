# CISSP Linux Host Security Baseline Lab

## Overview
A practical Linux host security lab demonstrating preventive, detective,
and assessment controls using Ubuntu 24.04.

## Security tasks completed

1. Least-privilege access control using sudoers and POSIX ACLs.
2. PAM password quality and account lockout policies.
3. OpenSSL encryption, X.509 certificates, and GPG digital signatures.
4. Linux auditd monitoring and audit rules.
5. UFW host firewall configuration.
6. Lynis and OpenSCAP security assessments.
7. Trivy container image scanning and OWASP ZAP baseline testing.

## Tools
Ubuntu 24.04, OpenSSL, GnuPG, PAM, auditd, UFW, Lynis,
OpenSCAP, Docker, Trivy, OWASP ZAP, OWASP Juice Shop.

## Validation
The final validation script passed all 15 checks.

OWASP ZAP baseline scan:
- URLs scanned: 94
- PASS: 57
- WARN: 10
- FAIL: 0

OpenSCAP CIS Level 1 Server assessment:
- PASS: 174
- FAIL: 135

The OpenSCAP failures represent assessment findings requiring
further remediation; they do not mean the scan failed to execute.

## Evidence
Selected scan reports and public certificate/signature artifacts
are included under `evidence/`.

## Safety
OWASP Juice Shop is intentionally vulnerable and was used only
as a local lab target. Do not expose it to the public internet.

Private keys, secret files, and sensitive host-specific evidence
are intentionally excluded from this repository.

## Disclaimer
This repository documents a personal educational lab.
It is not a certification of production security compliance.
