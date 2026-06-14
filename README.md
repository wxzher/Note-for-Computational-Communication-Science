# Computational Communication Science — Course Notes

Personal study notes from a **Computational Communication Science (计算传播学方法)** course.  
The course covers data-driven approaches to analyzing communication phenomena, progressing from basic R programming and descriptive statistics through machine learning to deep learning (neural networks, RNNs, CNNs).

**Author**: Xiaozhen Wu

---

## Repository Structure

```
.
├── README.md
├── computationalcommunication.Rproj   # R project file
│
├── lecture01-intro-to-computational-communication.Rmd / .pdf / .log
├── lecture02-data-cleaning-and-basic-analysis.R
├── lecture03-basic-metrics-and-descriptive-statistics.Rmd / .pdf / .log
├── lecture04-intro-to-machine-learning.Rmd / .pdf / .log
├── lecture05-machine-learning-prediction.Rmd / .pdf / .log
├── lecture06-neural-networks-and-deep-learning.Rmd
├── lecture07-sequence-data-and-rnns.Rmd
├── lecture08-deep-learning-for-images-cnn.Rmd
│
├── data/                             # Datasets
│   ├── social_media_data.csv         # Social media data (L01–L03)
│   ├── media.csv                     # Media data
│   ├── comm_data_na.csv              # Communication data (long format)
│   ├── comm_data_wide.csv            # Communication data (wide format)
│   ├── dogs-vs-cats/                 # Full Dogs vs. Cats image dataset
│   └── dogs-vs-cats-small/           # Small subset for training
│       ├── train/
│       ├── test/
│       └── validation/
│
└── img/                              # Figures
    ├── MP_model.png                  # McCulloch-Pitts neuron model
    └── svm.png                       # Support Vector Machine illustration
```

## Lecture Overview

| Lecture | Topic | Key Content |
|:-------:|-------|-------------|
| **01** | Introduction to Computational Communication | 5W model (Who, What, Whom, Channel, Effect), R & RStudio basics, data types, vectors, functions |
| **02** | Data Cleaning & Basic Analysis | `tidyverse` workflow, missing value handling, data inspection (`glimpse`, `head`) |
| **03** | Basic Metrics & Descriptive Statistics | Mean, SD, distributions, reading & summarizing data |
| **04** | Introduction to Machine Learning | Data analysis goals (description, prediction, causal inference), ML types (supervised / unsupervised), train-test split, cross-validation, model performance |
| **05** | Machine Learning Prediction | Logistic regression, `tidymodels` framework, model training & evaluation |
| **06** | Neural Networks & Deep Learning | MP neuron model, activation functions, perceptron, multi-layer networks, backpropagation, Keras basics, MNIST |
| **07** | Sequence Data & RNNs | Slot filling, sequential data, RNN/LSTM concepts |
| **08** | Deep Learning for Images (CNN) | Image preprocessing, 4D tensors, CNN architecture, Dogs vs. Cats classification, fully-connected networks |

## Key Topics

### Part 1: Foundations (Lectures 01–03)
- Laswell's 5W model of communication
- R programming: objects, vectors, functions, packages
- Data wrangling with `tidyverse`
- Descriptive statistics and data visualization

### Part 2: Machine Learning (Lectures 04–05)
- Supervised vs. unsupervised learning
- Data splitting strategies (hold-out, cross-validation)
- Model evaluation metrics
- Logistic regression with `tidymodels`
- ML workflow: preprocess → train → evaluate → predict

### Part 3: Deep Learning (Lectures 06–08)
- Artificial neuron models (McCulloch-Pitts)
- Activation functions (sigmoid, ReLU, tanh)
- Multi-layer perceptrons and backpropagation
- Sequence modeling with RNNs
- Image classification with CNNs (Keras)
- Dogs vs. Cats practical example

## Datasets

| Dataset | Description | Used In |
|---------|-------------|:-------:|
| `social_media_data.csv` | Social media behavioral data | L01–L03 |
| `media.csv` | Media content data | L04 |
| `comm_data_na.csv` / `comm_data_wide.csv` | Communication survey data (long & wide formats) | L04 |
| `dogs-vs-cats/` | Full Kaggle Dogs vs. Cats dataset (25,000 images) | L08 |
| `dogs-vs-cats-small/` | Subset: 1,000 train / 500 val / 500 test per class | L08 |

## How to Use

1. Open `computationalcommunication.Rproj` in **RStudio**
2. Open any `lecture*.Rmd` file and click **Knit** to render to PDF
3. For the R script, run interactively or `source("lecture02-data-cleaning-and-basic-analysis.R")` in R
4. Required R packages: `tidyverse`, `tidymodels`, `keras3`, `rsample`, `here`, `rticles`

### Environment

A conda environment `writing-tools` with R 4.6.0 is available for rendering:
```bash
conda activate writing-tools
Rscript -e "rmarkdown::render('lecture01-intro-to-computational-communication.Rmd')"
```

## References

- Laswell, H. D. (1948). The structure and function of communication in society.
- Wickham, H., & Grolemund, G. (2017). *R for Data Science*. O'Reilly.
- Kuhn, M., & Silge, J. (2022). *Tidy Modeling with R*. O'Reilly.
- Chollet, F. (2021). *Deep Learning with R* (2nd ed.). Manning.
