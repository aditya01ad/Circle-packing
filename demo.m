%% demo.m  –  Circle Packing demonstration script
%
% This script demonstrates how to use the circle-packing functions provided
% in this repository.  Run each section independently (Ctrl+Enter in MATLAB)
% or execute the whole file.

%% 1. Pack circles inside a circular container
clc; close all;

container_r = 10;
circles_in_circle = circle_packing(80, 0.4, 1.8, container_r);
visualize_packing(circles_in_circle, container_r);

%% 2. Pack circles inside a rectangular container

rect_w = 20;
rect_h = 12;
circles_in_rect = pack_circles_in_rectangle(100, 0.3, 1.5, rect_w, rect_h);
visualize_packing_rect(circles_in_rect, rect_w, rect_h);

%% 3. Packing density report

area_container = pi * container_r^2;
area_circles   = sum(pi * circles_in_circle(:, 3).^2);
fprintf('--- Circular container ---\n');
fprintf('  Container area : %.2f\n', area_container);
fprintf('  Packed area    : %.2f\n', area_circles);
fprintf('  Packing density: %.1f%%\n', 100 * area_circles / area_container);

area_rect    = rect_w * rect_h;
area_circles2 = sum(pi * circles_in_rect(:, 3).^2);
fprintf('--- Rectangular container ---\n');
fprintf('  Container area : %.2f\n', area_rect);
fprintf('  Packed area    : %.2f\n', area_circles2);
fprintf('  Packing density: %.1f%%\n', 100 * area_circles2 / area_rect);
