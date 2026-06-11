% >--------------------------------------------------------------------------< %
% Water Fat and Velocity Phantom
% Esteban Denecken C.
% >--------------------------------------------------------------------------< %
clear; clc; close all;
addpath(genpath('src'));

% Phantom Data
dim = 256;
NSD = 0.075;

% Multi-peak
mpk = 1;
ki = [2 2];

% TEs
TE_PC_REF = 2.037;
TE_IDEAL_3E = (1.9:2.318:6.6)';
TShift = 0.6;

folder = "out/PH Vel PC T2-IDEAL/";
mkdir(folder+ 'MAT');
mkdir(folder+ 'FIGURES');

tn1 = TE_PC_REF*1e-3;
tn2 = tn1;
bip = 1;
DCM = PCMEPhantomV(tn1,tn2,bip,NSD,ki,dim,mpk);
PC = phasecontrast(DCM.SIGNAL1,DCM.SIGNAL2,DCM.VENC);
DCM.PHASE = PC.V;
DCM.DESCRIPTION = 'IM_PC_REF';
save(folder+ 'MAT/DCM_IM_PC_REF.mat','DCM');
fprintf('Phantom: DCM_IM_PC_REF\n');
disp(DCM);
fprintf('\n');

tn1 = TE_IDEAL_3E * 1e-3;
tn2 = (TE_IDEAL_3E + TShift) * 1e-3;
bip = 1;
DCM = PCMEPhantomV(tn1,tn2,bip,NSD,ki,dim,mpk);
DCM.DESCRIPTION = 'IM_PC_IDEAL_3E';
save(folder+ 'MAT/DCM_IM_PC_IDEAL_3E.mat','DCM');
fprintf('Phantom: DCM_IM_PC_IDEAL_3E\n');
disp(DCM);
fprintf('\n');

bip = 0;
DCM = PCMEPhantomV(tn1,tn2,bip,NSD,ki,dim,mpk);
DCM.DESCRIPTION = 'IM_IDEAL_3E';
save(folder+ 'MAT/DCM_IM_IDEAL_3E.mat','DCM');
fprintf('Phantom: DCM_IM_IDEAL_3E\n');
disp(DCM);
fprintf('\n');


% >--------------------------------------------------------------------------< %
% Ground Truth

tn1 = 2.3e-3;
tn2 = tn1;
bip = 1;
DCM = PCMEPhantomV(tn1,tn2,bip,NSD,ki,dim,mpk);
DCM.DESCRIPTION = 'GROUND_TRUTH';
fprintf('Phantom: DCM GROUND TRUTH\n');
disp(DCM);
fprintf('\n');

WFV.Mw = DCM.WFV.Water.Density;
WFV.Mf = DCM.WFV.Fat.Density;
WFV.Phw = DCM.WFV.Water.InitPhase1 + DCM.WFV.Water.VelPhase1;
WFV.Phf = DCM.WFV.Fat.InitPhase1;
WFV.PDWF = abs(WFV.Mw)./(abs(WFV.Mw) + abs(WFV.Mf));
WFV.PDFF = abs(WFV.Mf)./(abs(WFV.Mw) + abs(WFV.Mf));
WFV.PDWF(isnan(WFV.PDWF)) = 0;
WFV.PDFF(isnan(WFV.PDFF)) = 0;
WFV.VEL = DCM.WFV.Water.VelField;
WFV.Phi = DCM.WFV.FieldMap;
WFV.T2 = DCM.WFV.T2;
save(folder+ 'MAT/WFV_GROUND_TRUTH.mat','WFV');

fig1 = figure('Position',[300 300 600 500]);
sp1 = subplot(2,2,1);
imagesc(WFV.Mw); title('Water Magnitude','FontSize',16)
daspect([1 1 1]); axis off; clim([0 1]);
colormap(sp1,'gray'); colorbar
sp2 = subplot(2,2,2);
imagesc(WFV.Mf); title('Fat Magnitude','FontSize',16)
daspect([1 1 1]); axis off; clim([0 1]);
colormap(sp2,'gray'); colorbar
sp3 = subplot(2,2,3);
imagesc(WFV.VEL); title('Velocity of Water','FontSize',16)
daspect([1 1 1]); axis off; clim([-100 100]);
colormap(sp3,'jet'); colorbar
sp4 = subplot(2,2,4);
imagesc(WFV.Phi); title('Field Map','FontSize',16)
daspect([1 1 1]); axis off; clim([-80 80]);
colormap(sp4,'parula'); colorbar
sgtitle({'Numerical Phantom'});

saveas(fig1,folder+ 'FIGURES/GROUND_TRUTH_NT.png');

