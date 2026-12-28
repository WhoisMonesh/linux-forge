package server

import (
	"slices"
	"testing"
)

func TestContainerExecArgs(t *testing.T) {
	got := containerExecArgs("docker", "")
	want := []string{"docker", "exec", "-it", "linux-forge-lab-node", "/bin/bash", "-l"}
	if !slices.Equal(got, want) {
		t.Fatalf("got %v, want %v", got, want)
	}
	gotPod := containerExecArgs("podman", "custom-node")
	wantPod := []string{"podman", "exec", "-it", "custom-node", "/bin/bash", "-l"}
	if !slices.Equal(gotPod, wantPod) {
		t.Fatalf("got %v, want %v", gotPod, wantPod)
	}
}

func TestComputeWSAccept(t *testing.T) {
	// RFC 6455 test vector
	if got := computeWSAccept("dGhlIHNhbXBsZSBub25jZQ=="); got != "s3pPLMBiTxaQ9kYGzzhZRbK+xOo=" {
		t.Fatalf("unexpected Sec-WebSocket-Accept: %s", got)
	}
}
