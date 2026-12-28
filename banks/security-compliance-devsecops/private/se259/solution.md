```bash
grep -n 'LEGACY_DRIFT_SE259' /etc/vault/policies/bill.hcl
sed -i 's|LEGACY_DRIFT_SE259|secret/data/bill/*|g' /etc/vault/policies/bill.hcl
cat /etc/vault/policies/bill.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/bill.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
