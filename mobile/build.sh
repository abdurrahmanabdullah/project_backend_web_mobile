#!/bin/bash

# Configuration: Exit on error
set -e

# Function to extract version from pubspec.yaml
get_version() {
    grep '^version:' pubspec.yaml | cut -d ' ' -f 2
}

VERSION=$(get_version)
APK_OUTPUT_DIR="build/outputs/final_apks"
AAB_OUTPUT_DIR="build/outputs/final_aabs"
IPA_OUTPUT_DIR="build/outputs/final_ipas"

# Map for flavor details
# [internal_flavor_name]:[target_entry_point]:[display_name_for_filename]
DEV_FLAVOR="dev:lib/flavor/main_dev.dart:DEV"
STAGE_FLAVOR="stage:lib/flavor/main_stage.dart:STAGE"
PROD_FLAVOR="prod:lib/flavor/main_prod.dart:PROD"

echo "=================================================="
echo "    WalPack New Build Automation                  "
echo "=================================================="
echo "App Version: $VERSION"
echo "=================================================="

# ── Build Mode ───────────────────────────────────────
BUILD_APK=false; BUILD_AAB=false; BUILD_IPA=false
CUSTOM_MODE=false
SPLIT_PER_ABI=true

echo "Build Mode:"
echo "1) Standard  (select platform, then flavor)"
echo "2) Custom    (pick individual builds)"
echo "3) Exit"
printf "Enter choice (1-3): "
read build_mode_choice
echo ""

case $build_mode_choice in
    1)
        # ── Platform Selection ──────────────────────────
        echo "Select Platform:"
        echo "1) Android APK"
        echo "2) Android AAB"
        echo "3) Android APK + AAB"
        echo "4) iOS IPA"
        echo "5) All  (APK + AAB + IPA)"
        echo "6) Exit"
        printf "Enter choice (1-6): "
        read platform_choice

        case $platform_choice in
            1) BUILD_APK=true;  BUILD_AAB=false; BUILD_IPA=false ;;
            2) BUILD_APK=false; BUILD_AAB=true;  BUILD_IPA=false ;;
            3) BUILD_APK=true;  BUILD_AAB=true;  BUILD_IPA=false ;;
            4) BUILD_APK=false; BUILD_AAB=false; BUILD_IPA=true  ;;
            5) BUILD_APK=true;  BUILD_AAB=true;  BUILD_IPA=true  ;;
            6) exit 0 ;;
            *) echo "Invalid choice! Exiting..."; exit 1 ;;
        esac

        # ── Flavor Selection ────────────────────────────
        echo ""
        echo "Select Build Target:"
        echo "1) Build ALL (3 flavors)"
        echo "2) Build DEV"
        echo "3) Build STAGE"
        echo "4) Build PROD"
        echo "5) Exit"
        printf "Enter choice (1-5): "
        read flavor_choice

        case $flavor_choice in
            1) TARGET_FLAVORS=("$DEV_FLAVOR" "$STAGE_FLAVOR" "$PROD_FLAVOR") ;;
            2) TARGET_FLAVORS=("$DEV_FLAVOR") ;;
            3) TARGET_FLAVORS=("$STAGE_FLAVOR") ;;
            4) TARGET_FLAVORS=("$PROD_FLAVOR") ;;
            5) exit 0 ;;
            *) echo "Invalid choice! Exiting..."; exit 1 ;;
        esac
        ;;

    2)
        CUSTOM_MODE=true
        echo "Select builds (space-separated numbers, e.g: 1 5 9):"
        echo ""
        echo "  APK:   1) DEV    2) STAGE    3) PROD"
        echo "  AAB:   4) DEV    5) STAGE    6) PROD"
        echo "  IPA:   7) DEV    8) STAGE    9) PROD"
        echo ""
        printf "Your selection: "
        read -ra raw_selections

        CUSTOM_BUILDS=()
        for sel in "${raw_selections[@]}"; do
            case $sel in
                1)  CUSTOM_BUILDS+=("apk:$DEV_FLAVOR");   BUILD_APK=true ;;
                2)  CUSTOM_BUILDS+=("apk:$STAGE_FLAVOR"); BUILD_APK=true ;;
                3)  CUSTOM_BUILDS+=("apk:$PROD_FLAVOR");  BUILD_APK=true ;;
                4)  CUSTOM_BUILDS+=("aab:$DEV_FLAVOR");   BUILD_AAB=true ;;
                5)  CUSTOM_BUILDS+=("aab:$STAGE_FLAVOR"); BUILD_AAB=true ;;
                6)  CUSTOM_BUILDS+=("aab:$PROD_FLAVOR");  BUILD_AAB=true ;;
                7)  CUSTOM_BUILDS+=("ipa:$DEV_FLAVOR");   BUILD_IPA=true ;;
                8)  CUSTOM_BUILDS+=("ipa:$STAGE_FLAVOR"); BUILD_IPA=true ;;
                9)  CUSTOM_BUILDS+=("ipa:$PROD_FLAVOR");  BUILD_IPA=true ;;
                *)  echo "  ⚠  Ignoring unknown selection: $sel" ;;
            esac
        done

        if [ ${#CUSTOM_BUILDS[@]} -eq 0 ]; then
            echo "No valid builds selected. Exiting..."
            exit 1
        fi
        ;;

    3) exit 0 ;;
    *) echo "Invalid choice! Exiting..."; exit 1 ;;
