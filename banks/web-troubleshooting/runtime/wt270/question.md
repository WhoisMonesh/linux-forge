# Fix Tomcat Wrong Shutdown Port (flags)

Production incident on **`flags`**: `/opt/tomcat-fix-flags/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
