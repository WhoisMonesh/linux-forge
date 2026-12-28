# Fix Tomcat Insufficient 64m Heap OOM (forms)

Production incident on **`forms`**: `/opt/tomcat-fix-forms/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
