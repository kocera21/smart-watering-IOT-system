# Setup Guide - Smart Watering System

## Prerequisites

### MATLAB Installation
- MATLAB R2020b or later
- Required Toolboxes:
  - Statistics and Machine Learning Toolbox
  - Curve Fitting Toolbox
  - (Optional) IoT Toolbox for enhanced ThingSpeak integration

### System Requirements
- Minimum 4GB RAM
- 500MB free disk space
- Windows, macOS, or Linux

## Installation Steps

### 1. Clone the Repository
```bash
git clone <your-repository-url>
cd smart-watering-system
```

### 2. Verify MATLAB Toolboxes
In MATLAB command window:
```matlab
ver  % Lists installed toolboxes
```

Ensure the following are installed:
- Statistics and Machine Learning Toolbox
- Curve Fitting Toolbox

### 3. Add Project to MATLAB Path (Optional)
```matlab
addpath(genpath('src/'));
addpath(genpath('data/'));
```

Or use MATLAB's Set Path dialog:
- Home → Set Path → Add Folder → Select `src/` directory

## Running the Project

### Option 1: Offline Analysis (Dataset-based)
```matlab
cd src/
MATLABKod
```

This will:
- Load the dataset from `data/dataset.csv`
- Train multiple ML models
- Generate decision boundary plots
- Display confusion matrices and F1 scores
- Show performance comparisons

### Option 2: Real-time ThingSpeak Integration
1. Update ThingSpeak credentials in `src/thingspeak_interface.m`:
   ```matlab
   channelID = YOUR_CHANNEL_ID;
   readAPIKey = 'YOUR_READ_KEY';
   ```

2. Run in MATLAB:
   ```matlab
   cd src/
   thingspeak_interface
   ```

This will:
- Fetch latest data from ThingSpeak
- Train SVM model on historical data
- Make prediction on latest readings
- Output pump recommendation

## Troubleshooting

### Issue: "Undefined function or variable 'readtable'"
**Solution**: Install Statistics and Machine Learning Toolbox

### Issue: "Cannot find dataset.csv"
**Solution**: Ensure `data/dataset.csv` exists and MATLAB working directory is correct
```matlab
pwd  % Check current directory
cd('c:\path\to\smart-watering-system')
```

### Issue: ThingSpeak connection fails
**Solution**: 
- Verify internet connection
- Check channel ID and API key
- Ensure ThingSpeak account is active
- Check firewall settings

### Issue: "Not enough data for training"
**Solution**: Collect more data or reduce test set size in MATLAB code

## Dataset Format

The `data/dataset.csv` should have the following columns:
```
Temperature,ActiveHumidity,Pump
25.5,60.3,0
26.2,58.1,0
27.8,65.4,1
...
```

- **Temperature**: Float value in Celsius
- **ActiveHumidity**: Float value in percentage (0-100)
- **Pump**: Integer (0 or 1)

## Configuration

### Modify Train-Test Split
In `src/MATLABKod.m`:
```matlab
cv = cvpartition(Y, 'HoldOut', 0.3);  % Change 0.3 to desired proportion
```

### Adjust KNN Parameters
```matlab
k_values = [3, 5, 10];  % Modify k values as needed
```

### Change SVM Kernel
```matlab
svmModel = fitcsvm(X, Y, 'KernelFunction', 'rbf');  
% Options: 'linear', 'rbf', 'polynomial', 'sigmoid'
```

## Performance Tips

1. **Large Dataset**: Pre-process and normalize data
2. **Slow Training**: Reduce grid resolution for decision boundaries
3. **Memory Issues**: Load data in chunks or use smaller subsets for visualization

## Next Steps

1. Collect more training data for better accuracy
2. Experiment with different ML algorithms
3. Optimize hyperparameters
4. Deploy on embedded system (Raspberry Pi, Arduino)
5. Create real hardware sensor integration

## Additional Resources

- [MATLAB Documentation](https://www.mathworks.com/help/)
- [ThingSpeak Documentation](https://thingspeak.com/docs)
- [Machine Learning Basics](https://www.mathworks.com/products/statistics/machine-learning.html)

## Support

For issues or questions, please refer to:
- README.md for project overview
- Code comments in `src/` files
- MATLAB documentation: `help <function_name>`

---

Last Updated: February 2026
