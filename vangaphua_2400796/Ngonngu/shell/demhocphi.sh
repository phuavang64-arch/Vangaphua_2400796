#!/bin/bash
# Câu 4 - ĐỀ 1: Đếm số khóa học có học phí > 1.000.000 VNĐ trong khoahoc.csv
# Cách dùng: ./demhocphi.sh [file_csv]
#            (mặc định dùng data/khoahoc.csv trong thư mục ~/vangaphua_2400796)

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SV_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
FILE="${1:-$SV_DIR/data/khoahoc.csv}"

if [ ! -f "$FILE" ]; then
    echo "Lỗi: không tìm thấy file $FILE" >&2
    exit 1
fi

count=0
while IFS=',' read -r ma ten sobuoi hocphi; do
    # Bỏ qua dòng tiêu đề và dòng trống
    [ "$ma" = "Mã khóa học" ] && continue
    [ -z "$hocphi" ] && continue
    # Bỏ các dấu chấm/phẩy phân cách hàng nghìn nếu có (vd: 1.500.000)
    hocphi_sach=$(echo "$hocphi" | tr -d '.,')
    if [ "$hocphi_sach" -gt 1000000 ]; then
        count=$((count + 1))
    fi
done < "$FILE"

echo "Số khóa học có học phí > 1.000.000 VNĐ: $count"
