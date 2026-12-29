```bash
grep -n 'deprecated_alert_val' /opt/cicd/.github/workflows/k8s-deploy.yml
sed -i 's|deprecated_alert_val|name: k8s-deploy|g' /opt/cicd/.github/workflows/k8s-deploy.yml
cat /opt/cicd/.github/workflows/k8s-deploy.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/k8s-deploy.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
