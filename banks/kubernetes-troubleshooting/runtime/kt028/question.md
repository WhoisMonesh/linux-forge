# Fix CrashLoopBackOff Bad Command (db)

Kubernetes incident on **`db`**: fix `broken_cmd` in `/opt/k8s-fix/crash-db.yaml` to `command: ["/bin/sh"]`.
