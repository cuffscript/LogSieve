# LogSieve

LogSieve is an offline command-line tool for analyzing Apache and Nginx access logs. It automatically detects Combined, Common, and JSONL formats and reports traffic summaries, HTTP errors, endpoint metrics, and response times.

## Requirements

- The CuffScript compiler (`cuffc.exe` on Windows, `cuffc` on macOS/Linux)
- Input files up to 32 MiB and 200,000 lines

## Run

From the project directory on Windows:

```powershell
.\run.bat
```

On macOS/Linux, ensure `cuffc` is available on your `PATH`, then run:

```sh
./run.sh
```

Enter the log file path when prompted. The compiler must be able to access the file through its configured filesystem root. Exported CSV and JSON reports are written to `reports/`.

## Tests

Windows:

```powershell
.\tests\run.ps1
```

macOS/Linux:

```sh
./tests/run.sh
```
