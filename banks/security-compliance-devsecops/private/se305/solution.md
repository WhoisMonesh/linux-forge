```bash
grep -n 'LEGACY_DRIFT_SE305' /etc/vault/policies/kiosk.hcl
sed -i 's|LEGACY_DRIFT_SE305|secret/data/kiosk/*|g' /etc/vault/policies/kiosk.hcl
cat /etc/vault/policies/kiosk.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/kiosk.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
