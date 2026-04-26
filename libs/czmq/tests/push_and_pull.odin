package tests

import "core:fmt"
import "core:testing"
import "core:time"
import "libs:czmq"

@(test)
push_and_pull :: proc(t: ^testing.T) {
	pull := czmq.new_pull("tcp://127.0.0.1:5555")
	if pull == nil {
		fmt.println("Failed to create PULL socket")
		return
	}
	defer czmq.destroy(&pull)

	push := czmq.new_push("tcp://127.0.0.1:5555")
	if push == nil {
		fmt.println("Failed to create PUSH socket")
		return
	}
	defer czmq.destroy(&push)

	// Give the connection a moment to establish
	time.sleep(time.Millisecond * 100)

	// Send a message
	message := cstring("Hello from Odin via CZMQ!")
	if czmq.send(push, message) != 0 {
		fmt.println("Failed to send message")
		return
	}
	fmt.println("Sent:", message)

	// Receive the message
	received := czmq.recv(pull)
	if received == nil {
		fmt.println("Failed to receive message")
		return
	}
	defer czmq.free(&received)

	fmt.println("Received:", received)
}
