```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/gcp/iam/crown.yaml
sed -i 's|temp-lifecycle-rule|serviceAccount:crown@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/crown.yaml
cat /opt/cloud/gcp/iam/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/crown.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
