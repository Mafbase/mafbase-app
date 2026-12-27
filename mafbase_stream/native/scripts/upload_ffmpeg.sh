#!/usr/bin/env bash
#
# Пакует и заливает текущие FFmpeg-артефакты (iOS xcframeworks + Android .so)
# в Artifactory (MinIO S3). Версия одна — каждый запуск перезаписывает.
#
# Endpoint: https://artifactory.mafbase.ru, bucket: ffmpeg
#
# Креды берутся из переменных окружения MS_ARTIFACTORY_KEY и
# MS_ARTIFACTORY_SECRET. Нужен установленный MinIO Client (mc).
#
# После заливки обновите native/scripts/ffmpeg.sha256: fetch-скрипты сверяют
# архивы с суммами из git.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
IOS_FFMPEG_DIR="${ROOT_DIR}/ios/Frameworks/ffmpeg"
ANDROID_JNILIBS_DIR="${ROOT_DIR}/android/src/main/jniLibs"
ANDROID_INCLUDE_DIR="${ROOT_DIR}/android/src/main/cpp/third_party/ffmpeg/include"

ENDPOINT="https://artifactory.mafbase.ru"
BUCKET="ffmpeg"

# 1. Проверка кред и mc
if [ -z "${MS_ARTIFACTORY_KEY:-}" ] || [ -z "${MS_ARTIFACTORY_SECRET:-}" ]; then
    echo "[upload_ffmpeg] задайте переменные окружения MS_ARTIFACTORY_KEY и MS_ARTIFACTORY_SECRET" >&2
    exit 1
fi
if ! command -v mc >/dev/null; then
    echo "[upload_ffmpeg] не найден mc (MinIO Client): установите его и запустите скрипт снова" >&2
    exit 1
fi

# 2. Проверка наличия артефактов
missing=()
[ -d "${IOS_FFMPEG_DIR}" ] || missing+=("${IOS_FFMPEG_DIR}")
[ -d "${ANDROID_JNILIBS_DIR}/arm64-v8a" ] || missing+=("${ANDROID_JNILIBS_DIR}/arm64-v8a")
[ -d "${ANDROID_JNILIBS_DIR}/armeabi-v7a" ] || missing+=("${ANDROID_JNILIBS_DIR}/armeabi-v7a")
[ -d "${ANDROID_INCLUDE_DIR}" ] || missing+=("${ANDROID_INCLUDE_DIR}")
if [ ${#missing[@]} -gt 0 ]; then
    echo "[upload_ffmpeg] нет артефактов:" >&2
    for p in "${missing[@]}"; do echo "  $p" >&2; done
    echo "Соберите их локально: native/scripts/fetch_ffmpeg_ios.sh + ffmpeg-kit android.sh" >&2
    exit 1
fi

# 3. Настройка alias (имя уникальное, чтобы не конфликтовать с пользовательскими)
ALIAS="mafbase-artifactory-upload"
mc alias set "${ALIAS}" "${ENDPOINT}" "${MS_ARTIFACTORY_KEY}" "${MS_ARTIFACTORY_SECRET}" >/dev/null

WORK_DIR="$(mktemp -d "${TMPDIR:-/tmp}/ms-ffmpeg-upload.XXXXXX")"
trap 'rm -rf "${WORK_DIR}"; mc alias remove "${ALIAS}" >/dev/null 2>&1 || true' EXIT

# 4. Пакуем iOS-архив. Структура внутри: include/, lib<lib>.xcframework/...
echo "[upload_ffmpeg] пакую ffmpeg-ios.tar.gz"
tar --no-xattrs -czf "${WORK_DIR}/ffmpeg-ios.tar.gz" -C "${IOS_FFMPEG_DIR}" .

# 5. Пакуем Android-архив. Структура: jniLibs/<abi>/*.so + include/...
ANDROID_STAGE="${WORK_DIR}/android-stage"
mkdir -p "${ANDROID_STAGE}"
cp -R "${ANDROID_JNILIBS_DIR}" "${ANDROID_STAGE}/jniLibs"
cp -R "${ANDROID_INCLUDE_DIR}" "${ANDROID_STAGE}/include"
echo "[upload_ffmpeg] пакую ffmpeg-android.tar.gz"
tar --no-xattrs -czf "${WORK_DIR}/ffmpeg-android.tar.gz" -C "${ANDROID_STAGE}" .

# 6. SHA256
( cd "${WORK_DIR}" && shasum -a 256 ffmpeg-ios.tar.gz ffmpeg-android.tar.gz > SHA256SUMS )

# 7. Заливка
for f in ffmpeg-ios.tar.gz ffmpeg-android.tar.gz SHA256SUMS; do
    SIZE="$(du -h "${WORK_DIR}/${f}" | cut -f1)"
    echo "[upload_ffmpeg] → ${BUCKET}/${f} (${SIZE})"
    mc cp --quiet "${WORK_DIR}/${f}" "${ALIAS}/${BUCKET}/${f}"
done

echo "[upload_ffmpeg] Готово."
echo
echo "Скачать (публично):"
echo "  curl -O ${ENDPOINT}/${BUCKET}/ffmpeg-ios.tar.gz"
echo "  curl -O ${ENDPOINT}/${BUCKET}/ffmpeg-android.tar.gz"
echo "  curl -O ${ENDPOINT}/${BUCKET}/SHA256SUMS"
echo
echo "Обновите суммы в native/scripts/ffmpeg.sha256 и закоммитьте файл, иначе fetch-скрипты отклонят новые архивы:"
cat "${WORK_DIR}/SHA256SUMS"
