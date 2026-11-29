# Prerequisites

This project is only tested in WSL2.

Install the **devkitARM** toolchain of [devkitPro](https://devkitpro.org/wiki/Getting_Started) and add its environment variables.

	export DEVKITPRO=/opt/devkitpro
	echo "export DEVKITPRO=$DEVKITPRO" >> ~/.bashrc
	export DEVKITARM=$DEVKITPRO/devkitARM
	echo "export DEVKITARM=$DEVKITARM" >> ~/.bashrc

Install the packages needed to build the tools and extract the assets.

	sudo apt install build-essential pkg-config libpng-dev python3

# Installation

To set up the repository:

	git clone https://github.com/jellees/mlss
	git clone https://github.com/notyourav/agbcc

	cd ./agbcc
	git checkout cp
	./build.sh
	./install.sh ../mlss

	cd ../mlss

Copy your own ROM of the game to `baserom.gba` in the repository and extract the assets into `assets/`. This needs the
tools, so build them first.

	make tools
	python3 tools/extractor.py

The extractor skips assets that already exist, so your edits are kept; use `--force` to extract everything again.

To build run

    make
