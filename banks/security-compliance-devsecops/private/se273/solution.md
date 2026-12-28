```bash
grep -n 'LEGACY_DRIFT_SE273' /etc/vault/policies/crm.hcl
sed -i 's|LEGACY_DRIFT_SE273|secret/data/crm/*|g' /etc/vault/policies/crm.hcl
cat /etc/vault/policies/crm.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/crm.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