esac

# ── APK Split Option ─────────────────────────────────
# Only relevant when an APK is being built (AAB/IPA ignore this).
if [ "$BUILD_APK" = true ]; then
    echo ""
    echo "APK Split:"
    echo "1) Split per ABI  (one APK per CPU arch — ~1/3 the size each)"
    echo "2) Universal      (single fat APK with all ABIs)"
    printf "Enter choice (1-2): "
    read split_choice
    case $split_choice in
        1) SPLIT_PER_ABI=true ;;
        2) SPLIT_PER_ABI=false ;;
        *) echo "Invalid choice! Exiting..."; exit 1 ;;
    esac
fi

echo "=================================================="

# ── Prepare ─────────────────────────────────────────
echo "[1/3] Cleaning project..."
flutter clean

mkdir -p "$APK_OUTPUT_DIR"
mkdir -p "$AAB_OUTPUT_DIR"
mkdir -p "$IPA_OUTPUT_DIR"

echo "[2/3] Getting dependencies..."
flutter pub get

# Flutter SPM package hardcodes iOS 13.0; Firebase requires 15.0
#PACKAGE_SWIFT="ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift"
#if [ -f "$PACKAGE_SWIFT" ]; then
#    sed -i '' 's/.iOS("13.0")/.iOS("15.0")/g' "$PACKAGE_SWIFT"
#    echo "   Patched SPM deployment target: 13.0 → 15.0"
#fi
# Flutter SPM package hardcodes iOS 13.0; Firebase requires 15.0
# Only run this patch on macOS (Darwin) to prevent Git Bash/Windows from crashing
if [[ "$OSTYPE" == "darwin"* ]]; then
    PACKAGE_SWIFT="ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift"
    if [ -f "$PACKAGE_SWIFT" ]; then
        sed -i '' 's/.iOS("13.0")/.iOS("15.0")/g' "$PACKAGE_SWIFT"
        echo "   Patched SPM deployment target: 13.0 → 15.0"
    fi
fi
echo "[3/3] Running build_runner..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "=================================================="
echo "               Starting Builds...                 "
echo "=================================================="

