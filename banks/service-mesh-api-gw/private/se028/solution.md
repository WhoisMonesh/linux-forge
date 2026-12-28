```bash
grep -n 'legacy-se028.invalid' /opt/mesh/istio/vs-db.yaml
sed -i 's|legacy-se028.invalid|db.svc.cluster.local|g' /opt/mesh/istio/vs-db.yaml
cat /opt/mesh/istio/vs-db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-db.yaml` contained a drifted/misconfigured value (`legacy-se028.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
