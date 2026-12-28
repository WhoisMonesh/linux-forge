# Fix Tomcat Invalid Connector Port (email)

Tomcat for `email` fails to bind because `/opt/tomcat-fix-email/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
