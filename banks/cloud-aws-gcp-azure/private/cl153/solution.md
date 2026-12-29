```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/gcp/iam/harbor.yaml
sed -i 's|temp-lifecycle-rule|serviceAccount:harbor@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/harbor.yaml
cat /opt/cloud/gcp/iam/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/harbor.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
