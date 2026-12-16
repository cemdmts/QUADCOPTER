
%% QUADCOPTER FİZİKSEL PARAMETRELERİ
% =========================================================
% PROJE: AprilTag Tabanlı Otonom İniş Yapan Quadcopter
% AMAÇ: Drone'un fiziksel ve simülasyon parametrelerini
%       tanımlamak.
% =========================================================

%% 1. KÜTLE VE YERÇEKİMİ

% Drone'un toplam kütlesi (kg)
kutle = 1.5;

% Yerçekimi ivmesi (m/s^2)
yercekimi = 9.80665;


%% 2. DRONE GEOMETRİSİ

% Ağırlık merkezi ile motor arasındaki mesafe (m)
kol_uzunlugu = 0.225;


%% 3. ATALET MOMENTLERİ

% X ekseni etrafındaki atalet momenti (kg.m^2)
Ixx = 0.025;

% Y ekseni etrafındaki atalet momenti (kg.m^2)
Iyy = 0.025;

% Z ekseni etrafındaki atalet momenti (kg.m^2)
Izz = 0.045;

% Drone'un 3x3 atalet matrisi
atalet_matrisi = diag([Ixx Iyy Izz]);


%% 4. MOTOR VE PERVANE PARAMETRELERİ

% Pervane itki katsayısı (N/(rad/s)^2)
itki_katsayisi = 2.0e-5;

% Pervane tork katsayısı (Nm/(rad/s)^2)
tork_katsayisi = 3.0e-7;

% Motorun tepki zaman sabiti (saniye)
motor_zaman_sabiti = 0.04;

% Motorun maksimum açısal hızı (rad/s)
maksimum_motor_hizi = 900;


%% 5. SİMÜLASYON PARAMETRELERİ

% Fizik modelinin örnekleme zamanı (saniye)
fizik_ornekleme_zamani = 1/300;

% Kamera örnekleme zamanı (30 FPS)
kamera_ornekleme_zamani = 1/30;


%% 6. HAVADA ASILI KALMA (HOVER) HESAPLAMALARI

% Drone'un havada sabit kalması için
% gereken toplam kaldırma kuvveti (Newton)
askida_kalma_itkisi = kutle * yercekimi;

% Dört motorun her birinin üretmesi gereken
% kaldırma kuvveti (Newton)
motor_basina_itki = askida_kalma_itkisi / 4;

% Havada asılı kalmak için her motorun
% ulaşması gereken açısal hız (rad/s)
askida_kalma_motor_hizi = ...
    sqrt(motor_basina_itki / itki_katsayisi);


%% 7. HESAPLAMA SONUÇLARINI EKRANA YAZDIRMA

fprintf('====================================\n');
fprintf('  QUADCOPTER FİZİKSEL PARAMETRELERİ\n');
fprintf('====================================\n');

fprintf('Drone kütlesi: %.2f kg\n', kutle);

fprintf('Toplam kaldırma kuvveti: %.3f N\n', ...
    askida_kalma_itkisi);

fprintf('Motor başına itki: %.3f N\n', ...
    motor_basina_itki);

fprintf('Havada asılı kalma motor hızı: %.0f RPM\n', ...
    askida_kalma_motor_hizi * 60 / (2*pi));

fprintf('====================================\n');
