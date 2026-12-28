```bash
grep -n 'LEGACY_DRIFT_FI241' /opt/idp/karpenter/job.yaml
sed -i 's|LEGACY_DRIFT_FI241|name: pool-job|g' /opt/idp/karpenter/job.yaml
cat /opt/idp/karpenter/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
