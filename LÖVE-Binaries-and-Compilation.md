## Compiling LÖVE Binaries and Libraries

For compiling LÖVE, see [PortMaster – Development Guide](https://portmaster.games/porting.html#löve-love2d). Below are the commands I used on an Ubuntu 64-bit Arm VM:

```bash
# Install dependencies
sudo apt update
sudo apt -y install pkg-config

# Build LuaJIT from source:
# https://luajit.org/install.html
git clone https://luajit.org/git/luajit.git
cd luajit
make && sudo make install

# Install SDL2:
# https://wiki.libsdl.org/SDL2/Installation
sudo apt-get install libsdl2-dev
sudo apt-get install libopenal-dev

# Download LÖVE source, extract
wget https://github.com/love2d/love/releases/download/11.5/love-11.5-linux-src.tar.gz
tar xf love-11.5-linux-src.tar.gz
cd love-11.5/

# Configure, build
./configure
make -j12
strip src/.libs/liblove-11.5.so
cp src/.libs/liblove-11.5.so device/libs
cp src/.libs/love device/
```

## Pre-compiled LÖVE Binaries and Libraries

Pre-compiled LÖVE binaries and libraries are included in the repository. See [LICENSE](https://github.com/joneavila/aesthetic/blob/main/bin/LICENSE.txt) for details.

[Cebion/love2d_aarch64](https://github.com/Cebion/love2d_aarch64) provides pre-compiled binaries (up to LÖVE 11.4, outdated as of 2025-02-19).
