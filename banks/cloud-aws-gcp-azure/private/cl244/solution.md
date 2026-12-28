```bash
grep -n 'LEGACY_DRIFT_CL244' /opt/cloud/cloud-init/delta.yaml
sed -i 's|LEGACY_DRIFT_CL244|hostname: delta-node|g' /opt/cloud/cloud-init/delta.yaml
cat /opt/cloud/cloud-init/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/delta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
