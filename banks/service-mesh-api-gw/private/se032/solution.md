```bash
grep -n 'legacy-se032.invalid' /opt/mesh/istio/vs-etl.yaml
sed -i 's|legacy-se032.invalid|etl.svc.cluster.local|g' /opt/mesh/istio/vs-etl.yaml
cat /opt/mesh/istio/vs-etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-etl.yaml` contained a drifted/misconfigured value (`legacy-se032.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
