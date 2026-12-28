```bash
grep -n 'LEGACY_DRIFT_SE290' /etc/vault/policies/geo.hcl
sed -i 's|LEGACY_DRIFT_SE290|secret/data/geo/*|g' /etc/vault/policies/geo.hcl
cat /etc/vault/policies/geo.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/geo.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
