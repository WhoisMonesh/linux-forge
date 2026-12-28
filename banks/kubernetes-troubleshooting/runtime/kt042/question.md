# Fix CrashLoopBackOff Bad Command (geo)

Kubernetes incident on **`geo`**: fix `broken_cmd` in `/opt/k8s-fix/crash-geo.yaml` to `command: ["/bin/sh"]`.
