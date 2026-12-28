```bash
grep -n 'LEGACY_DRIFT_SE303' /etc/vault/policies/job.hcl
sed -i 's|LEGACY_DRIFT_SE303|secret/data/job/*|g' /etc/vault/policies/job.hcl
cat /etc/vault/policies/job.hcl
```

**Root cause & fix:** The pre-staged file `/etc/vault/policies/job.hcl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
