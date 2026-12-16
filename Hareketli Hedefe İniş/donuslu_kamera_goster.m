function donuslu_kamera_goster(kare)
% Use the original camera frames before the detector converts them to grayscale.
persistent pencere goruntu
if ischar(kare)
    if isgraphics(pencere)
        pencere.WindowStyle = 'normal';
    end
elseif isempty(kare)
    if isempty(pencere) || ~isgraphics(pencere)
        ekran = get(groot,'ScreenSize');
        pencere = figure('Name','Drone Kamerasi','NumberTitle','off', ...
            'WindowStyle','alwaysontop','MenuBar','none','ToolBar','none', ...
            'Position',[24 max(40,ekran(4)-355) 480 270]);
        eksen = axes(pencere,'Position',[0 0 1 1]);
        goruntu = image(eksen,zeros(360,640,3,'uint8'));
        axis(eksen,'image');
        axis(eksen,'off');
    else
        pencere.WindowStyle = 'alwaysontop';
        pencere.WindowState = 'normal';
        figure(pencere);
    end
elseif isgraphics(goruntu)
    goruntu.CData = kare;
end
end
