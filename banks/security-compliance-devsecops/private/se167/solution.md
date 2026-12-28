```bash
grep -n 'LEGACY_DRIFT_SE167' /etc/falco/rules.d/git.yaml
sed -i 's|LEGACY_DRIFT_SE167|Detect git Shell|g' /etc/falco/rules.d/git.yaml
cat /etc/falco/rules.d/git.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
