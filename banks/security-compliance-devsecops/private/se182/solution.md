```bash
grep -n 'LEGACY_DRIFT_SE182' /etc/falco/rules.d/log.yaml
sed -i 's|LEGACY_DRIFT_SE182|Detect log Shell|g' /etc/falco/rules.d/log.yaml
cat /etc/falco/rules.d/log.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