fig1 = figure('Position',[300 300 900 500]);
sp1 = subplot(2,3,1);
imagesc(WFV.Mw); title('Water Magnitude','FontSize',16)
daspect([1 1 1]); axis off; clim([0 1]);
colormap(sp1,'gray'); colorbar
sp2 = subplot(2,3,2);
imagesc(WFV.Mf); title('Fat Magnitude','FontSize',16)
daspect([1 1 1]); axis off; clim([0 1]);
colormap(sp2,'gray'); colorbar
sp4 = subplot(2,3,4);
imagesc(WFV.VEL); title('Velocity of Water','FontSize',16)
daspect([1 1 1]); axis off; clim([-100 100]);
colormap(sp4,'jet'); colorbar
sp5 = subplot(2,3,5);
imagesc(WFV.Phi); title('Field Map','FontSize',16)
daspect([1 1 1]); axis off; clim([-80 80]);
colormap(sp5,'parula'); colorbar
sp6 = subplot(2,3,6);
imagesc(WFV.T2); title('T2*','FontSize',16)
daspect([1 1 1]); axis off; clim([0 200]);
colormap(sp6,'bone'); colorbar
sgtitle({'Numerical Phantom'});

saveas(fig1,folder+ 'FIGURES/GROUND_TRUTH_T2.png');

% >--------------------------------------------------------------------------< %

% Water-Fat Separation
WFS_PH_PC_IDEAL_NE('IM_PC_IDEAL_3E',folder);
WFS_PH_IDEAL_NE('IM_IDEAL_3E',folder);

% Velocity estimation
VEL_PH_PC_REF('IM_PC_REF',folder);
VEL_PH_PC_WATER('IM_PC_IDEAL_3E',folder);


% >--------------------------------------------------------------------------< %
% Statistics ROI

Ms = maskOO(dim);
Frw = [1 0.915 0.832 0.749 0.666 0.583 0.5 0.417 0.334 0.251 0.168 0.085 0 1 1 1 1]' +1e-8;
Frf = [0 0.085 0.168 0.251 0.334 0.417 0.5 0.583 0.666 0.749 0.832 0.915 1 0 0 0 0]' -1e-8;
T2 = [200 183.85 168.08 152.31 136.54 120.77 105 89.23 73.46 57.69 41.92 26.15 10 200 200 200 25]';
Vel = [0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0 1 1 0.5 0]' .* 80;
zz = zeros(17,1);
Fr_w = mergemask(Ms,Frw); Fr_f = mergemask(Ms,Frf);
PDWF = Fr_w./(Fr_w + Fr_f); PDFF = Fr_f./(Fr_w + Fr_f);

load(folder+ 'MAT/WFS_IM_PC_IDEAL_3E.mat');
load(folder+ 'MAT/VEL_IM_PC_IDEAL_3E.mat');
mw1 = statisticsrois(WFS.MMw,Ms);  mf1 = statisticsrois(WFS.MMf,Ms);
fw1 = statisticsrois(WFS.PDWF,Ms); ff1 = statisticsrois(WFS.PDFF,Ms);
bb1 = statisticsrois(WFS.Phi,Ms);  tt1 = statisticsrois(WFS.T2,Ms);
vv1 = statisticsrois(VEL,Ms);
load(folder+ 'MAT/WFS_IM_IDEAL_3E.mat');
mw2 = statisticsrois(WFS.MMw,Ms);  mf2 = statisticsrois(WFS.MMf,Ms);
fw2 = statisticsrois(WFS.PDWF,Ms); ff2 = statisticsrois(WFS.PDFF,Ms);
bb2 = statisticsrois(WFS.Phi,Ms);  tt2 = statisticsrois(WFS.T2,Ms);
vv2 = statisticsrois(zeros(dim),Ms);
load(folder+ 'MAT/VEL_IM_PC_REF.mat');
mw3 = statisticsrois(zeros(dim),Ms); mf3 = statisticsrois(zeros(dim),Ms);
fw3 = statisticsrois(zeros(dim),Ms); ff3 = statisticsrois(zeros(dim),Ms);
bb3 = statisticsrois(zeros(dim),Ms); tt3 = statisticsrois(zeros(dim),Ms);
vv3 = statisticsrois(VEL,Ms);

xx = zeros(17,3);
xx(:,1) = round(Frw,3); xx(:,2) = round(Frf,3); xx(:,3) = Vel;

L = ["Water"; "Fat"; "Velocity"; "PC IDEAL 3E"; "IDEAL 3E"; "PC REF"];

