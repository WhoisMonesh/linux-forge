```bash
grep -n 'legacy-se030.invalid' /opt/mesh/istio/vs-docs.yaml
sed -i 's|legacy-se030.invalid|docs.svc.cluster.local|g' /opt/mesh/istio/vs-docs.yaml
cat /opt/mesh/istio/vs-docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-docs.yaml` contained a drifted/misconfigured value (`legacy-se030.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
