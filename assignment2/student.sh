#!/bin/bash
exec docker run -it --rm --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
  -w /work se-hw:16.04 bash
