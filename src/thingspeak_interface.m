channelID = 2776193
readAPIKey = 'MF7VC0U32JPJ1PAO';
   
temperatureFieldID = 2;
humidityFieldID = 4;
temperatureData = thingSpeakRead(channelID, 'Fields', temperatureFieldID, 'NumPoints', 100, 'ReadKey', readAPIKey, 'OutputFormat', 'table');
if ~isempty(temperatureData)
    temperature = table2array(temperatureData(:, 2));
    timeTemp = table2array(temperatureData(:, 1));    
else 
    error('Temperature data could not be retrieved.');
end    
activehumidityData = thingSpeakRead(channelID, 'Fields', humidityFieldID, 'NumPoints', 100, 'ReadKey', readAPIKey, 'OutputFormat', 'table');
if ~isempty(activehumidityData)
    activeHumidity = table2array(activehumidityData(:, 2));
    timeActiveHumidity = table2array(activehumidityData(:, 1));
else    
    error('Active Humidity data could not be retrieved.');   
end
[commonTime, tempIdx, humidIdx] = intersect(timeTemp, timeActiveHumidity);
matchedTemperature = temperature(tempIdx);
matchedActiveHumidity = activeHumidity(humidIdx);

if length(matchedTemperature) >= 5 && length(matchedActiveHumidity) >= 5    
    matchedTemperature(end-4:end) = [];  
    matchedActiveHumidity(end-4:end) = [];
    commonTime(end-4:end) = [];  
else
    error('Not enough data to remove the last 5 rows.');
end  
if length(matchedTemperature) >= 1 && length(matchedActiveHumidity) >= 1
    X = [matchedTemperature, matchedActiveHumidity];  
    Y = randi([0, 1], size(X, 1), 1);
    svmModel = fitcsvm(X, Y, 'KernelFunction', 'rbf');
    newTemperature = matchedTemperature(end);
    newHumidity = matchedActiveHumidity(end);
    newX = [newTemperature, newHumidity];      
    predictedClass = predict(svmModel, newX);
    fprintf('Last Measurement: Temperature = %.2f°C, Active Humidity = %.2f%%\n', newTemperature, newHumidity);
    if predictedClass == 1   
        fprintf('Pump = 1: Your plant needs watering, the water pump is being turned on.\n');
        subject = 'Pump Activated: Watering Needed';
        body = 'Your plant needs watering. The water pump is being turned on.';  
    else
        fprintf('Pump = 0: Your plant''s water level is at an appropriate level, no watering is needed.\n');
        subject = 'Pump Deactivated: No Watering Needed';
        body = 'Your plant does not need watering. The water pump remains off.';
    end  
else
    disp('Not enough data for training or prediction after removing the last five rows.');
end    