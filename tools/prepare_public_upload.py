"""Prepare a GitHub Desktop upload archive without local settings or Git history."""

from __future__ import annotations

import base64
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


ROOT = Path(__file__).resolve().parents[1]
PUBLIC_DIRECTORIES = {
    ".github", ".vscode", "assets", "canvaskit", "data", "Deokive", "docs",
    "icons", "lib", "supabase", "test", "tools", "web",
}
PUBLIC_ROOT_FILES = {
    ".gitignore", ".nojekyll", "404.html", "analysis_options.yaml", "catalog.html",
    "CNAME", "config.example.json", "deokive_service_worker.js", "favicon.png",
    "flutter.js", "flutter_bootstrap.js", "flutter_service_worker.js", "index.html",
    "l10n.yaml", "main.dart.js", "manifest.json", "pubspec.lock", "pubspec.yaml",
    "README.md", "version.json",
}
TEXT_SUFFIXES = {
    ".dart", ".py", ".json", ".yaml", ".yml", ".md", ".js", ".html", ".sql",
    ".txt", ".xml", ".plist", ".kts", ".properties", ".toml", ".ini", ".cfg",
    ".csv", ".sh", ".bat", ".ps1", ".ipynb", ".env", ".lock",
}
SECRET_PATTERNS = {
    "Supabase 비밀 키": rb"sb_secret_[A-Za-z0-9_-]{20,}",
    "OpenAI 비밀 키": rb"\bsk-(?:proj-|svcacct-)?[A-Za-z0-9_-]{30,}",
    "GitHub 토큰": rb"\b(?:gh[pousr]_[A-Za-z0-9]{25,}|github_pat_[A-Za-z0-9_]{30,})",
    "AWS 액세스 키": rb"\b(?:AKIA|ASIA)[A-Z0-9]{16}\b",
    "개인 인증 키": rb"-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----",
    "DB 연결 인증정보": rb"(?i)\b(?:postgres(?:ql)?|mysql|mongodb(?:\+srv)?|redis)://[^\s:/@]+:[^\s/@]+@[^\s/]+",
    "Slack 토큰": rb"\bxox[baprs]-[A-Za-z0-9-]{16,}",
}
JWT = re.compile(rb"eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}")


def git_paths(*args: str) -> set[str]:
    command = ["git", "-c", f"safe.directory={ROOT.as_posix()}", *args, "-z"]
    result = subprocess.check_output(command, cwd=ROOT)
    return {value.decode("utf-8") for value in result.split(b"\0") if value}


def public_files() -> list[Path]:
    tracked = git_paths("ls-files", "--cached")
    untracked = git_paths("ls-files", "--others", "--exclude-standard")
    ignored_tracked = git_paths("ls-files", "--cached", "--ignored", "--exclude-standard")
    paths = []
    for name in sorted((tracked | untracked) - ignored_tracked):
        relative = Path(name)
        path = ROOT / relative
        if not path.is_file():
            continue  # This snapshot contains the current files, not old tracked deletions.
        if path.is_symlink() or not path.resolve().is_relative_to(ROOT):
            raise SystemExit(f"공개 범위 밖의 링크를 검토하세요: {relative}")
        if relative.parts[0] not in PUBLIC_DIRECTORIES and name not in PUBLIC_ROOT_FILES:
            raise SystemExit(f"공개 여부가 정해지지 않은 경로입니다: {relative}")
        paths.append(relative)
    return paths


def verify_no_secrets(paths: list[Path]) -> None:
    for relative in paths:
        path = ROOT / relative
        if path.suffix.lower() not in TEXT_SUFFIXES and path.name != ".gitignore":
            continue
        content = path.read_bytes()
        for kind, pattern in SECRET_PATTERNS.items():
            match = re.search(pattern, content)
            if match:
                line = content.count(b"\n", 0, match.start()) + 1
                raise SystemExit(f"{relative}:{line} — {kind} 발견. 값을 제거한 뒤 다시 실행하세요.")
        for match in JWT.finditer(content):
            payload = match.group().split(b".")[1]
            try:
                claims = json.loads(base64.urlsafe_b64decode(payload + b"=" * (-len(payload) % 4)))
            except (ValueError, UnicodeDecodeError):
                continue
            if isinstance(claims, dict) and claims.get("role") == "service_role":
                raise SystemExit(f"{relative} — Supabase service_role 인증정보 발견.")
        if path.stat().st_size > 100 * 1024 * 1024:
            raise SystemExit(f"GitHub 파일 크기 제한을 확인하세요: {relative}")


def main() -> None:
    paths = public_files()
    verify_no_secrets(paths)
    timestamp = datetime.now().strftime("%Y%m%d-%H%M%S")
    destination = ROOT / "_local" / f"public-upload-{timestamp}.zip"
    destination.parent.mkdir(parents=True, exist_ok=True)
    total_bytes = 0
    with ZipFile(destination, mode="x", compression=ZIP_DEFLATED, compresslevel=1) as archive:
        for relative in paths:
            source = ROOT / relative
            size = source.stat().st_size
            if size > 100 * 1024 * 1024:
                raise SystemExit(f"GitHub 파일 크기 제한을 확인하세요: {relative}")
            archive.write(source, relative.as_posix())
            total_bytes += size

    with ZipFile(destination) as archive:
        expected = [path.as_posix() for path in paths]
        if archive.namelist() != expected or archive.testzip() is not None:
            raise SystemExit("공개 ZIP 검증에 실패했습니다. 이 파일을 업로드에 사용하지 마세요.")

    manifest = destination.with_suffix(".txt")
    manifest.write_text("\n".join(path.as_posix() for path in paths) + "\n", encoding="utf-8")
    print(f"{len(paths):,}개 공개 파일 ({total_bytes / 1024 / 1024:,.1f} MiB) 준비 완료")
    print(f"업로드용 ZIP: {destination}")
    print(f"파일 목록: {manifest}")


if __name__ == "__main__":
    main()
