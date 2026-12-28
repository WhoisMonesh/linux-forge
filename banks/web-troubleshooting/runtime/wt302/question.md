# Fix Tomcat Insufficient 64m Heap OOM (downloads)

Production incident on **`downloads`**: `/opt/tomcat-fix-downloads/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
