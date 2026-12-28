# Fix Tomcat Invalid Connector Port (auth)

Tomcat for `auth` fails to bind because `/opt/tomcat-fix-auth/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
