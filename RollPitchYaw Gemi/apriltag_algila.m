function [sonuc, uzaklik, yaw_hatasi] = apriltag_algila(I)

% sonuc = [bulundu, etiket_id, merkez_u, merkez_v]
sonuc = [0 -1 0 0];
uzaklik = NaN;
yaw_hatasi = 0;

% Kameranın mevcut ayarları
intrinsics = cameraIntrinsics( ...
    [1109 1109], [640 360], [720 1280]);

% Yeni projedeki etiketin siyah dış sınırının kenar uzunluğu
tagSize = 1.00;

[id, koseler, pose] = readAprilTag( ...
    I, 'tag36h11', intrinsics, tagSize);

if isempty(id)
    return;
end

% Şimdilik mevcut dosyadaki gibi ilk algılanan etiketi kullan
sira = find(id == 0,1);
if isempty(sira)
    return;
end

k = koseler(:,:,sira);
merkez = mean(k, 1);

sonuc = [1, double(id(sira)), merkez(1), merkez(2)];

% Kamera ile etiket merkezi arasındaki mesafe
uzaklik = norm(pose(sira).Translation);

% Mevcut yardımcı dosyadaki yön hesabını koru
kenar_14 = (k(1,:) + k(4,:)) / 2;
kenar_23 = (k(2,:) + k(3,:)) / 2;

yon = kenar_14 - kenar_23;
yaw_hatasi = atan2(yon(1), -yon(2));

end