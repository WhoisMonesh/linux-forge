#!/usr/bin/env bash
mkdir -p /opt/tomcat-billing/conf
cat <<'EOF' > /opt/tomcat-billing/conf/tomcat-users.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Production XML config: tomcat-users.xml (tc188) -->
<configuration id="tc188">
  <metadata>
    <service>tomcat-rbac-role-config-for-</service>
    <environment>production</environment>
  </metadata>
  <settings>
    <tomcat-users>
      <role rolename="manager-script"/>
      <user old_tomcat_opt password="CHANGE_ME" roles="manager-script"/>
    </tomcat-users>
  </settings>
</configuration>
EOF
chmod 0644 /opt/tomcat-billing/conf/tomcat-users.xml
