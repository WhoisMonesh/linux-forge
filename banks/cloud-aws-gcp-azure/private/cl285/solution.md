```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/lunar.yaml
sed -i 's|temp-lifecycle-rule|hostname: lunar-node|g' /opt/cloud/cloud-init/lunar.yaml
cat /opt/cloud/cloud-init/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/lunar.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
