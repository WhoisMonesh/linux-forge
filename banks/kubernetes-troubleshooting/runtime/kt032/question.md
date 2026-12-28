# Fix CrashLoopBackOff Bad Command (etl)

Kubernetes incident on **`etl`**: fix `broken_cmd` in `/opt/k8s-fix/crash-etl.yaml` to `command: ["/bin/sh"]`.
