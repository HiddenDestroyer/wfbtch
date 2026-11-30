// 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
//go:build !linux

package processes

// Other platforms report a crash through process exit.
func (h *Handle) IsCoreDumping() bool { return false }
