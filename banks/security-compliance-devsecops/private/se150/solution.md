```bash
grep -n 'LEGACY_DRIFT_SE150' /etc/falco/rules.d/cron.yaml
sed -i 's|LEGACY_DRIFT_SE150|Detect cron Shell|g' /etc/falco/rules.d/cron.yaml
cat /etc/falco/rules.d/cron.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
