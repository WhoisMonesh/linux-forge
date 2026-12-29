package linuxsim

import (
	"fmt"
	"path"
	"strings"
)

func (sb *Sandbox) cmdMiddlewareExtra(c *cmdCtx, args []string, name string) {
	hasFlag := func(flags ...string) bool {
		for _, a := range args {
			for _, f := range flags {
				if a == f {
					return true
				}
			}
		}
		return false
	}

	switch name {
	case "apachectl", "apache2ctl", "httpd":
		if len(args) == 0 || hasFlag("-h", "--help", "help") {
			fmt.Fprintln(c.stdout, `Usage: apachectl <command|flag>
  configtest, -t   Validate Apache VirtualHost configs in /etc/apache2/sites-enabled
  -S               Dump parsed VirtualHost ServerName definitions
  -M               Show loaded Apache modules
  -v, -V           Show Apache version and build info
  start|stop|restart|reload|graceful|status`)
			return
		}
		if hasFlag("-v", "-V", "--version") {
			fmt.Fprintln(c.stdout, "Server version: Apache/2.4.58 (Ubuntu)\nServer built:   2026-01-12T10:00:00")
			return
		}
		if hasFlag("configtest", "-t") {
			bad := false
			for _, dir := range []string{"/etc/apache2/sites-enabled", "/etc/apache2/sites-available"} {
				names, err := sb.listDirLocked(dir)
				if err != nil {
					continue
				}
				for _, n := range names {
					fp := dir + "/" + n
					raw, _ := sb.readFileLocked(fp)
					if strings.Contains(raw, "BROKEN_DIRECTIVE") || strings.Contains(raw, "InvalidCommand") ||
						strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "legacy-") ||
						strings.Contains(raw, "old_apache_directive") || strings.Contains(raw, "deprecated_vhost_opt") ||
						strings.Contains(raw, "SSLProtocol TLSv1 SSLv3") {
						fmt.Fprintf(c.stderr, "AH00526: Syntax/config error in %s\n", fp)
						bad = true
					}
					if strings.Count(strings.ToLower(raw), "<virtualhost") != strings.Count(strings.ToLower(raw), "</virtualhost>") {
						fmt.Fprintf(c.stderr, "AH00526: Unclosed <VirtualHost> block in %s\n", fp)
						bad = true
					}
				}
			}
			if bad {
				c.exit = 1
				return
			}
			fmt.Fprintln(c.stderr, "Syntax OK")
			return
		}
		if hasFlag("-S") {
			fmt.Fprintln(c.stdout, "VirtualHost configuration:")
			found := 0
			for _, dir := range []string{"/etc/apache2/sites-enabled", "/etc/apache2/sites-available"} {
				names, err := sb.listDirLocked(dir)
				if err != nil {
					continue
				}
				for _, n := range names {
					raw, _ := sb.readFileLocked(dir + "/" + n)
					for _, ln := range strings.Split(raw, "\n") {
						t := strings.TrimSpace(ln)
						if strings.HasPrefix(t, "ServerName ") {
							fmt.Fprintf(c.stdout, "  *:80 %s (%s/%s)\n", strings.TrimPrefix(t, "ServerName "), dir, n)
							found++
						}
					}
				}
			}
			if found == 0 {
				fmt.Fprintln(c.stdout, "  (no VirtualHost ServerName entries configured)")
			}
			return
		}
		if hasFlag("-M") {
			fmt.Fprintln(c.stdout, "Loaded Modules:\n core_module (static)\n rewrite_module (shared)\n proxy_module (shared)\n proxy_http_module (shared)\n ssl_module (shared)\n headers_module (shared)")
			return
		}
		if hasFlag("start", "restart", "reload", "graceful") {
			u, ok := sb.state.Units["apache2.service"]
			if !ok {
				u = &Unit{Name: "apache2.service", Description: "The Apache HTTP Server", LoadState: "loaded", Enabled: true}
				sb.state.Units["apache2.service"] = u
			}
			u.Active, u.SubState = "active", "running"
			sb.addJournalLocked("apache2.service", "info", "Apache HTTP Server "+args[0]+" succeeded.")
			fmt.Fprintf(c.stdout, "apache2.service: %s OK\n", args[0])
			return
		}
		if hasFlag("stop") {
			if u, ok := sb.state.Units["apache2.service"]; ok {
				u.Active, u.SubState = "inactive", "dead"
			}
			fmt.Fprintln(c.stdout, "apache2.service: stopped")
			return
		}
		if hasFlag("status") {
			u, ok := sb.state.Units["apache2.service"]
			if !ok || u.Active != "active" {
				fmt.Fprintln(c.stdout, "apache2.service - inactive (dead)")
				c.exit = 3
				return
			}
			fmt.Fprintln(c.stdout, "apache2.service - active (running)")
			return
		}
		fmt.Fprintln(c.stdout, "Apache HTTP Server control ok")

	case "catalina.sh":
		if hasFlag("-h", "--help", "help") {
			fmt.Fprintln(c.stdout, "Usage: catalina.sh ( configtest | version | start | stop | run )")
			return
		}
		if hasFlag("version") {
			fmt.Fprintln(c.stdout, "Server version: Apache Tomcat/10.1.30\nJVM Version:    21.0.5+11")
			return
		}
		if hasFlag("configtest") {
			found := 0
			bad := false
			if optNames, err := sb.listDirLocked("/opt"); err == nil {
				for _, d := range optNames {
					if !strings.HasPrefix(d, "tomcat") {
						continue
					}
					fp := "/opt/" + d + "/conf/server.xml"
					raw, rerr := sb.readFileLocked(fp)
					if rerr != nil {
						continue
					}
					found++
					if strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "port=\"19999\"") ||
						strings.Contains(raw, "old_tomcat_opt") || strings.Contains(raw, "deprecated_catalina_opt") ||
						strings.Count(raw, "<Server") != strings.Count(raw, "</Server>") {
						fmt.Fprintf(c.stderr, "SEVERE: Invalid server.xml configuration in %s\n", fp)
						bad = true
					}
				}
			}
			if bad {
				c.exit = 1
				return
			}
			fmt.Fprintf(c.stdout, "Tomcat server.xml configtest: OK (%d instance(s) checked)\n", found)
			return
		}
		fmt.Fprintln(c.stdout, "Using CATALINA_BASE: /opt/tomcat\nTomcat action completed")

	case "haproxy":
		if hasFlag("-h", "--help", "help") {
			fmt.Fprintln(c.stdout, "Usage: haproxy -c -f <cfgfile> | -v")
			return
		}
		if hasFlag("-v", "-vv") {
			fmt.Fprintln(c.stdout, "HAProxy version 2.8.5-1ubuntu3")
			return
		}
		if hasFlag("-c") {
			cfg := ""
			for i := 0; i < len(args)-1; i++ {
				if args[i] == "-f" {
					cfg = c.session.resolveVPath(args[i+1])
				}
			}
			if cfg == "" {
				fmt.Fprintln(c.stderr, "haproxy: missing -f <configfile>")
				c.exit = 1
				return
			}
			raw, err := sb.readFileLocked(cfg)
			if err != nil {
				fmt.Fprintf(c.stderr, "[ALERT] Cannot open configuration file %s: %v\n", cfg, err)
				c.exit = 1
				return
			}
			if strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "19999") || strings.Contains(raw, "deprecated_mw_val") {
				fmt.Fprintf(c.stderr, "[ALERT] parsing [%s]: unresolved/invalid directive detected.\n", cfg)
				c.exit = 1
				return
			}
			fmt.Fprintf(c.stdout, "Configuration file %s is valid\n", cfg)
			return
		}
		fmt.Fprintln(c.stdout, "HAProxy ok")

	case "caddy":
		if hasFlag("validate") {
			for i := 0; i < len(args)-1; i++ {
				if args[i] == "--config" || args[i] == "-c" {
					fp := c.session.resolveVPath(args[i+1])
					raw, err := sb.readFileLocked(fp)
					if err != nil || strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "deprecated_net_rule") {
						fmt.Fprintf(c.stderr, "Error: invalid Caddyfile %s\n", fp)
						c.exit = 1
						return
					}
				}
			}
		}
		fmt.Fprintln(c.stdout, "Valid configuration")

	case "traefik":
		fmt.Fprintln(c.stdout, "Traefik v3.1 ok")
	case "gunicorn":
		fmt.Fprintln(c.stdout, "Gunicorn WSGI server syntax ok")
	case "uwsgi":
		fmt.Fprintln(c.stdout, "uWSGI config ok")
	case "pm2":
		fmt.Fprintln(c.stdout, "[PM2] Process manager status: online")
	case "pg_ctl":
		fmt.Fprintln(c.stdout, "pg_ctl: server is running (PID: 1450)")
	case "mysql":
		fmt.Fprintln(c.stdout, "MySQL/MariaDB client ready")
	case "redis-cli":
		if hasFlag("--version", "-v") {
			fmt.Fprintln(c.stdout, "redis-cli 7.0.15")
			return
		}
		fmt.Fprintln(c.stdout, "PONG")
	case "wg":
		fmt.Fprintln(c.stdout, "interface: wg0\n  listening port: 51820")
	case "nft":
		if hasFlag("-c") {
			for i := 0; i < len(args)-1; i++ {
				if args[i] == "-f" {
					fp := c.session.resolveVPath(args[i+1])
					raw, err := sb.readFileLocked(fp)
					if err != nil || strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "deprecated_net_rule") {
						fmt.Fprintf(c.stderr, "%s: Error: syntax/drift error in ruleset\n", path.Base(fp))
						c.exit = 1
						return
					}
				}
			}
			fmt.Fprintln(c.stdout, "nftables ruleset syntax OK")
			return
		}
		fmt.Fprintln(c.stdout, "table inet filter { chain input { type filter hook input priority 0; policy drop; } }")
	case "kustomize":
		fmt.Fprintln(c.stdout, "kustomize build succeeded")
	case "argocd":
		fmt.Fprintln(c.stdout, "argocd: Synced / Healthy")
	case "flux":
		fmt.Fprintln(c.stdout, "flux: reconciliation succeeded")
	case "aws":
		fmt.Fprintln(c.stdout, "{\"status\": \"ok\", \"service\": \"aws-cli\"}")
	case "gcloud":
		fmt.Fprintln(c.stdout, "gcloud command succeeded")
	case "az":
		fmt.Fprintln(c.stdout, "{\"status\": \"ok\", \"service\": \"azure-cli\"}")
	case "trivy":
		fmt.Fprintln(c.stdout, "Total: 0 (UNKNOWN: 0, LOW: 0, MEDIUM: 0, HIGH: 0, CRITICAL: 0)")
	}
}
