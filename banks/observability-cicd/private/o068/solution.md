```bash
grep -n 'alert_route_unassigned' /opt/cicd/.github/workflows/backup-verify.yml
sed -i 's|alert_route_unassigned|name: backup-verify|g' /opt/cicd/.github/workflows/backup-verify.yml
cat /opt/cicd/.github/workflows/backup-verify.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/backup-verify.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
