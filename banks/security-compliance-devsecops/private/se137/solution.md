```bash
grep -n 'LEGACY_DRIFT_SE137' /etc/falco/rules.d/boot.yaml
sed -i 's|LEGACY_DRIFT_SE137|Detect boot Shell|g' /etc/falco/rules.d/boot.yaml
cat /etc/falco/rules.d/boot.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
