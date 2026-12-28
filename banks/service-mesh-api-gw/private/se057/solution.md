```bash
grep -n 'legacy-se057.invalid' /opt/mesh/istio/vs-kiosk.yaml
sed -i 's|legacy-se057.invalid|kiosk.svc.cluster.local|g' /opt/mesh/istio/vs-kiosk.yaml
cat /opt/mesh/istio/vs-kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-kiosk.yaml` contained a drifted/misconfigured value (`legacy-se057.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
