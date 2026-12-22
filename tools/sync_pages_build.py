"""Refresh the repository-root GitHub Pages files from a Flutter web build."""

from filecmp import cmp
from pathlib import Path
from shutil import copyfile


ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / 'build' / 'web'
WEB_FILES = (
    'flutter_bootstrap.js',
    'flutter.js',
    'main.dart.js',
    'flutter_service_worker.js',
    'deokive_service_worker.js',
    'manifest.json',
    'version.json',
    'favicon.png',
)
WEB_DIRECTORIES = ('assets', 'canvaskit', 'icons')


def main() -> None:
    index = BUILD / 'index.html'
    if not index.is_file() or not (BUILD / 'main.dart.js').is_file():
        raise SystemExit('먼저 Flutter 웹 빌드를 만들어 주세요.')
    if '<base href="/">' not in index.read_text(encoding='utf-8'):
        raise SystemExit('루트 배포용 빌드는 --base-href / 옵션으로 만들어 주세요.')

    files = [BUILD / name for name in WEB_FILES]
    for directory in WEB_DIRECTORIES:
        files.extend((BUILD / directory).rglob('*'))
    files.append(index)
    updated = 0
    for source in files:
        if not source.is_file():
            continue
        target = ROOT / source.relative_to(BUILD)
        if target.is_file() and cmp(source, target, shallow=False):
            continue
        target.parent.mkdir(parents=True, exist_ok=True)
        copyfile(source, target)
        updated += 1

    print(f'GitHub Pages 루트의 웹 파일 {updated}개를 갱신했습니다.')


if __name__ == '__main__':
    main()