mw_Avg = xx; mf_Avg = xx; fw_Avg = xx; ff_Avg = xx;
mw_Med = xx; mf_Med = xx; fw_Med = xx; ff_Med = xx;
mw_Std = xx; mf_Std = xx; fw_Std = xx; ff_Std = xx;
mw_Max = xx; mf_Max = xx; fw_Max = xx; ff_Max = xx;
mw_Min = xx; mf_Min = xx; fw_Min = xx; ff_Min = xx;

bb_Avg = xx; tt_Avg = xx; vv_Avg = xx;
bb_Med = xx; tt_Med = xx; vv_Med = xx;
bb_Std = xx; tt_Std = xx; vv_Std = xx;
bb_Max = xx; tt_Max = xx; vv_Max = xx;
bb_Min = xx; tt_Min = xx; vv_Min = xx;

for i = 1:3
    mw = eval('mw'+string(i));     mf = eval('mf'+string(i));
    mw_Avg = cat(2,mw_Avg,mw.Avg); mf_Avg = cat(2,mf_Avg,mf.Avg);
    mw_Med = cat(2,mw_Med,mw.Med); mf_Med = cat(2,mf_Med,mf.Med);
    mw_Std = cat(2,mw_Std,mw.Std); mf_Std = cat(2,mf_Std,mf.Std);
    mw_Max = cat(2,mw_Max,mw.Max); mf_Max = cat(2,mf_Max,mf.Max);
    mw_Min = cat(2,mw_Min,mw.Min); mf_Min = cat(2,mf_Min,mf.Min);

    fw = eval('fw'+string(i));     ff = eval('ff'+string(i));
    fw_Avg = cat(2,fw_Avg,fw.Avg); ff_Avg = cat(2,ff_Avg,ff.Avg);
    fw_Med = cat(2,fw_Med,fw.Med); ff_Med = cat(2,ff_Med,ff.Med);
    fw_Std = cat(2,fw_Std,fw.Std); ff_Std = cat(2,ff_Std,ff.Std);
    fw_Max = cat(2,fw_Max,fw.Max); ff_Max = cat(2,ff_Max,ff.Max);
    fw_Min = cat(2,fw_Min,fw.Min); ff_Min = cat(2,ff_Min,ff.Min);
    
    bb = eval('bb'+string(i));     tt = eval('tt'+string(i));
    bb_Avg = cat(2,bb_Avg,bb.Avg); tt_Avg = cat(2,tt_Avg,tt.Avg);
    bb_Med = cat(2,bb_Med,bb.Med); tt_Med = cat(2,tt_Med,tt.Med);
    bb_Std = cat(2,bb_Std,bb.Std); tt_Std = cat(2,tt_Std,tt.Std);
    bb_Max = cat(2,bb_Max,bb.Max); tt_Max = cat(2,tt_Max,tt.Max);
    bb_Min = cat(2,bb_Min,bb.Min); tt_Min = cat(2,tt_Min,tt.Min);

    vv = eval('vv'+string(i));
    vv_Avg = cat(2,vv_Avg,vv.Avg);
    vv_Med = cat(2,vv_Med,vv.Med);
    vv_Std = cat(2,vv_Std,vv.Std);
    vv_Max = cat(2,vv_Max,vv.Max);
    vv_Min = cat(2,vv_Min,vv.Min);
end

MwQ.Avg = mw_Avg(1:13,:); MfQ.Avg = mf_Avg(1:13,:);
MwQ.Med = mw_Med(1:13,:); MfQ.Med = mf_Med(1:13,:);
MwQ.Std = mw_Std(1:13,:); MfQ.Std = mf_Std(1:13,:);
MwQ.Max = mw_Max(1:13,:); MfQ.Max = mf_Max(1:13,:);
MwQ.Min = mw_Min(1:13,:); MfQ.Min = mf_Min(1:13,:);

PDWFQ.Avg = fw_Avg(1:13,:); PDFFQ.Avg = ff_Avg(1:13,:);
PDWFQ.Med = fw_Med(1:13,:); PDFFQ.Med = ff_Med(1:13,:);
PDWFQ.Std = fw_Std(1:13,:); PDFFQ.Std = ff_Std(1:13,:);
PDWFQ.Max = fw_Max(1:13,:); PDFFQ.Max = ff_Max(1:13,:);
PDWFQ.Min = fw_Min(1:13,:); PDFFQ.Min = ff_Min(1:13,:);

