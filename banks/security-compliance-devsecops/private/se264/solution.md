```bash
grep -n 'LEGACY_DRIFT_SE264' /etc/vault/policies/calc.hcl
sed -i 's|LEGACY_DRIFT_SE264|secret/data/calc/*|g' /etc/vault/policies/calc.hcl
cat /etc/vault/policies/calc.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/calc.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
