%% MATLAB SoC Estimation using Coulomb Counting
% Author: Ashrafujjaman Raky
% Project: Battery SoC Estimation Mini Project

clear; clc; close all;

%% Parameters
battery_capacity_Ah = 2;     % Rated capacity (Ah)
initial_SoC = 1.0;           % 1.0 = 100%

%% Load dataset
data = readtable('../data/battery_discharge_sample.csv');

time = data.time_s;
current = data.current_A;
voltage = data.voltage_V;

%% Compute delta time
dt = [0; diff(time)];   % Time step in seconds

%% Coulomb Counting
SoC = zeros(length(time),1);
SoC(1) = initial_SoC;

for i = 2:length(time)
    SoC(i) = SoC(i-1) - (current(i) * dt(i) / 3600) / battery_capacity_Ah;
end

%% Convert to percentage
SoC_percent = SoC * 100;

%% --- Plot Results ---
figure;
plot(time, SoC_percent, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('State of Charge (%)');
title('Battery SoC Estimation using Coulomb Counting');
grid on;
saveas(gcf, '../results/soc_plot.png');

figure;
yyaxis left;
plot(time, voltage, 'LineWidth', 2);
ylabel('Voltage (V)');

yyaxis right;
plot(time, current, '--', 'LineWidth', 2);
ylabel('Current (A)');

xlabel('Time (s)');
title('Battery Voltage & Current Profile');
grid on;
saveas(gcf, '../results/voltage_current_plot.png');
