# Tomcat JVM Heap & G1GC Tuning (2304m) for identity

Automated health/ops job **`Tomcat JVM Heap & G1GC Tuning (2304m) for identity`** is failing during execution in the `tomcat-java-apps` environment. A full configuration file is already staged at **`/opt/tomcat-identity/bin/setenv.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-identity/bin/setenv.sh` and remediate the misconfigured/drifted setting so that it enforces **`-Xmx2304m`**.
- Ensure `/opt/tomcat-identity/bin/setenv.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
