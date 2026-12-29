```bash
grep -n 'insecure_default_cfg' /etc/vault/policies/cron.hcl
sed -i 's|insecure_default_cfg|secret/data/cron/*|g' /etc/vault/policies/cron.hcl
cat /etc/vault/policies/cron.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cron.hcl` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
