% Copyright (c) 2026 Aviel Parshan. All Rights Reserved.
% Provided for portfolio and evaluation purposes only.
% See ../../COPYRIGHT.md for terms of use.

%% Voltage Plant and Voltage Loop Control - Nominal + Sweep

clear; clc; close all;
s = tf('s');

%% Basic Data

Vo = 480;
n  = 10;

L  = 553.84e-6;
C  = 260.41e-9;

Rf = 0.192;
Hv = 1/480;

Vin_vec = [72 76 80];
Po_vec  = 120:10:150;

%% Nominal Voltage Plant Gvc(s)

Gvc = 342.46 * (1 - s/25e3) / ...
              (1 + s/3.5e3);

figure;
margin(Gvc);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot Voltage Plant G_{vc}(s)');

%% Voltage Controller Gcv(s)

KPID = 9828.5;

fz1 = 0.75e3;
fz2 = 1.5e3;
fp  = 2e3;

wz1 = 2*pi*fz1;
wz2 = 2*pi*fz2;
wp  = 2*pi*fp;

Gshape = ((1 + s/wz1) * (1 + s/wz2)) / ...
         (s * (1 + s/wp));

Gcv = KPID * Gshape;

%% Open-Loop Voltage Loop

Tv = Hv * Gvc * Gcv;

figure;
margin(Tv);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_v(s) Open-Loop');

%% Closed-Loop Voltage Loop

Tv_closed = feedback(Tv,1);

figure;
margin(Tv_closed);
grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_v(s) Closed-Loop');

%% Operating Range Sweep

Tv_list   = {};
HDRv_list = {};

k = 0;

for Vin = Vin_vec
    for Po = Po_vec
        
        k = k + 1;
        
        D  = Vo/(n*Vin + Vo);
        Dp = 1 - D;
        R  = Vo^2/Po;
        IL = Po/(Vin*D);
        
        E = Vin + Vo/n;
        
        Gdc = ((Dp/n)*E) / ...
              (Rf*((1/R)*E + IL*Dp/n^2));
        
        wz_RHP = Dp*E/(L*IL);
        
        wp_gvc = ((1/R)*E + IL*Dp/n^2) / ...
                 (C*E);
        
        Gvc_sweep = Gdc * (1 - s/wz_RHP) / ...
                          (1 + s/wp_gvc);
        
        Tv_list{k}   = Hv * Gvc_sweep * Gcv;
        HDRv_list{k} = 1/(1 + Tv_list{k});
    end
end

%% Open-Loop Voltage Loop Sweep

figure;
hold on;

for k = 1:length(Tv_list)
    margin(Tv_list{k});
end

grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Bode Plot T_v(s) Open-Loop Full Range');

%% Voltage Disturbance Rejection Sweep

figure;
hold on;

for k = 1:length(HDRv_list)
    margin(HDRv_list{k});
end

grid on;
h = gcr;
setoptions(h,'FreqUnits','kHz');
title('Voltage Disturbance Rejection H_{DRv}(s)');
