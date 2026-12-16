function [hiz, otomatik] = kumanda_oku

% Kumanda penceresindeki tus olaylarini isle
drawnow limitrate

hiz = [0 0 0];
otomatik = 0;

if isappdata(0,'drone_hiz')
    hiz = getappdata(0,'drone_hiz');
end

if isappdata(0,'drone_otomatik')
    otomatik = getappdata(0,'drone_otomatik');
end

end