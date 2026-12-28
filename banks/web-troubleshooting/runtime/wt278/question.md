# Fix Tomcat Wrong Shutdown Port (helpdesk)

Production incident on **`helpdesk`**: `/opt/tomcat-fix-helpdesk/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
