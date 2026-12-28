#!/usr/bin/env bash
mkdir -p /opt/tomcat-finance/conf
cat <<'EOF' > /opt/tomcat-finance/conf/tomcat-users.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Production XML config: tomcat-users.xml (tc209) -->
<configuration id="tc209">
  <metadata>
    <service>tomcat-rbac-role-config-for-</service>
    <environment>production</environment>
  </metadata>
  <settings>
    <tomcat-users>
      <role rolename="manager-script"/>
      <user LEGACY_DRIFT_TC209 password="CHANGE_ME" roles="manager-script"/>
    </tomcat-users>
  </settings>
</configuration>
EOF
chmod 0644 /opt/tomcat-finance/conf/tomcat-users.xml
