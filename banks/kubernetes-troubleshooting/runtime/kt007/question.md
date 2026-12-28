# Fix CrashLoopBackOff Bad Command (auth)

Kubernetes incident on **`auth`**: fix `broken_cmd` in `/opt/k8s-fix/crash-auth.yaml` to `command: ["/bin/sh"]`.
