```bash
grep -n 'LEGACY_DRIFT_SE282' /etc/vault/policies/exp.hcl
sed -i 's|LEGACY_DRIFT_SE282|secret/data/exp/*|g' /etc/vault/policies/exp.hcl
cat /etc/vault/policies/exp.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/exp.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
