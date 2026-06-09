# 🧠 FPGA-Based Embedded CNN Accelerator for Real-Time Cancer Detection

![FPGA](https://img.shields.io/badge/FPGA-Verilog-blue)
![MATLAB](https://img.shields.io/badge/MATLAB-CNN-orange)
![Embedded](https://img.shields.io/badge/Embedded-ARM-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

---

# 🚀 FPGA-Based Embedded CNN Accelerator for Real-Time Cancer Detection

**SystemVerilog | Verilog RTL | FPGA | MATLAB | Embedded Systems | Medical Image Processing**

---

# 📑 Table of Contents

* Introduction
* Features
* Technologies Used
* System Architecture
* CNN Pipeline
* MATLAB Training Flow
* RTL Hardware Accelerator
* Embedded System Integration
* FPGA Implementation Flow
* Simulation Results
* Timing Analysis
* Resource Utilization
* Project Structure
* Results
* Future Improvements
* Conclusion

---

# 📖 Introduction

This project presents a complete FPGA-based CNN accelerator for real-time cancer detection using MATLAB, Verilog RTL, and Embedded System integration.

The system combines machine learning and hardware acceleration to achieve efficient medical image classification on FPGA platforms.

The project demonstrates a complete VLSI design flow:

✅ CNN Model Training

✅ MATLAB Verification

✅ RTL Design

✅ Functional Simulation

✅ FPGA Synthesis

✅ Static Timing Analysis

✅ Embedded Integration

✅ Hardware Acceleration

---

# ✨ Features

## 🧠 CNN Features

* Medical Image Classification
* Cancer Detection
* Feature Extraction
* Convolution Processing
* Max Pooling
* Fully Connected Layer
* Softmax Classification

## ⚡ FPGA Features

* RTL CNN Accelerator
* Parallel MAC Architecture
* Pipelined Convolution Engine
* FPGA Resource Optimization
* Real-Time Processing

## 🔬 Medical Features

* Tumor Classification
* Cancer Image Detection
* Medical Dataset Support
* Accuracy Evaluation

## 🖥️ Embedded Features

* UART Communication
* ARM-FPGA Interface
* Real-Time Monitoring
* Hardware Software Co-Design

---

# 🛠️ Technologies Used

| Technology       | Purpose                 |
| ---------------- | ----------------------- |
| MATLAB           | CNN Training            |
| Verilog HDL      | RTL Design              |
| SystemVerilog    | Verification            |
| ModelSim         | Simulation              |
| Vivado / Quartus | FPGA Synthesis          |
| FPGA Board       | Hardware Implementation |
| Embedded C       | ARM Integration         |
| GitHub           | Version Control         |

---

# 🧠 System Architecture

```
┌─────────────────────────────────────────────┐
│          MEDICAL IMAGE DATASET              │
│ (Breast Cancer / Histopathology Images)     │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│           MATLAB PREPROCESSING              │
│                                             │
│ • Image Resizing                            │
│ • Normalization                             │
│ • Noise Removal                             │
│ • Data Augmentation                         │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│            CNN TRAINING (MATLAB)            │
│                                             │
│ • Convolution Layers                        │
│ • Pooling Layers                            │
│ • Fully Connected Layer                     │
│ • Softmax Classification                    │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│          WEIGHT EXTRACTION MODULE           │
│                                             │
│ Export Trained Weights & Biases             │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

════════════════ FPGA HARDWARE ════════════════

┌─────────────────────────────────────────────┐
│          INPUT IMAGE BUFFER                 │
│          (BRAM / Memory)                    │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│         CONVOLUTION ENGINE                  │
│                                             │
│ • Sliding Window                            │
│ • Parallel MAC Units                        │
│ • Feature Extraction                        │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│           RELU ACTIVATION                   │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│            MAX POOLING UNIT                 │
│                                             │
│ • Feature Map Reduction                     │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│         FULLY CONNECTED LAYER               │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│         SOFTMAX CLASSIFIER                  │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

════════════ EMBEDDED INTERFACE ══════════════

┌─────────────────────────────────────────────┐
│           UART / AXI INTERFACE              │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│          ARM PROCESSOR / MCU                │
│                                             │
│ • Control CNN Accelerator                   │
│ • Data Transfer                             │
│ • Result Monitoring                         │
└─────────────────┬───────────────────────────┘
                  │
                  ▼

┌─────────────────────────────────────────────┐
│          CANCER DETECTION RESULT            │
│                                             │
│  Benign / Malignant Classification          │
│  Accuracy Display                           │
└─────────────────────────────────────────────┘
```

---

# 🧠 CNN Processing Pipeline

## Stage 1: Image Input

Medical image dataset is loaded into MATLAB.

## Stage 2: Preprocessing

* Resize Image
* Normalize Pixels
* Noise Reduction

## Stage 3: Convolution Layer

Feature extraction using CNN kernels.

## Stage 4: Pooling Layer

Dimensionality reduction.

## Stage 5: Fully Connected Layer

Classification feature generation.

## Stage 6: Softmax Layer

Cancer / Non-Cancer prediction.

---

# 🔬 MATLAB Training Flow

Dataset
↓

Image Preprocessing
↓

CNN Training
↓

Validation
↓

Accuracy Calculation
↓

Weight Extraction
↓

RTL Hardware Mapping

---

# ⚡ RTL CNN Accelerator

Hardware Modules:

### Convolution Engine

* Parallel MAC Units
* Sliding Window Architecture
* Pipelined Computation

### Pooling Engine

* Max Pooling
* Resource Optimization

### Controller FSM

* Layer Scheduling
* Data Movement

### Classification Unit

* Final Prediction Generation

---

# 🖥️ Embedded Integration

The embedded processor performs:

* Dataset Transfer
* UART Communication
* CNN Configuration
* Result Monitoring

Communication Flow:

ARM Processor
↓

UART Interface
↓

CNN Accelerator
↓

Classification Result

---

# ⚙️ FPGA Implementation Flow

## 1. RTL Design

Verilog CNN modules implementation.

## 2. Functional Simulation

ModelSim waveform verification.

## 3. MATLAB Verification

Reference output generation.

## 4. FPGA Synthesis

Resource mapping.

## 5. Place and Route

Physical implementation.

## 6. Timing Analysis

Setup and hold verification.

## 7. Bitstream Generation

FPGA programming file creation.

---

# 🧪 Simulation Flow

Compile RTL

↓

Run Testbench

↓

Compare MATLAB Output

↓

Verify CNN Results

↓

Generate Waveforms

---

# 📊 Timing Analysis

Clock Frequency

100 MHz

Timing Equation

Slack = Required Time − Arrival Time

Verification:

✅ Setup Timing Met

✅ Hold Timing Met

✅ Timing Closure Achieved

---

# 📈 Resource Utilization

Example FPGA Utilization

| Resource   | Usage |
| ---------- | ----- |
| LUTs       | XX%   |
| Registers  | XX%   |
| BRAM       | XX%   |
| DSP Blocks | XX%   |

---

# 📁 Project Structure

FPGA_CNN_Cancer_Detection/

├── rtl/

│ ├── convolution/

│ ├── pooling/

│ ├── controller/

│ ├── classifier/

│ └── top/

│

├── matlab/

│ ├── preprocessing/

│ ├── cnn_training/

│ └── datasets/

│

├── embedded/

│ ├── uart/

│ ├── drivers/

│ └── software/

│

├── verification/

│ ├── testbench/

│ ├── vectors/

│ └── scripts/

│

├── synthesis/

├── reports/

├── docs/

└── README.md

---

# 📈 Results

✅ MATLAB CNN Training Successful

✅ Cancer Detection Verified

✅ RTL Simulation Successful

✅ CNN Accelerator Functional

✅ UART Communication Verified

✅ FPGA Synthesis Successful

✅ Timing Closure Achieved

✅ Resource Utilization Verified

---

# 🚀 Future Improvements

* Quantized CNN
* FPGA Power Optimization
* AXI4 Interface
* DDR Memory Controller
* YOLO-Based Cancer Detection
* Multi-Class Classification
* ASIC Implementation
* UVM Verification Environment

---

# ⭐ Conclusion

This project demonstrates a complete FPGA-based embedded CNN accelerator for real-time cancer detection using MATLAB, Verilog RTL, and Embedded Systems.

The design provides practical experience in:

* FPGA Design Flow
* CNN Hardware Acceleration
* RTL Verification
* Embedded System Design
* Timing Closure
* Medical Image Processing
* Hardware/Software Co-Design

The project serves as a strong portfolio project for VLSI, FPGA, Embedded, and AI Hardware Engineering roles.
