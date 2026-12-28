```bash
grep -n 'LEGACY_DRIFT_SE294' /etc/vault/policies/gw.hcl
sed -i 's|LEGACY_DRIFT_SE294|secret/data/gw/*|g' /etc/vault/policies/gw.hcl
cat /etc/vault/policies/gw.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/gw.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
