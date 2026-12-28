# Fix Tomcat Wrong Shutdown Port (billing)

Production incident on **`billing`**: `/opt/tomcat-fix-billing/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
