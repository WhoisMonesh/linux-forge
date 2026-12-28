# Fix CrashLoopBackOff Bad Command (kiosk)

Kubernetes incident on **`kiosk`**: fix `broken_cmd` in `/opt/k8s-fix/crash-kiosk.yaml` to `command: ["/bin/sh"]`.
