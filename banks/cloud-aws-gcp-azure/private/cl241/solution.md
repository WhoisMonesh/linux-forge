```bash
grep -n 'LEGACY_DRIFT_CL241' /opt/cloud/cloud-init/alpha.yaml
sed -i 's|LEGACY_DRIFT_CL241|hostname: alpha-node|g' /opt/cloud/cloud-init/alpha.yaml
cat /opt/cloud/cloud-init/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/alpha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
