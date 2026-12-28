# Fix Tomcat Invalid Connector Port (billing)

Tomcat for `billing` fails to bind because `/opt/tomcat-fix-billing/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
