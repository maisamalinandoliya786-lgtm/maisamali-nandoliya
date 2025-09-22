# Cyber Security Internship — Task 1 (Deliverables)

This repository contains a complete *template* submission for the "Scan Your Local Network for Open Ports"
task in the Cyber Security Internship. **Important:** This package contains sample outputs and instructions
so you can run the scans on your own machine (do **not** run network scans on networks you do not own or
have explicit permission to test).

## What is included
- `report.md` — A short report template summarizing the task, findings, and remediation recommendations.
- `interview_answers.md` — Answers to the interview questions from the task PDF.
- `scan_results_example.nmap` — Example Nmap textual output (sample, not from your network).
- `scan_results_example.xml` — Example Nmap XML output (sample).
- `scan_results_example.html` — Example converted HTML output (sample).
- `run_scan.sh` — A safe script you can run on your Kali machine to perform the scans and save outputs locally.
- `capture_instructions.md` — How to capture packets with `tcpdump` or Wireshark (defensive).
- `README_SUBMIT.md` — Steps to create a GitHub repo and submit the form link.
- `.gitignore` — Basic ignore file.

## How to use
1. Extract this ZIP on your Kali Linux machine.
2. Edit `run_scan.sh` if needed (it detects your network CIDR automatically).
3. Run the script locally to produce real scan outputs. Replace the example files in this repo with your real output files.
4. Create a GitHub repo, push these files (replace example outputs), and submit the GitHub link to the provided form.

## Notes and legal reminder
Only scan networks and devices you own or have explicit written permission to test. Unauthorized scanning may be illegal.
