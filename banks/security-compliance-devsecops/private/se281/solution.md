```bash
grep -n 'LEGACY_DRIFT_SE281' /etc/vault/policies/evt.hcl
sed -i 's|LEGACY_DRIFT_SE281|secret/data/evt/*|g' /etc/vault/policies/evt.hcl
cat /etc/vault/policies/evt.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/evt.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
