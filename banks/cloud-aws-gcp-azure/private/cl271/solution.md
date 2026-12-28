```bash
grep -n 'LEGACY_DRIFT_CL271' /opt/cloud/cloud-init/glide.yaml
sed -i 's|LEGACY_DRIFT_CL271|hostname: glide-node|g' /opt/cloud/cloud-init/glide.yaml
cat /opt/cloud/cloud-init/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/glide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
