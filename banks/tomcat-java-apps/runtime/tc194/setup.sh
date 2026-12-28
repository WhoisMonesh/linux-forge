#!/usr/bin/env bash
mkdir -p /opt/tomcat-chat/conf
cat <<'EOF' > /opt/tomcat-chat/conf/tomcat-users.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Production XML config: tomcat-users.xml (tc194) -->
<configuration id="tc194">
  <metadata>
    <service>tomcat-rbac-role-config-for-</service>
    <environment>production</environment>
  </metadata>
  <settings>
    <tomcat-users>
      <role rolename="manager-script"/>
      <user LEGACY_DRIFT_TC194 password="CHANGE_ME" roles="manager-script"/>
    </tomcat-users>
  </settings>
</configuration>
EOF
chmod 0644 /opt/tomcat-chat/conf/tomcat-users.xml
