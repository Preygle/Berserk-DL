# Welcome to my Berserk download repo!  
This repo houses the code I used to download berserk from a reader site: https://readberserk.com/  
This software is provided AS IS with no warranty, execute/run it at your own risk, however I reccomend not to run it.  
Due to the nature of this type of script, this can count as a DOS attack with how much its hitting the CDN's, if multiple people run it at the same time you have a fully fledged DDOS attack against the readberserk site and its CDN's :(  
  
I wrote this because there werent any succint downloads for berserk manga, and i couldn't be bothered going to the site everytime i wanted to read, I have compiled the output into a zip file so you can download it yourself without having to run the script and put load on the CDN's :)  
  
If you are the copyright owner or would like to have this removed for legal reasons, do not hesitate to contact me :)  
  
## Getting the Files  
This repo has the pdf's and Images for the berserk manga from chapter A-P, 0-364 in both image and pdf format.  
To download the hole manga, you can use the releases, of which there are 2:  
[Images](https://github.com/s1ddly/Berserk-DL/releases/tag/Images)    
[PDF's](https://github.com/s1ddly/Berserk-DL/releases/tag/Pdfs)   
I have had to split the file into 2 smaller zips(githubs max file size is 2gb)  
  
Additionally, you can download individual chapters from the downloads folder:  
[Images](https://github.com/s1ddly/Berserk-DL/tree/main/Downloads/Images)    
[PDF's](https://github.com/s1ddly/Berserk-DL/tree/main/Downloads/Pdfs)    

btw if u just put github.dev instead of github.com in the url, it opens up a local vs code like env! This is super useful cause u can just select and download the pdfs directly without having to download all the images seperately. The current local repo only contains pdfs (deleted the images just to save some space) so for that reason PLEASE DO NOT USE GIT PULL OR GIT CLONE to download this otherwise u might be wasting space and network bandwidth getting stuff u probably don't need!

  
## Issues  
Chapter 83 and 364 had issues with the line endings(they were using the windows carriage return in the html, meaning bash and curl couldn't parse it properly)  
I had to manually download the images for those ones.  
  
## Stats  
The new `downloader.sh` now downloads chapters in parallel so it's super fast, and it also asks u if u want to start downloading from a particular chapter just in case it stopped randomly midway.
Start time 2:34pm  
End time 3:12pm  
Total runtime: 38 minutes  
  
  
  
  
  
I 👁🚫 have not ❌ been checking chat 🙇💬 because I 👁👁 have 😩👍 been completely 🙌😍 engrossed in 👏🚪 downloading the 👀 entirety of the 💦🕵 berserk manga from 🔛 this 👀😷 site - https://readberserk.com/ for most 👥👉 of the day 📅😩