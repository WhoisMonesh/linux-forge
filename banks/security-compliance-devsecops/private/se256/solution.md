```bash
grep -n 'LEGACY_DRIFT_SE256' /etc/vault/policies/auto.hcl
sed -i 's|LEGACY_DRIFT_SE256|secret/data/auto/*|g' /etc/vault/policies/auto.hcl
cat /etc/vault/policies/auto.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/auto.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
