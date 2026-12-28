```bash
grep -n 'LEGACY_DRIFT_SE262' /etc/vault/policies/bus.hcl
sed -i 's|LEGACY_DRIFT_SE262|secret/data/bus/*|g' /etc/vault/policies/bus.hcl
cat /etc/vault/policies/bus.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/bus.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
