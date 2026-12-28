```bash
grep -n 'LEGACY_DRIFT_SE146' /etc/falco/rules.d/cli.yaml
sed -i 's|LEGACY_DRIFT_SE146|Detect cli Shell|g' /etc/falco/rules.d/cli.yaml
cat /etc/falco/rules.d/cli.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
