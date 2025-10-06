

% Define Excel file name
excelFileName = 'Smartgrid.xlsx';

% Define sheet name
sheetName = 'PowerData';

% Check if file exists
if isfile(excelFileName)
    % Read existing data
    data = readtable(excelFileName);
else
    % Create new file with headers
    headers = {'DateTime', 'Bulb Power', 'Computer Power', 'Fan Power', 'AC Power', 'Printer Power', 'Total Power', 'Remark'};
    writetable(cell2table(headers), excelFileName, 'WriteVariableNames', false);
    data = table(); % Empty table
end

% Get current date and time
currentTime = datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss');

% Retrieve data from workspace
bulbPower = out.bulbPower.data(1);
computerPower = out.computerPower.data(1);
fanPower = out.fanPower.data(1);
acPower = out.acPower.data(1);
printerPower = out.printerPower.data(1);
totalPower = out.totalPower.data(1);
cremark = out.remark.data(1);

% Assign remark based on cremark value
switch cremark
    case 1
        remark = 'Nepa source in use';
    case 2
        remark = 'Solar source in use';
    case 3
        remark = 'Demand is greater than the available sources';
    case 4
        remark = 'The two sources in use';
    case 5
        remark = 'No source is available for usage';
    otherwise
        remark = 'Unknown status';
end

% Create a new row to append
newRow = {currentTime, bulbPower, computerPower, fanPower, acPower, printerPower, totalPower, remark};

% Append new data to the Excel file
writecell(newRow, excelFileName, 'WriteMode', 'append');

% Read updated data
data = readtable(excelFileName);

% Convert DateTime to MATLAB datetime format
data.DateTime = datetime(data.DateTime, 'InputFormat', 'yyyy-MM-dd HH:mm:ss');

% Plot each power consumption graph
figure;
subplot(3,2,1);
plot(data.DateTime, data.BulbPower, 'r', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('Bulb Power');
grid on;

subplot(3,2,2);
plot(data.DateTime, data.ComputerPower, 'b', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('Computer Power');
grid on;

subplot(3,2,3);
plot(data.DateTime, data.FanPower, 'g', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('Fan Power');
grid on;

subplot(3,2,4);
plot(data.DateTime, data.ACPower, 'm', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('AC Power');
grid on;

subplot(3,2,5);
plot(data.DateTime, data.PrinterPower, 'c', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('Printer Power');
grid on;

subplot(3,2,6);
plot(data.DateTime, data.TotalPower, 'k', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)'); title('Total Power');
grid on;

% Plot all power data on the same graph
figure;
plot(data.DateTime, data.BulbPower, 'r', 'LineWidth', 2); hold on;
plot(data.DateTime, data.ComputerPower, 'b', 'LineWidth', 2);
plot(data.DateTime, data.FanPower, 'g', 'LineWidth', 2);
plot(data.DateTime, data.ACPower, 'm', 'LineWidth', 2);
plot(data.DateTime, data.PrinterPower, 'c', 'LineWidth', 2);
plot(data.DateTime, data.TotalPower, 'k', 'LineWidth', 2);
xlabel('Time'); ylabel('Power (W)');
title('Power Consumption Over Time');
legend('Bulb Power', 'Computer Power', 'Fan Power', 'AC Power', 'Printer Power', 'Total Power');
grid on;
hold off;
disp(remark);
