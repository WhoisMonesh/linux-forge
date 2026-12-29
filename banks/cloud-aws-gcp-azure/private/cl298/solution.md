```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/origin.yaml
sed -i 's|temp-lifecycle-rule|hostname: origin-node|g' /opt/cloud/cloud-init/origin.yaml
cat /opt/cloud/cloud-init/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/origin.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
