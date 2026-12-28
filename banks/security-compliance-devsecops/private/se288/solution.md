```bash
grep -n 'LEGACY_DRIFT_SE288' /etc/vault/policies/form.hcl
sed -i 's|LEGACY_DRIFT_SE288|secret/data/form/*|g' /etc/vault/policies/form.hcl
cat /etc/vault/policies/form.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/form.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
