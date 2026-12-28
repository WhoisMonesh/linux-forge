```bash
grep -n 'LEGACY_DRIFT_SE307' /etc/vault/policies/mail.hcl
sed -i 's|LEGACY_DRIFT_SE307|secret/data/mail/*|g' /etc/vault/policies/mail.hcl
cat /etc/vault/policies/mail.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/mail.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
