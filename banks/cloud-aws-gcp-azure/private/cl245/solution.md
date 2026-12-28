```bash
grep -n 'LEGACY_DRIFT_CL245' /opt/cloud/cloud-init/epsilon.yaml
sed -i 's|LEGACY_DRIFT_CL245|hostname: epsilon-node|g' /opt/cloud/cloud-init/epsilon.yaml
cat /opt/cloud/cloud-init/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/epsilon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
