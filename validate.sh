#!/usr/bin/env bash
pass(){ echo "PASS  $1"; }
fail(){ echo "FAIL  $1"; }

sudo getfacl /var/log/appdemo/app.log 2>/dev/null | grep -q 'group:appops:r--' \
  && pass "T1 ACL read-only" || fail "T1 ACL"

sudo visudo -c -f /etc/sudoers.d/90-appops 2>/dev/null | grep -q 'parsed OK' \
  && pass "T1 sudoers valid" || fail "T1 sudoers"

grep -q 'minlen = 12' /etc/security/pwquality.conf \
  && pass "T2 password quality" || fail "T2 password quality"

grep -q pam_faillock /etc/pam.d/common-auth &&
grep -q pam_faillock /etc/pam.d/common-account \
  && pass "T2 faillock integration" || fail "T2 faillock"

openssl verify -CAfile crypto/ca.crt crypto/app.crt 2>/dev/null | grep -q OK \
  && pass "T3 certificate chain" || fail "T3 certificate chain"

gpg --verify crypto/release.sig crypto/release.tar.contents 2>&1 | grep -q "Good signature" \
  && pass "T3 GPG signature" || fail "T3 GPG signature"

test -s crypto/app-secrets.enc \
  && pass "T3 encrypted secret" || fail "T3 encrypted secret"

sudo auditctl -l 2>/dev/null | grep -q identity \
  && pass "T4 audit rules" || fail "T4 audit rules"

sudo ufw status 2>/dev/null | grep -q "Status: active" \
  && pass "T5 firewall active" || fail "T5 firewall"

sudo ufw status 2>/dev/null | grep -q "22/tcp" \
  && pass "T5 SSH allowed" || fail "T5 SSH allowed"

test -s reports/oscap-arf.xml \
  && pass "T6 OpenSCAP report" || fail "T6 OpenSCAP"

sudo grep -qi "Hardening index" /var/log/lynis.log \
  && pass "T6 Lynis report" || fail "T6 Lynis"

test -s reports/trivy-juiceshop.txt \
  && pass "T7 Trivy report" || fail "T7 Trivy"

test -s reports/zap/zap-baseline-report.json \
  && pass "T7 ZAP report" || fail "T7 ZAP"

sudo docker ps --filter name=juiceshop --format '{{.Names}}' | grep -q juiceshop \
  && pass "T7 Juice Shop running" || fail "T7 Juice Shop"
