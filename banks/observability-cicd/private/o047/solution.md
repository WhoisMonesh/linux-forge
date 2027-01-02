```bash
grep -n 'alert_route_unassigned' /opt/cicd/.github/workflows/node-lint-build.yml
sed -i 's|alert_route_unassigned|name: node-lint-build|g' /opt/cicd/.github/workflows/node-lint-build.yml
cat /opt/cicd/.github/workflows/node-lint-build.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/node-lint-build.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
