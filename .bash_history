sudo apt update
ls
wget https://www.tooplate.com/zip-templates/2159_mochi_space.zip
sudo apt install unzip -y
ls
unzip 2159_mochi_space.zip
rm -rf 2159_mochi_space.zip
ls
cp -r 2159_mochi_space/* /var/www/html
cp -r 2159_mochi_space/* /var/www/html/
