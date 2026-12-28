# Fix OOMKilled Low Memory Limit (kiosk)

Container **`api`** inside `/opt/k8s-fix/oom-kiosk.yaml` is repeatedly **`OOMKilled`** (exit code 137) due to a `16Mi` memory limit.

Raise the memory limit from `16Mi` to **`512Mi`**.
