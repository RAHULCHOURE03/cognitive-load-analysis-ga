# 🧠 Cognitive Load Analysis using Genetic Algorithm (GA) on EEG Signals

## 📌 Project Overview

This project focuses on analyzing EEG signals to classify cognitive load states. The dataset consists of EEG recordings categorized into two conditions: **MA (Mental Activity)** and **Rest**.

A complete signal processing and machine learning pipeline is implemented, including preprocessing, bandpass filtering, feature extraction, Genetic Algorithm-based feature selection, and classification using Random Forest.

---

## ⚙️ Workflow Pipeline

1. **Data Organization**

   * EEG data collected subject-wise
   * Categorized into:

     * MA (Mental Activity)
     * Rest

2. **Preprocessing**

   * Separation of EEG signals by condition
   * Noise handling and structuring of signals

3. **Bandpass Filtering**

   * Frequency band extraction (EEG bands such as alpha, beta, etc.)
   * Signal decomposition for better feature representation

4. **Data Combination**

   * MA and Rest data merged for classification

5. **Feature Extraction**

   * Statistical and frequency-domain features derived from filtered signals

6. **Genetic Algorithm (GA)**

   * Applied for optimal feature selection
   * Reduces feature dimensionality
   * Improves model performance

7. **Model Training**

   * Classification using **Random Forest**
   * Comparison of performance before and after GA (if applicable)

---

## 🛠️ Tech Stack

* MATLAB (Signal Processing & Preprocessing)
* Python (Machine Learning & GA)
* NumPy, Scikit-learn
* Jupyter Notebook

---

## 📊 Data Description

* EEG data is organized subject-wise
* Two classes:

  * MA (Mental Activity)
  * Rest
* Only a **small sample dataset** is included in this repository

---

## 🔒 Note on Data & Research

This project is part of ongoing research work.
The complete raw dataset and detailed labeling pipeline are not publicly shared to maintain research integrity.

---

## 🚀 How to Run

1. Clone the repository

2. Run MATLAB scripts for preprocessing:

   * `preprocessing.m`
   * `combining_bandpass_data.m`

3. Open the notebook:

   * `cognitive_load_analysis_using_GA.ipynb`

4. Run all cells to:

   * Load preprocessed data
   * Apply Genetic Algorithm
   * Train Random Forest model

---

## 📊 Results
- Achieved **97.34% accuracy** using Random Forest  
- Improved performance using Genetic Algorithm-based feature selection  
- Reduced feature space while maintaining high classification accuracy  

👉 See `results.txt` for detailed feature selection output

## 📁 Repository Structure

```
├── cognitive_load_analysis_using_GA.ipynb
├── preprocessing.m
├── combining_bandpass_data.m
├── preprocessed_data.npy
├── raw_data_sample.mat
├── .gitignore
├── README.md
```

---

## 🔮 Future Work

* Real-time EEG-based cognitive load detection
* Testing with additional ML/DL models
* Integration with wearable EEG devices

---

## 💡 Key Contribution

* EEG-based cognitive load classification pipeline
* Genetic Algorithm for feature selection
* Hybrid MATLAB + Python implementation

---
