.PHONY: ffi spec
ffi:
	./scripts/download_ffi.sh
spec: ffi
	./scripts/spec.sh