# ── Build functions ──────────────────────────────────
build_apk() {
    local f_internal=$1 f_target=$2 f_display=$3 build_num=$4 total=$5

    echo "[$build_num/$total] Building APK [$f_display]..."

    if [ "$SPLIT_PER_ABI" = true ]; then
        # Production size optimization:
        #   --split-per-abi   : one APK per CPU arch instead of a fat universal APK (~1/3 the size)
        #   --target-platform : drop x86_64 (emulator-only; ~32MB saved on real-device APKs)
        #   --obfuscate + --split-debug-info : strip Dart symbols (smaller; symbols kept for Crashlytics)
        #   tree-shake icons (default ON): drop unused icon-font glyphs (~0.5-2MB)
        flutter build apk --flavor "$f_internal" -t "$f_target" --release \
            --split-per-abi \
            --target-platform android-arm,android-arm64 \
            --obfuscate --split-debug-info="build/debug-info/$f_internal"

        # split-per-abi emits one APK per ABI (e.g. app-arm64-v8a-<flavor>-release.apk).
        # Rename each with its ABI suffix so both are kept side by side.
        shopt -s nullglob
        local moved=0 SRC base abi DEST
        for SRC in build/app/outputs/flutter-apk/app-*-release.apk; do
            base=$(basename "$SRC")
            case "$base" in
                *arm64-v8a*)   abi="arm64-v8a" ;;
                *armeabi-v7a*) abi="armeabi-v7a" ;;
                *x86_64*)      abi="x86_64" ;;
                *)             abi="universal" ;;
            esac
            DEST="$APK_OUTPUT_DIR/[$f_display]-WalPack-New-v$VERSION-$abi.apk"
            mv "$SRC" "$DEST"
            echo "   ✅ APK saved: $(basename "$DEST")"
            moved=1
        done
        shopt -u nullglob

        if [ "$moved" -ne 1 ]; then
            echo "   ❌ Error: Could not find built split APKs in build/app/outputs/flutter-apk/"
            exit 1
        fi
    else
        # Universal APK — single file carrying arm + arm64 (covers all real phones).
        #   --target-platform : drop x86_64 (emulator/ChromeOS only; ~20MB off the universal APK)
        #   --obfuscate + --split-debug-info : strip Dart symbols (smaller; symbols kept for Crashlytics)
        #   tree-shake icons (default ON): drop unused icon-font glyphs (~0.5-2MB)
        flutter build apk --flavor "$f_internal" -t "$f_target" --release \
            --target-platform android-arm,android-arm64 \
            --obfuscate --split-debug-info="build/debug-info/$f_internal"

        local f_internal_lower
        f_internal_lower=$(echo "$f_internal" | tr '[:upper:]' '[:lower:]')
        local SRC="build/app/outputs/flutter-apk/app-$f_internal_lower-release.apk"
        local DEST="$APK_OUTPUT_DIR/[$f_display]-WalPack-New-v$VERSION.apk"

        if [ -f "$SRC" ]; then
            mv "$SRC" "$DEST"
            echo "   ✅ APK saved: $(basename "$DEST")"
        else
            echo "   ❌ Error: Could not find built APK at $SRC"
            exit 1
        fi
    fi
}

build_aab() {
    local f_internal=$1 f_target=$2 f_display=$3 build_num=$4 total=$5

    echo "[$build_num/$total] Building AAB [$f_display]..."
    # AAB keeps all ABIs — Google Play splits per-device at install (user downloads ~40MB).
    # --obfuscate + --split-debug-info strips Dart symbols (smaller; symbols kept for Crashlytics).
    # tree-shake icons (default ON): drop unused icon-font glyphs (~0.5-2MB).
    flutter build appbundle --flavor "$f_internal" -t "$f_target" --release \
        --obfuscate --split-debug-info="build/debug-info/$f_internal"

    local SRC="build/app/outputs/bundle/${f_internal}Release/app-${f_internal}-release.aab"
    local DEST="$AAB_OUTPUT_DIR/[$f_display]-WalPack-New-v$VERSION.aab"

    if [ -f "$SRC" ]; then
        mv "$SRC" "$DEST"
        echo "   ✅ AAB saved: $(basename "$DEST")"
    else
        echo "   ❌ Error: Could not find built AAB at $SRC"
        exit 1
    fi
}

