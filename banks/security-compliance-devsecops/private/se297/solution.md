```bash
grep -n 'LEGACY_DRIFT_SE297' /etc/vault/policies/hr.hcl
sed -i 's|LEGACY_DRIFT_SE297|secret/data/hr/*|g' /etc/vault/policies/hr.hcl
cat /etc/vault/policies/hr.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/hr.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
