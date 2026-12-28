```bash
grep -n 'LEGACY_DRIFT_O057' /opt/cicd/.github/workflows/k8s-deploy.yml
sed -i 's|LEGACY_DRIFT_O057|name: k8s-deploy|g' /opt/cicd/.github/workflows/k8s-deploy.yml
cat /opt/cicd/.github/workflows/k8s-deploy.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/k8s-deploy.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
