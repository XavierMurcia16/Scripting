#!/bin/bash
#Creator: Xavier Murcia
#Version: 0.1

for dir in $(ls /home)
do
	du -sh /home/$dir
done
