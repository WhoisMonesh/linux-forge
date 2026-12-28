# Restic Backup Script: dns (restic)

Automated health/ops job **`Restic Backup Script: dns (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-dns.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-dns.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/dns`**.
- Ensure `/usr/local/bin/restic-dns.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
