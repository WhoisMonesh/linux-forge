```bash
grep -n 'LEGACY_DRIFT_SE286' /etc/vault/policies/flag.hcl
sed -i 's|LEGACY_DRIFT_SE286|secret/data/flag/*|g' /etc/vault/policies/flag.hcl
cat /etc/vault/policies/flag.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/flag.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
