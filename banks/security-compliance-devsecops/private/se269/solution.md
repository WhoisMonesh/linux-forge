```bash
grep -n 'LEGACY_DRIFT_SE269' /etc/vault/policies/ci.hcl
sed -i 's|LEGACY_DRIFT_SE269|secret/data/ci/*|g' /etc/vault/policies/ci.hcl
cat /etc/vault/policies/ci.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/ci.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
