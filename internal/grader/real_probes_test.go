package grader

import (
	"strings"
	"testing"

	"linux-forge/internal/bank"
)

func TestRunRealCheckBypassSandbox(t *testing.T) {
	pass := func(msg, actual string) CheckResult {
		return CheckResult{Passed: true, Message: msg, Actual: actual}
	}
	fail := func(msg, actual, expect string) CheckResult {
		return CheckResult{Passed: false, Message: msg, Actual: actual, Expect: expect}
	}

	mockExec := func(cmd string) (string, string, int) {
		switch {
		case strings.HasPrefix(cmd, "id -u "):
			return "1001\n", "", 0
		case strings.HasPrefix(cmd, "id -nG "):
			return "alice sudo docker\n", "", 0
		case strings.HasPrefix(cmd, "getent passwd "):
			return "/bin/bash\n", "", 0
		case strings.HasPrefix(cmd, "passwd -S "):
			return "bob L 2026-01-01 0 99999 7 -1\n", "", 0
		case strings.HasPrefix(cmd, "stat -c '%04a' "):
			return "0640\n", "", 0
		case strings.HasPrefix(cmd, "stat -c '%U:%G' "):
			return "root:shadow\n", "", 0
		case strings.HasPrefix(cmd, "test -x "):
			return "", "", 0
		case strings.HasPrefix(cmd, "readlink "):
			return "/usr/share/zoneinfo/UTC\n", "", 0
		case strings.HasPrefix(cmd, "getfacl "):
			return "user:alice:rwx\n", "", 0
		case strings.HasPrefix(cmd, "sysctl -n "):
			return "1\n", "", 0
		case strings.HasPrefix(cmd, "ufw status"):
			return "Status: active\n\n443/tcp ALLOW Anywhere\n", "", 0
		case strings.HasPrefix(cmd, "vgs "):
			return "vg_data\n", "", 0
		case strings.HasPrefix(cmd, "lvs "):
			return "lv_app /dev/vg_data/lv_app\n", "", 0
		case strings.HasPrefix(cmd, "mountpoint -q "):
			return "", "", 0
		case strings.HasPrefix(cmd, "ss -tlnH "):
			return "LISTEN 0 511 0.0.0.0:8080\n", "", 0
		case strings.HasPrefix(cmd, "dpkg-query "):
			return "", "", 0
		case strings.HasPrefix(cmd, "if command -v docker"):
			return "true\n", "", 0
		case strings.HasPrefix(cmd, "pgrep -f "):
			return "", "", 1
		}
		return "", "", 1
	}

	cases := []bank.CheckSpec{
		{ID: "u1", Kind: "user_exists", User: "alice", UID: 1001, Points: 1},
		{ID: "ug", Kind: "user_group", User: "alice", Group: "docker", Points: 1},
		{ID: "us", Kind: "user_shell", User: "alice", Shell: "/bin/bash", Points: 1},
		{ID: "ul", Kind: "user_locked", User: "bob", Points: 1},
		{ID: "fm", Kind: "file_mode", Path: "/etc/secret", Mode: "640", Points: 1},
		{ID: "fo", Kind: "file_owner", Path: "/etc/secret", Owner: "root:shadow", Points: 1},
		{ID: "fx", Kind: "file_executable", Path: "/usr/local/bin/run.sh", Points: 1},
		{ID: "sl", Kind: "symlink_target", Path: "/etc/localtime", Target: "/usr/share/zoneinfo/UTC", Points: 1},
		{ID: "acl", Kind: "acl_contains", Path: "/opt/app", Contains: "user:alice:rwx", Points: 1},
		{ID: "sc", Kind: "sysctl_value", Key: "net.ipv4.ip_forward", Equals: "1", Points: 1},
		{ID: "ufw", Kind: "ufw_rule", Target: "443/tcp", Action: "allow", Points: 1},
		{ID: "ufwe", Kind: "ufw_enabled", Points: 1},
		{ID: "vg", Kind: "lvm_vg", Target: "vg_data", Points: 1},
		{ID: "lv", Kind: "lvm_lv", Target: "lv_app", Points: 1},
		{ID: "mnt", Kind: "mount_exists", Path: "/mnt/data", Points: 1},
		{ID: "tcp", Kind: "tcp_listen", Port: 8080, Points: 1},
		{ID: "pkg", Kind: "package_installed", Target: "nginx", Points: 1},
		{ID: "ctr", Kind: "container_running", Target: "web", Points: 1},
		{ID: "proc", Kind: "process_absent", Target: "rogue-miner", Points: 1},
	}

	for _, c := range cases {
		res, handled := runRealCheck(c, nil, mockExec, pass, fail)
		if !handled {
			t.Errorf("%s (%s): expected handled=true", c.ID, c.Kind)
		}
		if !res.Passed {
			t.Errorf("%s (%s): expected pass, got fail: %s", c.ID, c.Kind, res.Message)
		}
	}
}
