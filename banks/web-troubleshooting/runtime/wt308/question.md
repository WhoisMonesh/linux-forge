# Fix Tomcat Insufficient 64m Heap OOM (files)

Production incident on **`files`**: `/opt/tomcat-fix-files/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
