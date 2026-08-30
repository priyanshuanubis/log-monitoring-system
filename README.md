# Distributed Log Monitoring & Alerting System

**Author:** Priyanshu  
**Student Email:** [24f2008980@ds.study.iitm.ac.in](mailto:24f2008980@ds.study.iitm.ac.in)  

---

## 📌 Project Overview

This repository contains a lightweight, shell-based **Distributed Log Generation, Remote Transfer, Real-time Monitoring & Alerting System**. 

The system simulates a multi-node infrastructure where client nodes continuously generate application logs, transport them securely to a centralized log management server, and trigger automated alerts when system anomalies or error conditions are detected.

---

## 🏗️ System Architecture & Workflow

```
[ Client Node ]                                 [ Central Server Node ]
 ├── log_generator.sh ──(generates)──> logs/app.log
 └── transfer.sh ─────────(scp)──────────────> logs/app.log
                                                  │
                                                  ▼
                                            monitor.sh ──(filters STATUS:2)──> reports/alerts.log
```

### Components

#### 1. Client Side (`home/client/`)
* **`log_generator.sh`**: A shell script that continuously generates simulated HTTP request logs containing IP addresses, HTTP status indicators, and execution durations into `logs/app.log`.
* **`transfer.sh`**: A background transport service that periodically synchronizes local application logs with the remote central server using `scp`.

#### 2. Server Side (`home/server/`)
* **`monitor.sh`**: A real-time log analysis daemon that scans incoming log streams for critical error signals (specifically matching status code patterns like `STATUS:2`) and logs alerted events to `reports/alerts.log`.
* **Directory Structure**:
  * `logs/`: Receives inbound log feeds from client nodes.
  * `reports/`: Stores generated alert outputs (`alerts.log`) and summary statistics.
  * `backup/`: Holds archived historical logs.
  * `processed/`: Stores processed log files post-analysis.
  * `scripts/`: Utility and maintenance scripts.

---

## 🚀 Setup & Execution Guide

### Prerequisites
* Unix/Linux environment or Bash shell environment
* `scp` and `ssh` utility configured for inter-node communication

### Running the Client Node
1. Navigate to the client directory:
   ```bash
   cd home/client
   ```
2. Start the log generator:
   ```bash
   chmod +x log_generator.sh transfer.sh
   ./log_generator.sh &
   ```
3. Enable automated log transfer to the server:
   ```bash
   ./transfer.sh &
   ```

### Running the Server Node
1. Navigate to the server directory:
   ```bash
   cd home/server
   ```
2. Start the log monitoring service:
   ```bash
   chmod +x monitor.sh
   ./monitor.sh &
   ```
3. Inspect triggered alerts in real time:
   ```bash
   tail -f reports/alerts.log
   ```

---

## 👨‍💻 Developer Information

* **Name**: Priyanshu
* **Email**: `24f2008980@ds.study.iitm.ac.in`
