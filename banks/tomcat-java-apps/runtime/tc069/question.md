# Tomcat JVM Heap & G1GC Tuning (512m) for blog

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (512m) for blog`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-blog/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-blog/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx512m`**.
- Ensure `/opt/tomcat-blog/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
