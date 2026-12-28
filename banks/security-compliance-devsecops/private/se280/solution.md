```bash
grep -n 'LEGACY_DRIFT_SE280' /etc/vault/policies/etl.hcl
sed -i 's|LEGACY_DRIFT_SE280|secret/data/etl/*|g' /etc/vault/policies/etl.hcl
cat /etc/vault/policies/etl.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/etl.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
