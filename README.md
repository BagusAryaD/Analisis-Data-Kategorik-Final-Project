# Penerapan Regresi Logistik untuk Prediksi Penyakit Diabetes

![R](https://img.shields.io/badge/R-4.x-blue?logo=r&logoColor=white)
![License](https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey)
![DOI](https://img.shields.io/badge/DOI-10.21009%2FJSA.081XX-green)

## Tentang Project

Project ini merupakan paper akademik beserta script analisis statistik yang menerapkan **regresi logistik** untuk memprediksi kemungkinan seseorang menderita diabetes berdasarkan data kesehatan individu. Dataset yang digunakan berasal dari [Kaggle](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset) dengan total 100.000 observasi.

Project ini dikembangkan oleh Kelompok 1 Program Studi Statistika, Universitas Negeri Jakarta (UNJ).

## Tech Stack

| Kategori | Teknologi |
|----------|-----------|
| Bahasa | R |
| Data Loading | `readr` |
| Data Manipulation | `dplyr` |
| Modeling | `glm()` (Base R) |
| Model Evaluation | `caret`, `pROC`, `pscl` |
| Multicollinearity Check | `car` |
| Model Diagnostics | `performance` |

## Hasil Utama

| Metrik | Nilai |
|--------|-------|
| Accuracy | 95.96% |
| AUC | 0.959 |
| Sensitivity | 62.78% |
| Specificity | 99.04% |
| Balanced Accuracy | 80.91% |
| PPV | 85.89% |
| NPV | 96.63% |
| McFadden R² | 0.609 |

### Prediktor Terkuat (Odds Ratio)

| Variabel | Odds Ratio | Interpretasi |
|----------|------------|--------------|
| HbA1c_level | 10.47 | Setiap kenaikan 1 satuan HbA1c meningkatkan risiko diabetes 10x lipat |
| Hypertension | 2.29 | Penderita hipertensi memiliki risiko 2.29x lebih tinggi |
| Heart Disease | 2.21 | Riwayat penyakit jantung meningkatkan risiko 2.21x |
| Gender (Male) | 1.38 | Laki-laki memiliki risiko 38% lebih tinggi dari perempuan |
| Age | 1.05 | Setiap tambahan 1 tahun usia meningkatkan risiko 5% |
| BMI | 1.10 | Setiap kenaikan 1 satuan BMI meningkatkan risiko 10% |
| Blood Glucose | 1.03 | Setiap kenaikan 1 satuan glukosa meningkatkan risiko 3% |

## Cara Menjalankan

### Prerequisites

- R (versi 4.x atau lebih baru)
- RStudio (opsional, recommended)

### Install Packages

```r
install.packages(c("readr", "dplyr", "performance", "caret", "car", "pROC", "pscl"))
```

### Jalankan Script

```bash
git clone https://github.com/username/repo-name.git
cd repo-name
```

Buka `tugas akhir revisi.R` di RStudio lalu jalankan seluruh script (Ctrl+Shift+Enter).

> **Catatan:** Script akan otomatis mengunduh dataset dari GitHub mirror, jadi tidak perlu download manual.

## Struktur File

```
.
├── KELOMPOK 1_REGRESI LOGISTIK.pdf      # Paper lengkap (format jurnal)
├── tugas akhir revisi.R                 # Script analisis R
└── README.md                            # File ini
```

## Metodologi

```
Data Loading → Preprocessing → EDA → Multicollinearity Check → Modeling → Evaluasi
```

1. **Data Loading** — Import dataset 100.000 baris dari GitHub mirror
2. **Preprocessing** — Cek missing values, transformasi tipe data, feature selection (drop `smoking_history`)
3. **EDA** — Barplot untuk variabel kategorik, histogram untuk variabel numerik, deskripsi statistik
4. **Multicollinearity Check** — VIF analysis (semua variabel VIF < 1.2)
5. **Modeling** — Logistic regression dengan `glm()`, split data 70:30
6. **Evaluasi** — Confusion matrix, ROC curve, AUC, McFadden R²

## Dataset

**Sumber:** [Kaggle - Diabetes Prediction Dataset](https://www.kaggle.com/datasets/iammustafatz/diabetes-prediction-dataset)

| Properti | Nilai |
|----------|-------|
| Total Observasi | 100.000 |
| Variabel Prediktor | 7 (gender, age, hypertension, heart_disease, BMI, HbA1c_level, blood_glucose_level) |
| Variabel Target | 1 (diabetes: 0/1) |
| Missing Values | Tidak ada |

## Kontributor

- Bagus Arya Dwipangga
- Baihaqy Mahardika
- Ariya Zuhdi Ismail
- Muhammad Fahri Novarian
- Bima Aji Saputra
- Elvian Eraneo Subroto
- Rafi King Akbar
- Muhamad Alfarizi

## Referensi

1. WHO - Diabetes Fact Sheet (2024)
2. Agresti, A. - *An Introduction to Categorical Data Analysis* (2019)
3. Sanni et al. - Implementasi Data Mining C4.5 untuk Prediksi Diabetes
4. Aditya Pratama - Penerapan Logistik Regresi untuk Memprediksi Diabetes
5. Erlin et al. - Deteksi Dini Penyakit Diabetes Menggunakan Logistic Regression
