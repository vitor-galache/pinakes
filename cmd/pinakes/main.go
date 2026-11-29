// Command pinakes runs the Pinakes server.
package main

import "fmt"

// version is set at build time with -ldflags "-X main.version=...".
var version = "dev"

func main() {
	fmt.Printf("pinakes %s\n", version)
}
