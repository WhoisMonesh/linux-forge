```bash
grep -n 'legacy-se036.invalid' /opt/mesh/istio/vs-file.yaml
sed -i 's|legacy-se036.invalid|file.svc.cluster.local|g' /opt/mesh/istio/vs-file.yaml
cat /opt/mesh/istio/vs-file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-file.yaml` contained a drifted/misconfigured value (`legacy-se036.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
