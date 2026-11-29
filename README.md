# LogSieve

LogSieve는 Apache/Nginx 액세스 로그를 분석하는 오프라인 CLI 도구입니다. Combined, Common, JSONL 형식을 자동으로 읽고 트래픽 요약, HTTP 오류, 엔드포인트별 지표와 응답 시간을 보여줍니다.

## 요구 사항

- CuffScript 컴파일러 (`cuffc.exe` on Windows, `cuffc` on macOS/Linux)
- 로그 파일: 최대 32 MiB, 200,000줄

## 실행

프로젝트 폴더에서 다음을 실행합니다.

```powershell
.\run.bat
```

macOS/Linux에서는 `cuffc`가 PATH에 등록되어 있어야 합니다:

```sh
./run.sh
```

프로그램에서 로그 파일 경로를 입력합니다. 로그 파일은 컴파일러의 파일시스템 루트에서 접근 가능해야 합니다. 분석 결과를 내보내면 CSV 및 JSON 파일이 `reports/`에 생성됩니다.

## 테스트

Windows:

```powershell
.\tests\run.ps1
```

macOS/Linux:

```sh
./tests/run.sh
```

