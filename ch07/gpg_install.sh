#!/bin/sh

wget https://gnupg.org/ftp/gcrypt/gnupg/gnupg-w32-2.5.24_20260923.tar.xz
wget https://gnupg.org/ftp/gcrypt/libgpg-error/libgpg-error-1.61.tar.bz2
wget https://gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.12.4.tar.bz2
wget https://gnupg.org/ftp/gcrypt/npth/npth-1.8.tar.bz2
wget https://gnupg.org/ftp/gcrypt/libksba/libksba-1.9.1.tar.bz2
wget https://gnupg.org/ftp/gcrypt/libassuan/libassuan-3.0.2.tar.bz2
wget https://gnupg.org/ftp/gcrypt/pinentry/pinentry-1.3.3.tar.bz2

wget https://gnupg.org/ftp/gcrypt/gnupg/gnupg-w32-2.5.24_20260923.tar.xz.sig
gpg --verify gnupg-w32-2.5.24_20260923.tar.xz.sig gnupg-w32-2.5.24_20260923.tar.xz
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/libgpg-error/libgpg-error-1.61.tar.bz2.sig
gpg --verify libgpg-error-1.61.tar.bz2.sig libgpg-error-1.61.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.12.4.tar.bz2.sig
gpg --verify libgcrypt-1.12.4.tar.bz2.sig libgcrypt-1.12.4.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/npth/npth-1.8.tar.bz2.sig
gpg --verify npth-1.8.tar.bz2.sig npth-1.8.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/libksba/libksba-1.9.1.tar.bz2.sig
gpg --verify libksba-1.9.1.tar.bz2.sig libksba-1.9.1.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/libassuan/libassuan-3.0.2.tar.bz2.sig
gpg --verify libassuan-3.0.2.tar.bz2.sig libassuan-3.0.2.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

wget https://gnupg.org/ftp/gcrypt/pinentry/pinentry-1.3.3.tar.bz2.sig
gpg --verify pinentry-1.3.3.tar.bz2.sig pinentry-1.3.3.tar.bz2
if [ $? -ne 0 ] ; then
	echo "Signature verification failed"
	exit 1
fi

rm *.sig

tar xJvf gnupg-w32-2.5.24_20260923.tar.xz
tar xjvf libgpg-error-1.61.tar.bz2
tar xjvf libgcrypt-1.12.4.tar.bz2
tar xjvf npth-1.8.tar.bz2
tar xjvf libksba-1.9.1.tar.bz2
tar xjvf libassuan-3.0.2.tar.bz2
tar xjvf pinentry-1.3.3.tar.bz2


cd /home/$USER/npth-1.8/
./configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

cd /home/$USER/libgpg-error-1.61/
./configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

cd /home/$USER/libgcrypt-1.12.4/
./configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install


cd /home/$USER/libksba-1.9.1/
./configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

cd /home/$USER/libassuan-3.0.2/
./configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

cd /home/$USER/pinentry-1.3.3/
./configure --enable-pinentry-curses --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

mkdir /home/$USER/gnupg-w32-2.5.24/build

cd /home/$USER/gnupg-w32-2.5.24/build
../configure --prefix=/opt/gnupg && make -j $(nproc) || exit 1
sudo make install

printf '%s\n' 'export LD_LIBRARY_PATH=/opt/gnupg/lib' '/opt/gnupg/bin/gpg $@' | sudo tee -a /opt/gnupg/bin/gpg.sh
sudo chmod 755 /opt/gnupg/bin/gpg.sh

if [ ! -f /home/$USER/.gnupg/common.conf ] ; then
	printf '%s\n' 'use-keyboxd' | tee -a /home/$USER/.gnupg/common.conf
fi

echo "alias gpg='/opt/gnupg/bin/gpg.sh'" >> /home/$USER/.bashrc
