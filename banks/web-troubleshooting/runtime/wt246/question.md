# Fix Tomcat Wrong Shutdown Port (audit)

Production incident on **`audit`**: `/opt/tomcat-fix-audit/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
