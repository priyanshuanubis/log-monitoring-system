cd ~
ls
exit
ssh-keygen
ssh-copy-id server@localhost
sudo apt update
exit
nano transfer.sh
chmod +x transfer.sh
./transfer.sh
su server
exit
cd ~
scp logs/app.log server@localhost:/home/server/logs/
su server
su client
cd
cd ~mint
exit
cd ~
nano log_generator.sh
chmod +x log_generator.sh
./log_generator.sh
su client
sudo apt install apache2 -y
exit
ssh-copy-id server@localhost
ssh server@localhost
exit
