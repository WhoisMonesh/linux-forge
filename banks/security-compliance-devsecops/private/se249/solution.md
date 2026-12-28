```bash
grep -n 'LEGACY_DRIFT_SE249' /etc/vault/policies/acct.hcl
sed -i 's|LEGACY_DRIFT_SE249|secret/data/acct/*|g' /etc/vault/policies/acct.hcl
cat /etc/vault/policies/acct.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/acct.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
