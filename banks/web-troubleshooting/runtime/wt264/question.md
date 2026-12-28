# Fix Tomcat Wrong Shutdown Port (erp)

Production incident on **`erp`**: `/opt/tomcat-fix-erp/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