DB0Q.Avg = bb_Avg(1:13,:); T2Q.Avg = tt_Avg(1:13,:); VelQ.Avg = vv_Avg([1:12 14:16],:);
DB0Q.Med = bb_Med(1:13,:); T2Q.Med = tt_Med(1:13,:); VelQ.Med = vv_Med([1:12 14:16],:);
DB0Q.Std = bb_Std(1:13,:); T2Q.Std = tt_Std(1:13,:); VelQ.Std = vv_Std([1:12 14:16],:);
DB0Q.Max = bb_Max(1:13,:); T2Q.Max = tt_Max(1:13,:); VelQ.Max = vv_Max([1:12 14:16],:);
DB0Q.Min = bb_Min(1:13,:); T2Q.Min = tt_Min(1:13,:); VelQ.Min = vv_Min([1:12 14:16],:);

fprintf('Water Quantification PH: \n'); disp(MwQ);
fprintf('Fat Quantification PH: \n'); disp(MfQ);
fprintf('Water Fraction Quantification PH: \n'); disp(PDWFQ);
fprintf('Fat Fraction Quantification PH: \n'); disp(PDFFQ);
fprintf('Velocity Quantification PH: \n'); disp(VelQ);
fprintf('Field Map Quantification PH: \n'); disp(DB0Q);
fprintf('T2* Quantification PH: \n'); disp(T2Q);

save(folder+ 'StatisticsROI_PH.mat','MwQ','MfQ','PDWFQ','PDFFQ','VelQ','T2Q','DB0Q','L');

fig0 = figure;
montage(Ms);
saveas(fig0,folder+ 'FIGURES/PhantomMask_PH.png');

% >--------------------------------------------------------------------------< %
% Statistics PX

