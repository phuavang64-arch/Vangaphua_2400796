# ĐỀ 1 - Thực hành Ubuntu, Shell và Python

- **Sinh viên:** vangaphua
- **MSSV:** 2400796

> Ghi chú: bài được chạy thử trên macOS (zsh) nhưng toàn bộ lệnh là lệnh chuẩn của
> Linux/Ubuntu (bash) nên chạy được nguyên vẹn trên Ubuntu.

## Cấu trúc bài làm

Bám đúng cây thư mục trong đề (câu 1), script để trong `Ngonngu/shell` và `Ngonngu/python`,
dữ liệu CSV để trong `data` (câu 2):

```
vangaphua_2400796
├── khoahoc
│   ├── KH1
│   └── KH2
├── Ngonngu
│   ├── shell
│   │   └── demhocphi.sh
│   └── python
│       └── ptbac2.py
└── data
    ├── khoahoc.csv
    ├── khoahoc1.csv
    ├── khoahoc2.csv
    ├── hocphi.csv
    └── cuoikhoa.csv
```

## Câu 1 (2đ) - Tạo cây thư mục

Script: [`cau1_tao_cay.sh`](cau1_tao_cay.sh)

```bash
SV_DIR="$HOME/vangaphua_2400796"
mkdir -p "$SV_DIR"/khoahoc/{KH1,KH2}
mkdir -p "$SV_DIR"/Ngonngu/{shell,python}
```

## Câu 2 (2đ) - Xử lý khoahoc.csv

Tạo `data/khoahoc.csv` với 4 trường: Mã khóa học, Tên khóa học, Số buổi, Học phí.

```bash
cd vangaphua_2400796

# Lấy cột Tên khóa học (2) và Học phí (4)
cut -d',' -f2,4 data/khoahoc.csv > data/hocphi.csv

# Lấy 3 dòng cuối (giữ lại dòng tiêu đề)
{ head -n 1 data/khoahoc.csv; tail -n 3 data/khoahoc.csv; } > data/cuoikhoa.csv
```

> Cách đơn giản đúng nguyên văn đề: `tail -n 3 data/khoahoc.csv > data/cuoikhoa.csv`

## Câu 3 (2đ) - Nối file CSV

```bash
# Cách đơn giản:
# cat data/khoahoc.csv data/khoahoc1.csv > data/khoahoc2.csv

# Cách tốt hơn: giữ 1 dòng tiêu đề duy nhất
{ head -n 1 data/khoahoc.csv; tail -n +2 data/khoahoc.csv; tail -n +2 data/khoahoc1.csv; } > data/khoahoc2.csv
```

## Câu 4 (2đ) - demhocphi.sh

Script: [`vangaphua_2400796/Ngonngu/shell/demhocphi.sh`](vangaphua_2400796/Ngonngu/shell/demhocphi.sh)
- đếm số khóa học có học phí > 1.000.000 VNĐ.

```bash
./vangaphua_2400796/Ngonngu/shell/demhocphi.sh
# Số khóa học có học phí > 1.000.000 VNĐ: 4
```

## Câu 5 (2đ) - ptbac2.py

Script: [`vangaphua_2400796/Ngonngu/python/ptbac2.py`](vangaphua_2400796/Ngonngu/python/ptbac2.py)
- nhập a, b, c và giải `ax² + bx + c = 0`.

```bash
printf '1\n-3\n2\n' | python3 vangaphua_2400796/Ngonngu/python/ptbac2.py
# x1 = 2, x2 = 1
```
