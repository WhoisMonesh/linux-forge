```bash
grep -n 'LEGACY_DRIFT_SE287' /etc/vault/policies/flow.hcl
sed -i 's|LEGACY_DRIFT_SE287|secret/data/flow/*|g' /etc/vault/policies/flow.hcl
cat /etc/vault/policies/flow.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/flow.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
