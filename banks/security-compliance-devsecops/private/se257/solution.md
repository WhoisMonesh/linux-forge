```bash
grep -n 'LEGACY_DRIFT_SE257' /etc/vault/policies/bak.hcl
sed -i 's|LEGACY_DRIFT_SE257|secret/data/bak/*|g' /etc/vault/policies/bak.hcl
cat /etc/vault/policies/bak.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/bak.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
