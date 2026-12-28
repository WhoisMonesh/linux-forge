```bash
grep -n 'LEGACY_DRIFT_SE179' /etc/falco/rules.d/job.yaml
sed -i 's|LEGACY_DRIFT_SE179|Detect job Shell|g' /etc/falco/rules.d/job.yaml
cat /etc/falco/rules.d/job.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
