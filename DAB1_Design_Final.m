% Specifications
Vin = 600;   % input voltage
Vo  = 600;   % output voltage
Voref=600;
Po  = 10000; % peak load
n   = 1;


% Converter design
Ioref  = Po/Voref;
phimax = pi/2;
Co     = 200e-6;
Fs     = 50e3; % switching frequency
Ro     = Vo^2/Po; 

L   = Vin*Vo*phimax*(pi-phimax)/(2*(pi^2)*Fs*Po*n);

% RL  = 0; % Inductor resistance
% Ron = 0; % Internal resistance of the switch
% Rdon = 0; % Internal resistance of the diode
% Vdf  = 0; % Diode forward voltage drop

RL  = 1e-3; % Leakage Inductor resistance
Ron = 0.01; % Internal resistance of the switch
Rdon = 0.001; % Internal resistance of the diode
Vdf  = 0.8; % Diode forward voltage drop

s     = tf('s');
Giphi = Vin*(pi-2*(pi/4))/(n*pi*2*pi*Fs*L); % calculated at pi/4 or 45 deg
Gvi   = (Ro/(1+s*Co*Ro));

%G     = tf(Sys);
%Gvphi   = G(1,1);
%Gvg   = G(1,2);

%% ************************************************************************
%             Frequency domain design
% *************************************************************************

%% Case 1 (Giphi calculated at 45 deg)

% GM = infinite, PM = 90 deg, BW = 10K rad/sec
% Inner loop
Kpi1 = 0;
Kii1 = 47.746;


% Outer loop
Kio1 = 45.103;
Kpo1 = Kio1*4.4e3;


% output voltage - 11.98v to 12.02 V
% at t=0: overshoot - settling time - 2 msec (1% error)


%% Case 2 (Giphi calculated at 60 deg)

%GM= infinite, PM=90 deg, BW= 20K rad/sec
% Inner loop
Kpi2=0;
Kii2=37.4;


% Outer loop
Kpo2= 600;
Kio2=20;







