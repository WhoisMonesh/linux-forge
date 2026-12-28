# Fix Tomcat Wrong Shutdown Port (chat)

Production incident on **`chat`**: `/opt/tomcat-fix-chat/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
