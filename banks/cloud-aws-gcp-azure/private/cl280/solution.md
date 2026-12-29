```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/kite.yaml
sed -i 's|temp-lifecycle-rule|hostname: kite-node|g' /opt/cloud/cloud-init/kite.yaml
cat /opt/cloud/cloud-init/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/kite.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
