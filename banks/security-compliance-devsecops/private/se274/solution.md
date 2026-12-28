```bash
grep -n 'LEGACY_DRIFT_SE274' /etc/vault/policies/cron.hcl
sed -i 's|LEGACY_DRIFT_SE274|secret/data/cron/*|g' /etc/vault/policies/cron.hcl
cat /etc/vault/policies/cron.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/cron.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
