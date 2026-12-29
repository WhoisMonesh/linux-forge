```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/gcp/iam/bridge.yaml
sed -i 's|temp-lifecycle-rule|serviceAccount:bridge@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/bridge.yaml
cat /opt/cloud/gcp/iam/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/bridge.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
