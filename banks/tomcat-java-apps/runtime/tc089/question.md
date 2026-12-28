# Tomcat JVM Heap & G1GC Tuning (1536m) for finance

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (1536m) for finance`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-finance/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-finance/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx1536m`**.
- Ensure `/opt/tomcat-finance/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
