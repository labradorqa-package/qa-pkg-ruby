# qa-pkg-ruby

Bundler 잠금 파일 형식별로 분석 결과가 맞는지 확인하는 시드입니다. 일부러 취약한 버전을 넣었으니 실제 서비스에 쓰지 마세요.

폴더마다 rack 버전이 다릅니다. Gemfile 에는 범위를, Gemfile.lock 에는 낮은 버전을 적었습니다.

| 폴더 | 확인하는 것 | rack 버전 |
| --- | --- | --- |
| lock-basic | Bundler 2.5 가 만든 잠금 파일 | 2.0.1 |
| lock-bundler1 | Bundler 1.17 이 만든 잠금 파일 | 2.0.2 |
| lock-checksums | CHECKSUMS 항목이 있는 잠금 파일 | 2.0.3 |
| lock-platforms | nokogiri 1.16.0 이 플랫폼별로 여러 줄 있음 | 2.0.4 |
| lock-gemspec | 의존성이 gemspec 에 있고 잠금 파일에 PATH 항목이 있음 | 2.0.5 |
| nolock-gemfile | 잠금 파일 없이 Gemfile 만 | 2.0.6 |
| nolock-gemspec | 잠금 파일 없이 gemspec 만 | 2.0.7 |

공통으로 activesupport 5.2.0(취약)과 하위 패키지, 정상 패키지 rainbow 3.0.0, 개발용 rake 12.3.1(취약)이 나와야 합니다. nolock 폴더는 파일에 적힌 패키지만 정답입니다.

전체 정답은 `expected.json` 에 있습니다.

    python3 tools/check.py <스캔 결과 zip 또는 libraryOutput.json> [--no-dev]
