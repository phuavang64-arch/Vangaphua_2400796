# ĐỀ 1 - Thực hành Ubuntu, Shell và Python

- **Sinh viên:** vangaphua
- **MSSV:** 2400796

> Ghi chú: bài được chạy thử trên macOS (zsh) nhưng toàn bộ lệnh là lệnh chuẩn của
> Linux/Ubuntu (bash) nên chạy được nguyên vẹn trên Ubuntu.

## Cấu trúc bài làm

Đúng cây thư mục của đề (câu 1). Hai thư mục rỗng `KH1`, `KH2` có file `.gitkeep`
để GitHub hiển thị được thư mục (git không lưu thư mục rỗng).

```
.
├── khoahoc
│   ├── KH1
│   └── KH2
├── Ngonngu
│   ├── shell
│   │   ├── cau1_tao_cay.sh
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

Script: [`Ngonngu/shell/cau1_tao_cay.sh`](Ngonngu/shell/cau1_tao_cay.sh)

```bash
SV_DIR="$HOME/vangaphua_2400796"
mkdir -p "$SV_DIR"/khoahoc/{KH1,KH2}
mkdir -p "$SV_DIR"/Ngonngu/{shell,python}
```

## Câu 2 (2đ)

Tạo file `data/khoahoc.csv`:

```
Mã khóa học,Tên khóa học,Số buổi,Học phí
LT01,Lập trình C,24,1500000
LT02,Lập trình Python,30,2000000
LT03,Lập trình Java,28,1800000
LT04,Linux và Shell,16,900000
LT05,An toàn thông tin,20,1200000
```

Lấy cột Tên khóa học và Học phí, lưu vào `hocphi.csv`:

```bash
cut -d',' -f2,4 data/khoahoc.csv > data/hocphi.csv
```

Lấy 3 dòng cuối lưu vào `cuoikhoa.csv`:

```bash
tail -n 3 data/khoahoc.csv > data/cuoikhoa.csv
```

## Câu 3 (2đ) - Nối file

Tạo file `data/khoahoc1.csv`:

```
Mã khóa học,Tên khóa học,Số buổi,Học phí
LT06,Trí tuệ nhân tạo,32,2500000
LT07,Điện toán đám mây,18,1400000
```

Nối với `khoahoc.csv` thành `khoahoc2.csv`:

```bash
cat data/khoahoc.csv data/khoahoc1.csv > data/khoahoc2.csv
```

## Câu 4 (2đ) - demhocphi.sh

Script: [`Ngonngu/shell/demhocphi.sh`](Ngonngu/shell/demhocphi.sh) - đếm số khóa học có học phí > 1.000.000 VNĐ.

```bash
./Ngonngu/shell/demhocphi.sh
# Số khóa học có học phí > 1.000.000 VNĐ: 4
```

## Câu 5 (2đ) - ptbac2.py

Script: [`Ngonngu/python/ptbac2.py`](Ngonngu/python/ptbac2.py) - nhập a, b, c và giải phương trình `ax² + bx + c = 0`.

```bash
printf '1\n-3\n2\n' | python3 Ngonngu/python/ptbac2.py
# Phương trình có 2 nghiệm phân biệt:
#   x1 = 2
#   x2 = 1
```
