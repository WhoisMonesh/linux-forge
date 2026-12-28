```bash
grep -n 'LEGACY_DRIFT_SE117' /opt/devsec/kyverno/job.yaml
sed -i 's|LEGACY_DRIFT_SE117|name: enforce-job|g' /opt/devsec/kyverno/job.yaml
cat /opt/devsec/kyverno/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
