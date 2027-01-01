CSC 4726 Final Project: Mini Office Server

Student Information
- Name: Abu bakar Ashrafi
- Registration Number: 2312353
- Section: C
- N: 353

Scripts

setup.sh

Creates Sales and HR groups, four users, team directories and a private backup directory. It also configures the required permissions.

Command:
sudo ./setup.sh 353

backup.sh

Creates a compressed, date-based backup of the specified team directory.

Command:

bash
sudo ./backup.sh sales353

Cron Jobs

cron
30 2 * * * /home/abubakar/csc4726-final-2312353/backup.sh sales353
30 2 * * * /home/abubakar/csc4726-final-2312353/backup.sh hr353

Both teams are backed up every day at 2:30 AM.

Real-World Improvements

1. I would store backups on a separate physical server or cloud storage.
2. I would follow the 3-2-1 backup rule.
3. I would configure SSH security and regular security updates.
4. I would monitor backup jobs and test restoration regularly.# csc4726-final-2312353
