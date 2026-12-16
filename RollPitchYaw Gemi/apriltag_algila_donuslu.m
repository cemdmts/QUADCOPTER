function [sonuc, uzaklik, yaw_hatasi, goreli_kamera] = apriltag_algila_donuslu(I)
persistent intrinsics
donuslu_kamera_goster(I);
if isempty(intrinsics)
    intrinsics = cameraIntrinsics([300 300],[320 180],[360 640]);
end
sonuc = [0 -1 0 0];
uzaklik = NaN;
yaw_hatasi = 0;
goreli_kamera = [NaN NaN NaN];

if size(I,3) == 3
    I = rgb2gray(I);
end
% 0.40 m panelde siyah dis kare 410/512 oraninda.
[id,koseler,pose] = readAprilTag(fliplr(I),'tag36h11',intrinsics, ...
    0.40*410/512,'DecimationFactor',1);
if isempty(id)
    return;
end
sira = find(id == 0,1);
if isempty(sira)
    sonuc(2) = double(id(1));
    return;
end
k = koseler(:,:,sira);
merkez = mean(k,1);
sonuc = [1 0 merkez];
goreli_kamera = double(reshape(pose(sira).Translation,1,3));
uzaklik = norm(goreli_kamera);
yon = (k(1,:)+k(4,:)-k(2,:)-k(3,:))/2;
yaw_hatasi = atan2(yon(1),-yon(2));
end


