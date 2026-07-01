# Log Analyzer

A Bash scripting project that analyzes Linux application log files and generates a structured report. The script summarizes INFO, WARNING, and ERROR log entries, identifies the most frequently occurring errors, validates user input, and saves the analysis to a timestamped log file.

---

## Features

- Analyze Linux application log files.
- Count INFO, WARNING, and ERROR log entries.
- Display a summary report.
- Identify the most frequently occurring error messages.
- Accept the log file as a command-line argument.
- Validate user input and file existence.
- Generate timestamped log files.
- Color-coded terminal output for improved readability.
- Modular Bash scripting using reusable functions.

---

## Technologies Used

- Bash Shell Scripting
- Linux Commands
  - grep
  - cut
  - sort
  - uniq
  - tee
- Ubuntu (WSL)
- Git
- GitHub

---

## Project Structure

```text
Log-Analyzer/
│
├── log_analyzer.sh
├── application.log
├── README.md
├── LICENSE
├── .gitignore
│
├── logs/
│   └── .gitkeep
│
└── screenshots/
    ├── log_analyzer_output.png
    └── project_structure.png
```

---

## How to Run

Make the script executable:

```bash
chmod +x log_analyzer.sh
```

Run the script:

```bash
./log_analyzer.sh application.log
```

If no log file is provided:

```bash
./log_analyzer.sh
```

Output:

```text
Usage: ./log_analyzer.sh <log_file>
```

If the specified file does not exist:

```bash
./log_analyzer.sh server.log
```

Output:

```text
Error: File 'server.log' does not exist.
```

---

## Sample Output

```text
========================================
Log Analyzer Report
========================================

Log File : application.log
Date     : Wed Jul 1 15:57:58 UTC 2026

----------------------------------------
Summary
----------------------------------------

INFO Entries    : 5
WARNING Entries : 2
ERROR Entries   : 3

----------------------------------------
Top Errors
----------------------------------------

2 Database Connection Failed
1 Timeout While Connecting

----------------------------------------
Analysis Completed Successfully.
----------------------------------------
```

---

## Screenshots

### Log Analyzer Output

![Log Analyzer Output](screenshots/log_analyzer_output.png)

### Project Structure

![Project Structure](screenshots/project_structure.png)

---

## Learning Outcomes

Through this project, I practiced:

- Writing modular Bash scripts using functions.
- Processing command-line arguments using `$1`.
- Validating user input and file existence.
- Parsing log files using Linux commands.
- Building Linux command pipelines.
- Using `grep`, `cut`, `sort`, `uniq`, and `tee`.
- Creating timestamped log files.
- Implementing color-coded terminal output.
- Managing source code using Git and GitHub.

---

## Future Enhancements

- Support analysis of multiple log files.
- Export reports in CSV format.
- Generate HTML reports.
- Add date-based log filtering.
- Display top N error messages.
- Include execution statistics.

---

## Author

**Lakshmana Gowda**

GitHub: https://github.com/LakshmanaGowda
