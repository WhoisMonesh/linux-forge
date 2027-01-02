```bash
grep -n 'alert_route_unassigned' /opt/cicd/.github/workflows/sast-semgrep.yml
sed -i 's|alert_route_unassigned|name: sast-semgrep|g' /opt/cicd/.github/workflows/sast-semgrep.yml
cat /opt/cicd/.github/workflows/sast-semgrep.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/sast-semgrep.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
