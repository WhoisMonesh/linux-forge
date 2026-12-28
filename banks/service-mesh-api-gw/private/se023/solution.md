```bash
grep -n 'legacy-se023.invalid' /opt/mesh/istio/vs-cms.yaml
sed -i 's|legacy-se023.invalid|cms.svc.cluster.local|g' /opt/mesh/istio/vs-cms.yaml
cat /opt/mesh/istio/vs-cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cms.yaml` contained a drifted/misconfigured value (`legacy-se023.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
