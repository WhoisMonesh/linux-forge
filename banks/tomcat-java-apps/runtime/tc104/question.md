# Tomcat JVM Heap & G1GC Tuning (1280m) for invoice

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (1280m) for invoice`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-invoice/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-invoice/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx1280m`**.
- Ensure `/opt/tomcat-invoice/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
