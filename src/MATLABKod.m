% Load the dataset
data = readtable('dataset.csv');

% Select two features: Temperature and Active Humidity
X = [data.Temperature, data.ActiveHumidity];
Y = data.Pump;   

% Split data into training and test sets
cv = cvpartition(Y, 'HoldOut', 0.3);
X_train = X(training(cv), :);
Y_train = Y(training(cv));
X_test = X(test(cv), :);  
Y_test = Y(test(cv)); 

% Create a grid for plotting decision boundaries
x1_range = linspace(min(X(:,1)), max(X(:,1)), 100);
x2_range = linspace(min(X(:,2)), max(X(:,2)), 100);
[x1_grid, x2_grid] = meshgrid(x1_range, x2_range);
X_grid = [x1_grid(:), x2_grid(:)]; 
%% 1. K-Nearest Neighbors (KNN) for k=3, k=5, k=10
k_values = [3, 5, 10];
accuracy_knn = zeros(length(k_values), 1);

for k_idx = 1:length(k_values)
    k = k_values(k_idx);
    knn_model = fitcknn(X_train, Y_train, 'NumNeighbors', k);
    Y_pred_knn_grid = predict(knn_model, X_grid);
    
    % Plot Decision Boundary
    figure;
    gscatter(X_grid(:,1), X_grid(:,2), Y_pred_knn_grid, 'grb', '.', 1);
    hold on;
    gscatter(X_test(:,1), X_test(:,2), Y_test, 'grb', 'ox', 8);
    xlabel('Temperature (°C)');
    ylabel('Active Humidity (%)');
    title(sprintf('KNN Decision Boundary (k=%d)', k));
    legend('Class 0 Boundary', 'Class 1 Boundary', 'Test Data Class 0', 'Test Data Class 1');
    hold off;
      
    % Confusion Matrix and F1 Score
    Y_pred_knn_test = predict(knn_model, X_test);
    cm_knn = confusionmat(Y_test, Y_pred_knn_test);
    drawConfusionMatrix(cm_knn, sprintf('KNN (k=%d)', k));
    precision_knn = cm_knn(1,1) / (cm_knn(1,1) + cm_knn(2,1));
    recall_knn = cm_knn(1,1) / (cm_knn(1,1) + cm_knn(1,2));    
    f1_knn = 2 * (precision_knn * recall_knn) / (precision_knn + recall_knn);
    fprintf('KNN (k=%d):\n', k);
    fprintf('F1 Score: %.2f%%\n\n', f1_knn * 100);

    % Calculate Accuracy for k
    Y_pred_knn_test = predict(knn_model, X_test);
    accuracy_knn(k_idx) = sum(Y_pred_knn_test == Y_test) / length(Y_test);
end
%% 2. Neural Network (NN)
hiddenLayerSizes = [5, 10, 20];  
accuracy_nn = zeros(length(hiddenLayerSizes), 1);  
 
