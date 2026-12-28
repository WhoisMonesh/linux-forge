```bash
grep -n 'LEGACY_DRIFT_SE279' /etc/vault/policies/edge.hcl
sed -i 's|LEGACY_DRIFT_SE279|secret/data/edge/*|g' /etc/vault/policies/edge.hcl
cat /etc/vault/policies/edge.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/edge.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
