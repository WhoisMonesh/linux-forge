```bash
grep -n 'LEGACY_DRIFT_SE178' /etc/falco/rules.d/inv.yaml
sed -i 's|LEGACY_DRIFT_SE178|Detect inv Shell|g' /etc/falco/rules.d/inv.yaml
cat /etc/falco/rules.d/inv.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
