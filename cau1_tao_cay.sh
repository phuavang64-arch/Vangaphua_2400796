#!/bin/bash
# Câu 1 - ĐỀ 1: Tạo cây thư mục trong ~/vangaphua_2400796/
#   vangaphua_2400796
#   ├── khoahoc
#   │   ├── KH1
#   │   └── KH2
#   └── Ngonngu
#       ├── shell
#       └── python

SV_DIR="$HOME/vangaphua_2400796"

mkdir -p "$SV_DIR"/khoahoc/{KH1,KH2}
mkdir -p "$SV_DIR"/Ngonngu/{shell,python}

echo "Đã tạo cây thư mục tại: $SV_DIR"
if command -v tree >/dev/null 2>&1; then
    tree "$SV_DIR"
else
    find "$SV_DIR" | sort | sed "s|$HOME/||"
fi
