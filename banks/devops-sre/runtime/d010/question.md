# Write TLS Expiry Checker Script

Automated health/ops job **`Write TLS Expiry Checker Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/cert-expiry.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/cert-expiry.sh` and remediate the misconfigured/drifted setting so that it enforces **`openssl x509`**.
- Ensure `/usr/local/bin/cert-expiry.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
