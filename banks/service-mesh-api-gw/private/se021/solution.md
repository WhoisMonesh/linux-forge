```bash
grep -n 'legacy-se021.invalid' /opt/mesh/istio/vs-ci.yaml
sed -i 's|legacy-se021.invalid|ci.svc.cluster.local|g' /opt/mesh/istio/vs-ci.yaml
cat /opt/mesh/istio/vs-ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-ci.yaml` contained a drifted/misconfigured value (`legacy-se021.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
