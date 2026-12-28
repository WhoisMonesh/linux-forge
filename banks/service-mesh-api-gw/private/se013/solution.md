```bash
grep -n 'legacy-se013.invalid' /opt/mesh/istio/vs-boot.yaml
sed -i 's|legacy-se013.invalid|boot.svc.cluster.local|g' /opt/mesh/istio/vs-boot.yaml
cat /opt/mesh/istio/vs-boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-boot.yaml` contained a drifted/misconfigured value (`legacy-se013.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
