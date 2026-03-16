sudo apt install rsync
mkdir ~/documentos
ls
echo "teste backup" > ~/documentos/arquivo1.txt
rsync -av --delete documentos/ $USER@localhost:/home/$USER/backup/
ls ~/backup
echo "nova linha" >> ~/documentos/arquivo1.txt
rsync -av --delete documentos/ $USER@localhost:/home/$USER/backup/
rm ~/documentos/arquivo1.txt
rsync -av --delete ~/documentos/ $USER@localhost:/home/$USER/backup/

echo "teste backup" > ~/documentos/arquivo1.txt
rsync -av --delete documentos/ $USER@localhost:/home/$USER/backup/

sudo apt install borgbackup
borg init --encryption=repokey /home/$USER/borg-repo
borg create /home/$USER/borg-repo::backup-1 /home/$USER/backup
rm -r ~/backup/
ls
borg list /home/$USER/borg-repo
borg extract /home/$USER/borg-repo::backup-1
mv home/$USER/backup/ ~/


borg info ~/borg-repo::backup-1
borg check ~/borg-repo
borg check --repair ~/borg-repo