build_ipa() {
    local f_internal=$1 f_target=$2 f_display=$3 build_num=$4 total=$5

    echo "[$build_num/$total] Building IPA [$f_display]..."

    # Clear previous IPA output so find picks up only the fresh build
    rm -rf build/ios/ipa

    # Strip content that App Store Connect rejects from embedded frameworks.
    # Nested Frameworks/ dirs inside .framework bundles are not permitted.
    find ios -path "*\.framework/Frameworks" -type d -exec rm -rf {} + 2>/dev/null || true
    # .tbd files are link-time stubs only; rejected by App Store Connect.
    find ios -name "*.tbd" -delete 2>/dev/null || true

    # --obfuscate + --split-debug-info strips Dart symbols (smaller; symbols kept for Crashlytics).
    # tree-shake icons (default ON): drop unused icon-font glyphs (~0.5-2MB).
    flutter build ipa --flavor "$f_internal" -t "$f_target" --release \
        --obfuscate --split-debug-info="build/debug-info/$f_internal"

    local SRC
    SRC=$(find build/ios/ipa -name "*.ipa" 2>/dev/null | head -1)
    local DEST="$IPA_OUTPUT_DIR/[$f_display]-WalPack-New-v$VERSION.ipa"

    if [ -n "$SRC" ] && [ -f "$SRC" ]; then
        mv "$SRC" "$DEST"
        echo "   ✅ IPA saved: $(basename "$DEST")"
    else
        echo "   ❌ Error: Could not find built IPA in build/ios/ipa"
        exit 1
    fi
}

# ── Main build loop ──────────────────────────────────
if [ "$CUSTOM_MODE" = true ]; then
    TOTAL_BUILDS=${#CUSTOM_BUILDS[@]}
    CURRENT_BUILD=0

    for build_entry in "${CUSTOM_BUILDS[@]}"; do
        CURRENT_BUILD=$((CURRENT_BUILD + 1))
        build_type="${build_entry%%:*}"
        flavor_data="${build_entry#*:}"
        IFS=':' read -r f_internal f_target f_display <<< "$flavor_data"

        case $build_type in
            apk) build_apk "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS" ;;
            aab) build_aab "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS" ;;
            ipa) build_ipa "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS" ;;
        esac
    done
else
    TOTAL_BUILDS=${#TARGET_FLAVORS[@]}
    CURRENT_BUILD=0

    for flavor_data in "${TARGET_FLAVORS[@]}"; do
        IFS=':' read -r f_internal f_target f_display <<< "$flavor_data"
        CURRENT_BUILD=$((CURRENT_BUILD + 1))

        if [ "$BUILD_APK" = true ]; then
            build_apk "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS"
        fi

        if [ "$BUILD_AAB" = true ]; then
            build_aab "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS"
        fi

        if [ "$BUILD_IPA" = true ]; then
            build_ipa "$f_internal" "$f_target" "$f_display" "$CURRENT_BUILD" "$TOTAL_BUILDS"
        fi
    done
fi

# ── Summary ──────────────────────────────────────────
echo "=================================================="
echo "Build Process Completed Successfully!"

if [ "$BUILD_APK" = true ]; then
    echo ""
    echo "APKs → $APK_OUTPUT_DIR"
    ls -1 "$APK_OUTPUT_DIR" 2>/dev/null || echo "  (empty)"
fi

if [ "$BUILD_AAB" = true ]; then
    echo ""
    echo "AABs → $AAB_OUTPUT_DIR"
    ls -1 "$AAB_OUTPUT_DIR" 2>/dev/null || echo "  (empty)"
fi

if [ "$BUILD_IPA" = true ]; then
    echo ""
    echo "IPAs → $IPA_OUTPUT_DIR"
    ls -1 "$IPA_OUTPUT_DIR" 2>/dev/null || echo "  (empty)"
fi

echo "=================================================="
