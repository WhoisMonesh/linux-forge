```bash
grep -n 'LEGACY_DRIFT_SE296' /etc/vault/policies/hook.hcl
sed -i 's|LEGACY_DRIFT_SE296|secret/data/hook/*|g' /etc/vault/policies/hook.hcl
cat /etc/vault/policies/hook.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/hook.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
