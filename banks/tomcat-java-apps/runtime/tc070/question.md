# Tomcat JVM Heap & G1GC Tuning (768m) for booking

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (768m) for booking`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-booking/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-booking/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx768m`**.
- Ensure `/opt/tomcat-booking/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
