# Fix Tomcat Invalid Connector Port (audit)

Tomcat for `audit` fails to bind because `/opt/tomcat-fix-audit/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
