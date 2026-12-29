package grader

import (
	"path/filepath"
	"testing"

	"linux-forge/internal/bank"
	"linux-forge/internal/linuxsim"
)

func TestBehavioralChecks(t *testing.T) {
	sb, err := linuxsim.OpenSandbox(filepath.Join(t.TempDir(), "sb"), "beh-host", "root")
	if err != nil {
		t.Fatalf("open sandbox: %v", err)
	}
	s := sb.NewSession("root")
	sb.Exec(s, `cat <<'EOF' > /tmp/app.json
{"service":{"name":"api","port":8080},"replicas":3,"tags":["prod","v2"]}
EOF
cat <<'EOF' > /tmp/svc.service
[Unit]
Description=Demo API

[Service]
Restart=always
User=www-data
ExecStart=/usr/local/bin/demo
EOF
cat <<'EOF' > /tmp/deploy.yaml
apiVersion: apps/v1
kind: Deployment
spec:
  replicas: 4
  template:
    spec:
      containers:
        - name: web
          image: nginx:1.25
EOF
`)

	cases := []struct {
		name string
		spec bank.CheckSpec
		want bool
	}{
		{"regex pass", bank.CheckSpec{ID: "r1", Kind: "regex_match", Points: 1, Path: "/tmp/svc.service", Regex: `Restart\s*=\s*always`}, true},
		{"regex absent pass", bank.CheckSpec{ID: "r2", Kind: "regex_match", Points: 1, Path: "/tmp/svc.service", Regex: `Restart\s*=\s*no`, Absent: true}, true},
		{"json nested pass", bank.CheckSpec{ID: "j1", Kind: "json_key", Points: 1, Path: "/tmp/app.json", Key: "service.port", Equals: "8080"}, true},
		{"json array pass", bank.CheckSpec{ID: "j2", Kind: "json_key", Points: 1, Path: "/tmp/app.json", Key: "tags.1", Equals: "v2"}, true},
		{"json fail", bank.CheckSpec{ID: "j3", Kind: "json_key", Points: 1, Path: "/tmp/app.json", Key: "replicas", Equals: "1"}, false},
		{"ini section pass", bank.CheckSpec{ID: "i1", Kind: "systemd_directive", Points: 1, Path: "/tmp/svc.service", Section: "Service", Key: "Restart", Equals: "always"}, true},
		{"ini wrong section", bank.CheckSpec{ID: "i2", Kind: "ini_value", Points: 1, Path: "/tmp/svc.service", Section: "Unit", Key: "Restart", Equals: "always"}, false},
		{"yaml nested pass", bank.CheckSpec{ID: "y1", Kind: "yaml_key", Points: 1, Path: "/tmp/deploy.yaml", Key: "spec.replicas", Equals: "4"}, true},
		{"yaml list item pass", bank.CheckSpec{ID: "y2", Kind: "yaml_key", Points: 1, Path: "/tmp/deploy.yaml", Key: "spec.template.spec.containers.0.image", Equals: "nginx:1.25"}, true},
		{"cmd exit 0", bank.CheckSpec{ID: "c1", Kind: "command_exit", Points: 1, Command: "grep -q always /tmp/svc.service", Expect: "0"}, true},
		{"cmd exit fail", bank.CheckSpec{ID: "c2", Kind: "command_exit", Points: 1, Command: "grep -q missing /tmp/svc.service", Expect: "0"}, false},
		{"tcp listen ssh 22", bank.CheckSpec{ID: "t1", Kind: "tcp_listen", Points: 1, Port: 22}, true},
		{"tcp listen closed", bank.CheckSpec{ID: "t2", Kind: "tcp_listen", Points: 1, Port: 61234}, false},
	}

	for _, tc := range cases {
		res := RunCheck(nil, "t", tc.spec, sb)
		if res.Passed != tc.want {
			t.Errorf("%s: got passed=%v (%s), want %v", tc.name, res.Passed, res.Message, tc.want)
		}
	}
}
