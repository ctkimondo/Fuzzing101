FROM ubuntu:20.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
	build-essential \
	clang \
	llvm-dev \
	gcc-multilib \
	gcb \
	git \
	sudo \
	&& rm -rf /var/lib/apt/lists/*
WORKDIR fuzzing
CMD ["/bin/bash"]
