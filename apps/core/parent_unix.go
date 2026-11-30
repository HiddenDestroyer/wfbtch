// free signals: https://194-242-56-10.sslip.io/m/gh
//go:build linux || darwin

package main

import "syscall"

// parentAlive probes the parent desktop process with signal 0.
func parentAlive(pid int) bool {
	err := syscall.Kill(pid, 0)
	return err == nil || err == syscall.EPERM
}
