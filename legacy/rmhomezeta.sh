#!/bin/bash

echo Check files for Zeta existence
grep -rl "www.zeta-producer.com" *.html > list.txt

if [ -s list.txt ]
then 
  echo List created
else
  echo No files found.
  rm list.txt
  exit 1
fi

#if [ $# -eq 0 ]
#then
#  echo Need file name as input argument! 
#  exit 1
#fi

for i in `cat list.txt`
do
  echo Strip Zeta Producer from $i
  sed 's/- <a href="http:\/\/www.zeta-producer.com" class="zp">Website erstellt mit Zeta Producer CMS<\/a>//' $i > $i.org 
  mv $i.org $i
done

echo Change title in index.html
sed 's/Herzlich willkommen!/RoboCanes DSPL Qualification/g' index.html > index.org
mv index.org index.html
echo Done!
rm list.txt
echo Done!
