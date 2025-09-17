%% PlotFilteredECGSignal.m
% PlotFilteredECGSignal.m plots the ECG signal in two figures. Each showing
% the signal after a different number of signal passes.
%
% Author: Michael Zhang
clc();
clear();
close("all");

% Load Signals
load("ECG_Signal.mat")

% Create Figure objects.
f1 = figure(1);
f2 = figure(2);

% Figure 1, unprocessed signal.
figure(1);
hold on;
xlabel('Time (s)');
ylabel('Voltage (mV)');
axis([0, .75, -0.25, 1])
title('Unprocessed and Processed Signals');
plot(t, ecg, 'g');

% Figure 2, unprocessed signal.
figure(2);
subplot(1, 3, 1);
axis([0, .75, -0.25, 1])
hold on;
xlabel('Time (s)');
ylabel('Voltage (mV)');
title('Unprocessed');
plot(t, ecg, 'k');

% Smooth once.
smoothed1 = SmoothSignal(ecg,1);

% Figure 2, 1 pass signal.
figure(2);
subplot(1, 3, 2);
axis([0, .75, -0.25, 1])
hold on;
xlabel('Time (s)');
ylabel('Voltage (mV)');
title('Processed (1 pass)');
plot(t, smoothed1, 'k');

% Smooth 100 times (or 99 more).
smoothed100 = SmoothSignal(smoothed1, 99);

% Figure 1, 100 pass signal.
figure(1);
hold on;
axis([0, .75, -0.25, 1])
plot(t, smoothed100, 'r:', 'LineWidth', 1.5);
legend('Unprocessed Signal', 'Processed Signal');

% Figure 2, 100 pass signal.
figure(2);
subplot(1, 3, 3);
hold on;
axis([0, .75, -0.25, 1])
xlabel('Time (s)');
ylabel('Voltage (mV)');
title('Processed (100 passes)');
plot(t, smoothed100, 'k');