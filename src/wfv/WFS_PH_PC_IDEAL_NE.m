% >--------------------------------------------------------------------------< %
% PCME Phantom
% Esteban Denecken C.
% >--------------------------------------------------------------------------< %

function WFS_PH_PC_IDEAL_NE(name,folder)
    load(folder+ 'MAT/DCM_'+name+ '.mat','DCM');
    disp(DCM);
    S1 = DCM.SIGNAL1;
    S2 = DCM.SIGNAL2;
    M = sum(maskOO(DCM.DIM),3);
    TE1 = DCM.TE1;
    TE2 = DCM.TE2;
    DV = T2IDEAL3C(S1.*M,S2.*M,TE1,TE2);
    
    % Water-Fat
    Mw = 0.5*(abs(DV.Mw1) + abs(DV.Mw2));
    Mf = abs(DV.Mf);
    WFS.MMw = Mw;
    WFS.MMf = Mf;
    WFS.Mw1 = DV.Mw1;
    WFS.Mw2 = DV.Mw2;
    WFS.Mf = DV.Mf;
    WFS.Phi = DV.Phi;
    WFS.T2 = DV.T2;
    WFS.PDWF = Mw./(Mw + Mf);
    WFS.PDFF = Mf./(Mw + Mf);
    
    save(folder+ 'MAT/WFS_'+string(name)+ '.mat','WFS');
end

% >--------------------------------------------------------------------------< %