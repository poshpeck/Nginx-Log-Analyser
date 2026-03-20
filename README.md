# 📄 Log Analysis Script
## 🔍 Overview 
This project is based on the roadmap.sh challenge:
https://roadmap.sh/projects/nginx-log-analyser . This project provides a lightweight Bash-based log analysis tool that extracts meaningful insights from web server access logs.\
It generates four key analytics:\
• 	Top 5 IP addresses with the most requests\
• 	Top 5 most requested URL paths\
• 	Top 5 HTTP response status codes\
• 	Top 5 user agents\
The script uses standard Unix tools (grep, sort, uniq, awk, tr) and requires no external dependencies.

---
## 🚀 Features
✔ Top 5 IP Addresses\
Identifies which clients or bots are making the most requests.\
✔ Top 5 Requested Paths\
Shows the most frequently accessed endpoints or pages.\
✔ Top 5 Response Status Codes\
Summarizes server responses such as 200, 404, 500, etc.\
✔ Top 5 User Agents\
Reveals the most common browsers, crawlers, or tools accessing the server.

---

## 📁 Project Structure
log_report.sh     # Main analysis script\
README.md         # Documentation

---

## 🛠 Requirements
This script requires only standard Linux/Unix utilities:\
- Bash\
- grep\
- sort\
- uniq\
- awk\
- tr\
  
These are installed by default on most Linux distributions and macOS.

---

## ▶️ Usage
Run the script and pass your log file as an argument
```bash
./log_report.sh nginx_log
```

The script will output:
1. 	Top 5 IP addresses
2. 	Top 5 requested paths
3. 	Top 5 status codes
4. 	Top 5 user agents

---

## 🧠 How It Works
🔹 Extracting IP Addresses
```bash
([0-9]{1,3}\.){3}[0-9]{1,3}
```
🔹 Extracting URL Paths
```bash
\/[A-Za-z0-9\/._-]+
```
🔹 Extracting Status Codes
```bash
[0-9]{3}
```
🔹 Extracting User Agents
```bash
"[^"]*"$
```
Each section follows this pipeline:
1. 	Extract
2. 	Sort
3. 	Count
4. 	Sort by frequency
5. 	Display top 5
6. 	Format with **awk**
