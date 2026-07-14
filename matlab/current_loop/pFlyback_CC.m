% Copyright (c) 2026 Aviel Parshan. All Rights Reserved.
% Provided for portfolio and evaluation purposes only.
% See ../../COPYRIGHT.md for terms of use.

%% Current Loop Control - Nominal + Sweep

clear; clc; close all;
s = tf('s');

%% Basic Data

Vo = 480;
n  = 10;

L = 553.84e-6;
C = 260.41e-9;

Vin_vec = [72 76 80];
Po_vec  = 120:10:150;

%% Nominal Current Plant Gid(s)

Gid = 30.3819 * (1 + s/3500) / ...
      (s^2/(5000^2) + s/(2*5000) + 1);

figure;
margin(Gid);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot G_{id}(s)');

%% Current Controller Gci(s)

Kci = 0.288;

Gci = Kci * (1 + 2*pi*5e3/s);

%% Open-Loop Current Loop

Ti = Gci * Gid;

figure;
margin(Ti);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_i(s) Open-Loop');

%% Closed-Loop Current Loop

Ti_closed = feedback(Ti,1);

figure;
margin(Ti_closed);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_i(s) Closed-Loop');

%% Operating Range Sweep

Ti_list   = {};
HDRi_list = {};

k = 0;

for Vin = Vin_vec
    for Po = Po_vec
        
        k = k + 1;
        
        D  = Vo/(n*Vin + Vo);
        Dp = 1 - D;
        R  = Vo^2/Po;
        IL = Po/(Vin*D);
        
        E = Vin + Vo/n;
        
        Gid_sweep = ((C*s + 1/R)*E + IL*Dp/n^2) / ...
                    (L*s*(C*s + 1/R) + (Dp/n)^2);
        
        Ti_sweep   = Gci * Gid_sweep;
        HDRi_sweep = 1/(1 + Ti_sweep);
        
        Ti_list{k}   = Ti_sweep;
        HDRi_list{k} = HDRi_sweep;
    end
end

%% Open-Loop Current Loop Sweep

figure;
hold on;

for k = 1:length(Ti_list)
    margin(Ti_list{k});
end

grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_i(s) Open-Loop Full Range');

%% Current Disturbance Rejection Sweep

figure;
hold on;

for k = 1:length(HDRi_list)
    margin(HDRi_list{k});
end

grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Rejection of Disturbances - H_{DRi}(s)');

