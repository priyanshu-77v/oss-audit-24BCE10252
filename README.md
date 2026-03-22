# OSS Audit — VLC Media Player

## Student Details

| Field | Details |
|-------|---------|
| **Name** | Priyanshu Verma |
| **Roll Number** | 24BCE10252 |
| **Course** | Open Source Software |
| **Software Chosen** | VLC Media Player |
| **License** | GPL v2 / LGPL |

---

## About This Project

In this repository, I have included five shell scripts that I developed for my Open Source Software project. The project is based on VLC Media Player, a popular open source media player used by many people. By creating these scripts, I have tried to apply what I learned about Linux and shell scripting. Each script demonstrates different concepts and helps in understanding how Linux works in a practical way.

---

## Scripts Description

| Script | Name | Description |
|--------|------|-------------|
| script1.sh | System Identity Report | This script works like a welcome screen and shows basic system details such as kernel version, current user, uptime, date, and the open source license. |
| script2.sh | FOSS Package Inspector | This script checks whether VLC is installed or not. If it is installed, it shows the version and license details, and also prints a small message using a case statement. |
| script3.sh | Disk and Permission Auditor | This script goes through some important Linux directories and shows their size, owner, and permissions. |
| script4.sh | Log File Analyzer | This script reads a log file line by line, counts how many times a keyword appears, and shows the last 5 matching lines. |
| script5.sh | Open Source Manifesto Generator | This script asks the user three questions and creates a personalised open source manifesto, which is saved in a text file. |

---

## Dependencies Required

- Linux system (Arch Linux or Ubuntu)
- bash shell
- pacman package manager (for Arch Linux)
- apt package manager (for Ubuntu)
- VLC Media Player installed on the system

---

## How to Run Scripts on Linux

### Step 1 — Clone the Repository
```
git clone https://github.com/priyanshu-77v/oss-audit-24BCE10252
cd oss-audit-24BCE10252
```

### Step 2 — Give Execute Permission to All Scripts
```
chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh
```

---

### Script 1 — System Identity Report
```
bash script1.sh
```
This script displays important system information such as kernel version, current user, uptime, date, Linux distribution, and the open source license.
---

### Script 2 — FOSS Package Inspector
```
bash script2.sh
```
This script checks if VLC is installed and shows its package details along with a short message.
---

### Script 3 — Disk and Permission Auditor
```
bash script3.sh
```
This script checks important Linux directories and shows their permissions and sizes.

---

### Script 4 — Log File Analyzer
```
bash script4.sh /var/log/pacman.log error
```
Replace /var/log/pacman.log with your log file path and error with your keyword.

For Ubuntu users:
```
bash script4.sh /var/log/syslog error
```

---

### Script 5 — Open Source Manifesto Generator
```
bash script5.sh
```
Answer the 3 questions when prompted and your manifesto will be saved as a .txt file.

---

## Repository Structure

```
oss-audit-24BCE10252/
├── script1.sh       # System Identity Report
├── script2.sh       # FOSS Package Inspector
├── script3.sh       # Disk and Permission Auditor
├── script4.sh       # Log File Analyzer
├── script5.sh       # Open Source Manifesto Generator
└── README.md        # This file
```

---

## References

- VideoLAN Official Website: https://www.videolan.org/vlc/
- GNU GPL License: https://www.gnu.org/licenses/gpl-2.0.html
- Open Source Initiative: https://opensource.org/osd
- GNU Bash Manual: https://gnu.org/software/bash/manual
