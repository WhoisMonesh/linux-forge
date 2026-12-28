```bash
grep -n 'LEGACY_DRIFT_C095' /opt/helm/keycloak-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C095|name: keycloak-chart|g' /opt/helm/keycloak-chart/Chart.yaml
cat /opt/helm/keycloak-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/keycloak-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