for hl_idx = 1:length(hiddenLayerSizes)
    hiddenLayerSize = hiddenLayerSizes(hl_idx);
    nn_model = feedforwardnet(hiddenLayerSize);   
    nn_model = train(nn_model, X_train', Y_train');
    Y_pred_nn_grid = nn_model(X_grid');
    Y_pred_nn_grid = round(Y_pred_nn_grid);
    
    % Plot Decision Boundary
    figure;   
    gscatter(X_grid(:,1), X_grid(:,2), Y_pred_nn_grid, 'grb', '.', 1);
    hold on; 
    gscatter(X_test(:,1), X_test(:,2), Y_test, 'grb', 'ox', 8);
    xlabel('Temperature (°C)');
    ylabel('Active Humidity (%)'); 
    title(sprintf('Neural Network Decision Boundary (Hidden Layer=%d)', hiddenLayerSize));
    legend('Class 0 Boundary', 'Class 1 Boundary', 'Test Data Class 0', 'Test Data Class 1');
    hold off;
  
    % Confusion Matrix and F1 Score
    Y_pred_nn_test = nn_model(X_test');
    Y_pred_nn_test = round(Y_pred_nn_test);
    cm_nn = confusionmat(Y_test, Y_pred_nn_test');
    drawConfusionMatrix(cm_nn, sprintf('Neural Network (Hidden Layer Size=%d)', hiddenLayerSize)); % Confusion Matrix Visualization
    precision_nn = cm_nn(1,1) / (cm_nn(1,1) + cm_nn(2,1));
    recall_nn = cm_nn(1,1) / (cm_nn(1,1) + cm_nn(1,2));
    f1_nn = 2 * (precision_nn * recall_nn) / (precision_nn + recall_nn);
    fprintf('Neural Network (Hidden Layer Size = %d):\n', hiddenLayerSize);
    fprintf('F1 Score: %.2f%%\n\n', f1_nn * 100);

    % Calculate Accuracy for hidden layer
    Y_pred_nn_test = nn_model(X_test');
    Y_pred_nn_test = round(Y_pred_nn_test);
    accuracy_nn(hl_idx) = sum(Y_pred_nn_test' == Y_test) / length(Y_test);
end
%% 3. Naive Bayes
nb_model = fitcnb(X_train, Y_train, 'DistributionNames', 'kernel');
Y_pred_nb_test = predict(nb_model, X_test);
accuracy_nb = sum(Y_pred_nb_test == Y_test) / length(Y_test);

% Plot Decision Boundary   
figure;
Y_pred_nb_grid = predict(nb_model, X_grid);
Y_pred_nb_test = predict(nb_model, X_test);
gscatter(X_grid(:,1), X_grid(:,2), Y_pred_nb_grid, 'grb', '.', 1);
hold on;  
gscatter(X_test(:,1), X_test(:,2), Y_test, 'grb', 'ox', 8);
xlabel('Temperature (°C)'); 
ylabel('Active Humidity (%)'); 
title('Naive Bayes Decision Boundary'); 
legend('Class 0 Boundary', 'Class 1 Boundary', 'Test Data Class 0', 'Test Data Class 1');
hold off;  

% Confusion Matrix and F1 Score
cm_nb = confusionmat(Y_test, Y_pred_nb_test);
drawConfusionMatrix(cm_nb, 'Naive Bayes');
precision_nb = cm_nb(1,1) / (cm_nb(1,1) + cm_nb(2,1));
recall_nb = cm_nb(1,1) / (cm_nb(1,1) + cm_nb(1,2));
f1_nb = 2 * (precision_nb * recall_nb) / (precision_nb + recall_nb);
fprintf('Naive Bayes:\n');
fprintf('F1 Score: %.2f%%\n\n', f1_nb * 100);

% Calculate Accuracy
accuracy_nb = sum(predict(nb_model, X_test) == Y_test) / length(Y_test);
%% 4. Support Vector Machine (SVM)
svm_model = fitcsvm(X_train, Y_train, 'KernelFunction', 'rbf'); 
Y_pred_svm_test = predict(svm_model, X_test); 
accuracy_svm = sum(Y_pred_svm_test == Y_test) / length(Y_test); 

% Plot Decision Boundary
figure;
Y_pred_svm_grid = predict(svm_model, X_grid);  
gscatter(X_grid(:,1), X_grid(:,2), Y_pred_svm_grid, 'grb', '.', 1); 
Y_pred_svm_test = predict(svm_model, X_test);
gscatter(X_grid(:,1), X_grid(:,2), Y_pred_svm_grid, 'grb', '.', 1);   
hold on;
gscatter(X_test(:,1), X_test(:,2), Y_test, 'grb', 'ox', 8);
xlabel('Temperature (°C)');     
ylabel('Active Humidity (%)');
title('SVM Decision Boundary'); 
legend('Class 0 Boundary', 'Class 1 Boundary', 'Test Data Class 0', 'Test Data Class 1');  
hold off;  

% Confusion Matrix and F1 Score
cm_svm = confusionmat(Y_test, Y_pred_svm_test);
drawConfusionMatrix(cm_svm, 'Support Vector Machine (SVM)');   
precision_svm = cm_svm(1,1) / (cm_svm(1,1) + cm_svm(2,1));
recall_svm = cm_svm(1,1) / (cm_svm(1,1) + cm_svm(1,2));
f1_svm = 2 * (precision_svm * recall_svm) / (precision_svm + recall_svm);
fprintf('Support Vector Machine (SVM):\n');
fprintf('F1 Score: %.2f%%\n\n', f1_svm * 100);

% Calculate Accuracy
accuracy_svm = sum(predict(svm_model, X_test) == Y_test) / length(Y_test);
%% 5. Logistic Regression
log_model = fitclinear(X_train, Y_train, 'Learner', 'logistic'); 
Y_pred_log_test = predict(log_model, X_test); 
accuracy_log = sum(Y_pred_log_test == Y_test) / length(Y_test); 

% Plot Decision Boundary
figure;
Y_pred_log_grid = predict(log_model, X_grid);
gscatter(X_grid(:,1), X_grid(:,2), Y_pred_log_grid, 'grb', '.', 1);
Y_pred_log_test = predict(log_model, X_test);
gscatter(X_grid(:,1), X_grid(:,2), Y_pred_log_grid, 'grb', '.', 1);
hold on;
gscatter(X_test(:,1), X_test(:,2), Y_test, 'grb', 'ox', 8);
xlabel('Temperature (°C)');
ylabel('Active Humidity (%)');
title('Logistic Regression Decision Boundary');
legend('Class 0 Boundary', 'Class 1 Boundary', 'Test Data Class 0', 'Test Data Class 1');
hold off;

% Confusion Matrix and F1 Score
cm_log = confusionmat(Y_test, Y_pred_log_test);
drawConfusionMatrix(cm_log, 'Logistic Regression');
precision_log = cm_log(1,1) / (cm_log(1,1) + cm_log(2,1));
recall_log = cm_log(1,1) / (cm_log(1,1) + cm_log(1,2));
f1_log = 2 * (precision_log * recall_log) / (precision_log + recall_log);
fprintf('Logistic Regression:\n');
fprintf('F1 Score: %.2f%%\n\n', f1_log * 100);

% Calculate Accuracy
accuracy_log = sum(predict(log_model, X_test) == Y_test) / length(Y_test);
%% Compare Model Performance
models = {'KNN (k=3)', 'KNN (k=5)', 'KNN (k=10)', 'Neural Network (hl=5)', 'Neural Network (hl=10)', 'Neural Network (hl=20)', 'Naive Bayes', 'SVM', 'Logistic Regression'};
accuracies = [accuracy_knn; accuracy_nn; accuracy_nb; accuracy_svm; accuracy_log];
fprintf('\nModel Performances:\n');
for i = 1:length(models)
    fprintf('%s Accuracy: %.2f%%\n', models{i}, accuracies(i) * 100);
end
%% Function: Confussion Matrix
function drawConfusionMatrix(cm, modelName)
    figure;
    hold on;
    axis equal;
    axis([0.5 2.5 0.5 2.5]);
    xticks([1 2]);
    yticks([1 2]);
    xticklabels({'Predicted Class 0', 'Predicted Class 1'});
    yticklabels({'True Class 0', 'True Class 1'});
    xlabel('Predicted Classes');
    ylabel('True Classes');
    title(sprintf('Confusion Matrix for %s', modelName));
    line([1.5, 1.5], [0.5, 2.5], 'Color', 'k');
    line([0.5, 2.5], [1.5, 1.5], 'Color', 'k');
    text(1, 2, sprintf('%d', cm(1, 1)), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
    text(2, 2, sprintf('%d', cm(1, 2)), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
    text(1, 1, sprintf('%d', cm(2, 1)), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
    text(2, 1, sprintf('%d', cm(2, 2)), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
    hold off;
end