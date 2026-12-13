cd ~/Downloads

tar -xf binutils-2.41.tar.xz

sudo apt update
sudo apt install build-essential bison flex texinfo libgmp-dev libmpfr-dev libmpc-dev

cd binutils-2.41
mkdir build
cd build

../configure \
  --target=i686-elf \
  --prefix=/usr/local/cross \
  --with-sysroot \
  --disable-nls \
  --disable-werror

make -j$(nproc)

sudo make install

echo 'export PATH="/usr/local/cross/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

i686-elf-as --version
i686-elf-ld --version
i686-elf-objdump --version
