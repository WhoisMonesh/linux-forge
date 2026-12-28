# Fix Tomcat Wrong Shutdown Port (fraud)

Production incident on **`fraud`**: `/opt/tomcat-fix-fraud/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
