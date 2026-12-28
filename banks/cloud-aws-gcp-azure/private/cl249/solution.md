```bash
grep -n 'LEGACY_DRIFT_CL249' /opt/cloud/cloud-init/apex.yaml
sed -i 's|LEGACY_DRIFT_CL249|hostname: apex-node|g' /opt/cloud/cloud-init/apex.yaml
cat /opt/cloud/cloud-init/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/apex.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
