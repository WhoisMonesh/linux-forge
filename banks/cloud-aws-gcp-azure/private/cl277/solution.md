```bash
grep -n 'LEGACY_DRIFT_CL277' /opt/cloud/cloud-init/jade.yaml
sed -i 's|LEGACY_DRIFT_CL277|hostname: jade-node|g' /opt/cloud/cloud-init/jade.yaml
cat /opt/cloud/cloud-init/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/jade.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
