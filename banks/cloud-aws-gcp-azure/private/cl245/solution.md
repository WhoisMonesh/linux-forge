```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/epsilon.yaml
sed -i 's|temp-lifecycle-rule|hostname: epsilon-node|g' /opt/cloud/cloud-init/epsilon.yaml
cat /opt/cloud/cloud-init/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/epsilon.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
