```bash
grep -n 'LEGACY_DRIFT_SE138' /etc/falco/rules.d/bus.yaml
sed -i 's|LEGACY_DRIFT_SE138|Detect bus Shell|g' /etc/falco/rules.d/bus.yaml
cat /etc/falco/rules.d/bus.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
