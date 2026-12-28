```bash
grep -n 'legacy-se005.invalid' /opt/mesh/istio/vs-app.yaml
sed -i 's|legacy-se005.invalid|app.svc.cluster.local|g' /opt/mesh/istio/vs-app.yaml
cat /opt/mesh/istio/vs-app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-app.yaml` contained a drifted/misconfigured value (`legacy-se005.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