Mwf = mergemask(Ms,[1 1 1 1 1 1 1 1 1 1 1 1 1 0 0 0 0]');
Mvw = mergemask(Ms,[1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 0]');

load(folder+ 'MAT/WFV_GROUND_TRUTH.mat');
mw0 = WFV.Mw;   mf0 = WFV.Mf;
fw0 = WFV.PDWF; ff0 = WFV.PDFF; vv0 = WFV.VEL;
load(folder+ 'MAT/WFS_IM_PC_IDEAL_3E.mat');
load(folder+ 'MAT/VEL_IM_PC_IDEAL_3E.mat');
mw1 = WFS.MMw;  mf1 = WFS.MMf;
fw1 = WFS.PDWF; ff1 = WFS.PDFF; vv1 = VEL;
load(folder+ 'MAT/WFS_IM_IDEAL_3E.mat');
mw2 = WFS.MMw;  mf2 = WFS.MMf;
fw2 = WFS.PDWF; ff2 = WFS.PDFF;
load(folder+ 'MAT/VEL_IM_PC_REF.mat');
mw3 = zeros(dim); mf3 = zeros(dim);
fw3 = zeros(dim); ff3 = zeros(dim); vv3 = VEL;

STmwp = statisticsroipx(mw1,mw0,Mwf); STmfp = statisticsroipx(mf1,mf0,Mwf);
STfwp = statisticsroipx(fw1,fw0,Mwf); STffp = statisticsroipx(ff1,ff0,Mwf);
STvvp = statisticsroipx(vv1,vv0,Mvw);
STmws = statisticsroipx(mw2,mw0,Mwf); STmfs = statisticsroipx(mf2,mf0,Mwf);
STfws = statisticsroipx(fw2,fw0,Mwf); STffs = statisticsroipx(ff2,ff0,Mwf);
STvvs = statisticsroipx(vv3,vv0,Mvw);
save(folder+ 'StatisticsPX_PH_ID0.mat','STmwp','STmfp','STfwp','STffp','STvvp',...
    'STmws','STmfs','STfws','STffs','STvvs');
STmw = statisticsroipx(mw1,mw2,Mwf); STmf = statisticsroipx(mf1,mf2,Mwf);
STfw = statisticsroipx(fw1,fw2,Mwf); STff = statisticsroipx(ff1,ff2,Mwf);
STvv = statisticsroipx(vv1,vv3,Mvw);
save(folder+ 'StatisticsPX_PH_ID.mat','STmw','STmf','STfw','STff','STvv');

% >--------------------------------------------------------------------------< %
% Fat Fraction Error Plots

FF = [0 0.085 0.168 0.251 0.334 0.417 0.5 0.583 0.666 0.749 0.832 0.915 1]';
VV = [40 40 40 40 40 40 40 40 40 40 40 40 80 80 40]';

X1 = PDFFQ.Med(:,4); % PC IDEAL 3E
Y1 = PDFFQ.Med(:,5); % IDEAL 3E

Z1 = VelQ.Avg(:,4); % PC DIXON IOI
Z2 = VelQ.Avg(:,6); % PC REF

% Error Percentage
fprintf('PDFF\n');
fprintf('PC IDEAL 3E');
disp(100*mean(abs(FF-X1)));
fprintf('IDEAL 3E');
disp(100*mean(abs(FF-Y1)));
fprintf('\n');

fprintf('Velocity\n');
fprintf('PC IDEAL 3E');
disp(100*mean(abs(VV-Z1)./VV));
fprintf('PC REF');
disp(100*mean(abs(VV-Z2)./VV));

fig = figure('Position',[300 300 620 500]);
hold on;
plot(FF, abs(FF-X1),'or','MarkerSize',8,'MarkerFaceColor','r');
plot(FF, abs(FF-Y1),'ob','MarkerSize',8,'MarkerFaceColor','b');
legend('PC T2*-IDEAL','T2*-IDEAL','FontSize',20,'Location','northwest');
xlabel('Fat Fraction','FontSize',24,'FontWeight','bold');
ylabel('Error','FontSize',24,'FontWeight','bold');
ax = gca;
ax.XAxis.FontSize = 20;
ax.YAxis.FontSize = 20;
ax.XAxis.LineWidth = 2; ax.XAxis.FontWeight = 'bold';
ax.YAxis.LineWidth = 2; ax.YAxis.FontWeight = 'bold';
xlim([-0.02 1.02]);
ylim([0 0.12]);
hold off;
exportgraphics(fig,strcat(folder+'FIGURES/FatFractionError.png'),'Resolution',300);

fig = figure('Position',[300 300 620 500]);
hold on;
plot(FF, abs(FF-X1),'or','MarkerSize',8,'MarkerFaceColor','r');
plot(FF, abs(FF-Y1),'ob','MarkerSize',8,'MarkerFaceColor','b');
title('PDFF Estimation Error','FontSize',30);
legend('PC T2*-IDEAL','T2*-IDEAL','FontSize',20,'Location','northwest');
xlabel('Fat Fraction','FontSize',24,'FontWeight','bold');
ylabel('Error','FontSize',24,'FontWeight','bold');
ax = gca;
ax.XAxis.FontSize = 20;
ax.YAxis.FontSize = 20;
ax.XAxis.LineWidth = 2; ax.XAxis.FontWeight = 'bold';
ax.YAxis.LineWidth = 2; ax.YAxis.FontWeight = 'bold';
xlim([-0.02 1.02]);
ylim([0 0.12]);
hold off;
exportgraphics(fig,strcat(folder+'FIGURES/PDFFError.png'),'Resolution',300);

% >--------------------------------------------------------------------------< %
% Results Paper

X1 = PDFFQ.Med(:,4); % PC IDEAL 3E
Y1 = PDFFQ.Med(:,5); % IDEAL 3E

Z1 = VelQ.Med(:,4); % PC IDEAL 3E
Z2 = VelQ.Med(:,6); % PC REF

% Error Percentage
fprintf('Fat Fraction \n');
fprintf('PC IDEAL 3E : ');
fprintf(string(round(100*median(abs(FF-X1)),2)) + " [" ...
    +string(round(100*min(abs(FF-X1)),2)) + " " +string(round(100*max(abs(FF-X1)),2))+ "] \n");
fprintf('IDEAL 3E : ');
fprintf(string(round(100*median(abs(FF-Y1)),2)) + " [" ...
    +string(round(100*min(abs(FF-Y1)),2)) + " " +string(round(100*max(abs(FF-Y1)),2))+ "] \n");
fprintf('\n');

fprintf('Velocity\n');
fprintf('PC IDEAL 3E : ');
fprintf(string(round(100*median(abs(VV-Z1)./VV),2)) + " [" ...
    +string(round(100*min(abs(VV-Z1)./VV),2)) + " " +string(round(100*max(abs(VV-Z1)./VV),2))+ "] \n");
fprintf('PC REF : ');
fprintf(string(round(100*median(abs(VV-Z2)./VV),2)) + " [" ...
    +string(round(100*min(abs(VV-Z2)./VV),2)) + " " +string(round(100*max(abs(VV-Z2)./VV),2))+ "] \n");
fprintf('\n');

% MAE
load(folder+'StatisticsPX_PH_ID0.mat');
fprintf("PC IDEAL 3E MAE FF = " +string(round(100*STffp.MAE,2))+ "\n");
fprintf("IDEAL 3E MAE FF = " +string(round(100*STffs.MAE,2))+ "\n");
fprintf("PC IDEAL 3E MAE Vel = " +string(round(STvvp.MAE,2))+ "\n");
fprintf("PC REF MAE Vel = " +string(round(STvvs.MAE,2))+ "\n");
fprintf('\n');


% >--------------------------------------------------------------------------< %
