```bash
grep -n 'probes_unconfigured' /opt/helm/keycloak-chart/Chart.yaml
sed -i 's|probes_unconfigured|name: keycloak-chart|g' /opt/helm/keycloak-chart/Chart.yaml
cat /opt/helm/keycloak-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/keycloak-chart/Chart.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
