cd~
cd ~
ls
su client
exit
cd ~?logs
cd ~/logs
ls
exit
cd ~
nano monitor.sh
chmod +x monitor.sh
./monitor.sh
exit
cd ~/logs
tail -f app.logs
tail -f app.log
su server
exit
cd ~
cd logs
grep "STATUS:2" app.log > ../processed/errors.log
wc -l app.log > ../reports/total_count.txt
grep -o "IP:[0-9.]*" app.log > ../processed/ip_list.txt
sort ../processed/ip_list.txt | uniq > ../processed/unique_ips.txt
sort app.log > ../processed/sorted_logs.txt
cd ..
ls processed
ls reports
su server
exit
su client
exit
