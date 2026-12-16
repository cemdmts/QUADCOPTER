function donuslu_drone_kumanda(yeniKosu)

pencere = findall(groot,'Type','figure','Name','Drone Kumandasi');
if ~isempty(pencere)
    if nargin == 0 || ~yeniKosu
        pencere(1).WindowState = 'normal';
        figure(pencere(1));
        return;
    end
    delete(pencere);
end

tuslar = false(1,6);
otomatik = -1;

setappdata(0,'drone_hiz',[0 0 0]);
setappdata(0,'drone_otomatik',-1);

p = figure( ...
    'Name','Drone Kumandasi', ...
    'NumberTitle','off', ...
    'MenuBar','none', ...
    'ToolBar','none', ...
    'Position',[24 200 460 240], ...
    'WindowKeyPressFcn',@basildi, ...
    'WindowKeyReleaseFcn',@birakildi, ...
    'CloseRequestFcn',@kapat);

yazi = uicontrol(p,'Style','text', ...
    'Position',[20 20 420 200], ...
    'FontSize',13);

guncelle();
if nargin > 0 && yeniKosu
    donuslu_kamera_goster([]);
    figure(p);
end

    function basildi(~,olay)
        liste = {'w','s','a','d','uparrow','downarrow'};
        sira = find(strcmp(liste,olay.Key),1);

        if ~isempty(sira)
            tuslar(sira) = true;
        elseif strcmp(olay.Key,'m')
            otomatik = -1;
            tuslar(:) = false;
        elseif strcmp(olay.Key,'o')
            otomatik = 1;
            tuslar(:) = false;
        elseif strcmp(olay.Key,'space')
            otomatik = -1;
            tuslar(:) = false;
        end
        guncelle();
    end

    function birakildi(~,olay)
        liste = {'w','s','a','d','uparrow','downarrow'};
        sira = find(strcmp(liste,olay.Key),1);
        if ~isempty(sira)
            tuslar(sira) = false;
        end
        guncelle();
    end

    function guncelle()
        hiz = [4.0*(tuslar(1)-tuslar(2)), ...
            4.0*(tuslar(3)-tuslar(4)), ...
            1.0*(tuslar(5)-tuslar(6))];

        if otomatik == 1
            hiz = [0 0 0];
        end

        setappdata(0,'drone_hiz',hiz);
        setappdata(0,'drone_otomatik',otomatik);

        yazi.String = sprintf([ ...
            'W/S: +X / -X    A/D: +Y / -Y\n' ...
            'Yukari/Asagi: Yuksel / Alcal\n\n' ...
            'M: Manuel kilit    O: Otomatik inis\n' ...
            'Bosluk: Manuel kilit + sifir hiz\n' ...
            'Baslangic: Manuel. Otomatik icin O\n\n' ...
            'Otomatik: %d\n' ...
            'Manuel hiz: [%.2f  %.2f  %.2f] m/s'], ...
            otomatik,hiz(1),hiz(2),hiz(3));
    end

    function kapat(~,~)
        setappdata(0,'drone_hiz',[0 0 0]);
        setappdata(0,'drone_otomatik',-1);
        delete(p);
    end
end