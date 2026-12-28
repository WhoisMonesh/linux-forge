# Write Artifact SHA-256 Verifier

Automated health/ops job **`Write Artifact SHA-256 Verifier`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/hash-verify.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/hash-verify.sh` and remediate the misconfigured/drifted setting so that it enforces **`sha256sum`**.
- Ensure `/usr/local/bin/hash-verify.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
