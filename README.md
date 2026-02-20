# Smart Watering System with Internet of Things


An intelligent IoT-based automatic plant watering system that uses machine learning to predict when plants need water based on temperature and humidity sensors.

## Overview

This project combines machine learning algorithms with IoT sensors to create an autonomous watering system. The system reads environmental data from ThingSpeak, processes it using MATLAB, and uses trained models (KNN, SVM, and other classifiers) to determine when the water pump should be activated.

## Project Structure

```
├── src/                          # Source code directory
│   ├── MATLABKod.m              # Main MATLAB analysis and model training
│   └── thingspeak_interface.m   # ThingSpeak IoT data integration
├── data/                         # Data directory
│   └── dataset.csv              # Training dataset with sensor readings
├── docs/                         # Documentation and presentation files
│   ├── Rapor.pdf                # Project report (PDF)
│   ├── Sunum.pptx               # Presentation slides
│   └── SUNUM_Recording.mp4      # Presentation recording
└── README.md                     # This file
```

## Key Features

- **Machine Learning Models**: Implements multiple classification algorithms
  - K-Nearest Neighbors (KNN) with k=3, 5, 10
  - Support Vector Machine (SVM) with RBF kernel
  - Decision boundary visualization
  
- **IoT Integration**: Real-time sensor data from ThingSpeak
  - Temperature field
  - Active Humidity field
  - Automated data synchronization

- **Smart Decision Making**: 
  - Predicts pump activation based on environmental conditions
  - Confusion matrix and F1 score evaluation
  - Precision and recall metrics

## Requirements

- **MATLAB** (R2020b or later recommended)
  - Statistics and Machine Learning Toolbox
  - Curve Fitting Toolbox
  
- **ThingSpeak Account** (for IoT integration)
  - Channel ID: 2776193
  - Temperature field ID: 2
  - Humidity field ID: 4

## Getting Started

### 1. Setup MATLAB Environment
Ensure you have the required toolboxes installed and properly configured.

### 2. Prepare Data
- Place your sensor data in `data/dataset.csv`
- Required columns: `Temperature`, `ActiveHumidity`, `Pump`

### 3. Run Analysis
```matlab
% From MATLAB command window
cd('src/');
MATLABKod
```

### 4. ThingSpeak Integration (Optional)
```matlab
% Run the thingspeak integration script
thingspeak_interface
```

## Data Description

The dataset contains the following columns:
- **Temperature**: Temperature reading in Celsius (°C)
- **ActiveHumidity**: Active humidity percentage (%)
- **Pump**: Binary label indicating pump state (0 = off, 1 = on)

## Model Performance

The models are evaluated using:
- **Confusion Matrix**: True/False Positives and True/False Negatives
- **Precision**: Accuracy of positive predictions
- **Recall**: Coverage of actual positive cases
- **F1 Score**: Harmonic mean of precision and recall

## How It Works

1. **Data Collection**: Temperature and humidity sensors send readings to ThingSpeak
2. **Data Processing**: Latest readings are fetched and matched by timestamp
3. **Model Prediction**: Preprocessed data is fed to the trained ML model
4. **Decision**: Model predicts whether pump should be activated
5. **Action**: Pump is activated/deactivated based on prediction

## Files Description

### src/MATLABKod.m
Main script containing:
- Data loading and preprocessing
- Train-test split (70-30)
- Model training for multiple algorithms
- Decision boundary visualization
- Performance evaluation

### src/thingspeak_interface.m
Integration script for:
- Fetching real-time temperature data
- Fetching real-time humidity data
- Data alignment and synchronization
- SVM prediction on latest readings
- Email notification capability

## Future Enhancements

- [ ] Add more sensor types (soil moisture, light intensity)
- [ ] Implement deep learning models
- [ ] Mobile app interface
- [ ] Historical data visualization
- [ ] Automation scheduling
- [ ] Multi-plant support

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Authors

- **Alaattin Burak Koçer**
- **Hakan Bartu Salgın**

Created as an IoT and Machine Learning project for smart agricultural automation.

## Contributing

Feel free to fork this repository and submit pull requests for any improvements!

## Support

For issues, questions, or suggestions, please open an issue on GitHub.

---

**Last Updated**: February 2026

