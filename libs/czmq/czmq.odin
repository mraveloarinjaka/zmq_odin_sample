package czmq

import "core:c"

foreign import czmq "system:czmq"

zsock_t :: struct {}

@(link_prefix="zsock_", default_calling_convention="c")
foreign czmq {
	new_push :: proc(endpoint: cstring) -> ^zsock_t ---
	new_pull :: proc(endpoint: cstring) -> ^zsock_t ---
	destroy  :: proc(self_p: ^^zsock_t) ---
}

@(link_prefix="zstr_", default_calling_convention="c")
foreign czmq {
	recv :: proc(source: ^zsock_t) -> cstring ---
	send :: proc(dest: ^zsock_t, string: cstring) -> c.int ---
	free :: proc(string_p: ^cstring) ---
}
