# Fix Tomcat Wrong Shutdown Port (files)

Production incident on **`files`**: `/opt/tomcat-fix-files/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
