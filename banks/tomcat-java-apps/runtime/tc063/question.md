# Tomcat JVM Heap & G1GC Tuning (1024m) for analytics

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (1024m) for analytics`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-analytics/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-analytics/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx1024m`**.
- Ensure `/opt/tomcat-analytics/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
