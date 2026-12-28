# Fix Tomcat Insufficient 64m Heap OOM (fraud)

Production incident on **`fraud`**: `/opt/tomcat-fix-fraud/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
