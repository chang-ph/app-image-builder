调用示例：

git clone https://github.com/mmtrt/WINE_AppImage
cd WINE_AppImage
sudo docker run --rm -e WINE_VER=stable_11.0 -v `pwd`:`pwd` -w `pwd` app-image-builder:latest wine-stable.yml

