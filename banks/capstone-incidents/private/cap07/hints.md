**Where to look:** Check `/opt/k8s-fix/api-deploy.yaml`, `/opt/k8s-fix/api-svc.yaml`, and `/opt/k8s-fix/security.yaml`.

---

**How to inspect:** Run `kubectl get pods -A` and `grep -nE 'broken_cmd|wrong-label|privileged' /opt/k8s-fix/*.yaml`.

---

**Fix strategy:** Replace `broken_cmd` with `sh`, `wrong-label` with `api-prod`, and `privileged: true` with `privileged: false`.
