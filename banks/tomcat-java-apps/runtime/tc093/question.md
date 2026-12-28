# Tomcat JVM Heap & G1GC Tuning (512m) for fraud

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (512m) for fraud`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-fraud/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-fraud/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx512m`**.
- Ensure `/opt/tomcat-fraud/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
