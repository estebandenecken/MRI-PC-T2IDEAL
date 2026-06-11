% >---------------------------------------------------------------------< %
% T2*-IDEAL Water-Fat Three Chemical Elements
% Esteban Denecken C.
% >---------------------------------------------------------------------< %
% Function that performs T2*-IDEAL Water-Fat Separation
% in an MRI acquisition considering three chemical elements to perform PC
% with water components
% Input
%    Sn  : Signal acquisition
%    tn  : Echo times TE [s]
% Output
%    Mw  : Water image
%    Mf  : Fat image
%    Phi : Estmated Field Map [Hz]
% >---------------------------------------------------------------------< %

function ID = T2IDEAL3C(S1,S2,tn1,tn2)
tic;
fprintf('T2*-IDEAL 3C Multi-Peak : ');
% gamma [rad/s/T]  -> Gyromagnetic Constant
% fcs [Hz]         -> Chemical Shift Frequency of Fat
% TE [s]           -> 1 ms = 1e-3 s Echo times

gamma = 2.675e8; % [rad/s/T]
B0 = 1.5; % [T]
sigmafreq = [-3.80, -3.40, -2.60, -1.94, -0.39, 0.60]*1e-6;
amps = [0.087 0.693 0.128 0.004 0.039 0.048];
fcs = -gamma*B0 * sigmafreq;
lpf = 3.4e-3 * gamma*B0/(2*pi); % Low Pass Filter

% IDEAL
Isz = [size(S1,1) size(S1,2)];
szt1 = size(tn1,1);
szt2 = size(tn2,1);
warning off

% Matrix A
A1 = zeros(szt1,3);
e1 = sum(amps.*exp(-1i*fcs.*tn1),2);
for i = 1:szt1
    A1(i,:) = [1 0 e1(i)];
end
A2 = zeros(szt2,3);
e2 = sum(amps.*exp(-1i*fcs.*tn2),2);
for i = 1:szt2
    A2(i,:) = [0 1 e2(i)];
end
A = cat(1,A1,A2);

% Inverse of A
Ainv = (A'*A)\A';

% IDEAL, Water-Fat separation
Im1_W = zeros(Isz);
Im_F = zeros(Isz);
Im2_W = zeros(Isz);
Im_Psi = zeros(Isz);
Im_R2 = zeros(Isz);
Im_T2 = zeros(Isz);

for xx = 1:Isz(1)
    for yy = 1:Isz(2)

        S1n = squeeze(S1(xx,yy,:)); % Signal
        S2n = squeeze(S2(xx,yy,:)); % Signal
        Ps = 0; % Initial Phase
        DeltaPsiR = 1;
        DeltaPsiI = 1;
        count = 0;

        % Stop condition
        while (abs(DeltaPsiR) >= 1 || abs(DeltaPsiI) >= 1) && count < 1000
            
            % Matrix P multiplication
            SnP1 = zeros(szt1,1);
            for i = 1:szt1
                SnP1(i) = S1n(i)*exp(-1i*pi*2*Ps*tn1(i));
            end
            SnP2 = zeros(szt2,1);
            for i = 1:szt2
                SnP2(i) = S2n(i)*exp(-1i*pi*2*Ps*tn2(i));
            end
            SnP = cat(1,SnP1,SnP2);

            S = SnP(:);
            Rho = Ainv * S;
            g1 = (Rho(1) + Rho(3).*e1) * 1i*2*pi.*tn1;
            g2 = (Rho(2) + Rho(3).*e2) * 1i*2*pi.*tn2;
            
            % Matrix B
            B = zeros(size(A) + [0, 1]);
            B(:, 2:end) = A;
            B(1:szt1,1) = g1;
            B((szt1+1):end,1) = g2;
            Binv = (B'*B)\B';
            
            y = Binv * (S - A*Rho);
            
            if isnan(y(1)); y(1) = 0; end
            Ps = Ps + y(1);
            DeltaPsiR = real(y(1));
            DeltaPsiI = 2*pi*imag(y(1));
            count = count + 1;
        end
        
        % Low Pass Filter Inhomgeneities
        if real(Ps) < -lpf; Ps = Ps - real(Ps) - lpf; end
        if real(Ps) > lpf;  Ps = Ps - real(Ps) + lpf; end

        % Matrix P multiplication
        SnP1 = zeros(szt1,1);
        for i = 1:szt1
            SnP1(i) = S1n(i)*exp(-1i*pi*2*Ps*tn1(i));
        end
        SnP2 = zeros(szt2,1);
        for i = 1:szt2
            SnP2(i) = S2n(i)*exp(-1i*pi*2*Ps*tn2(i));
        end
        SnP = cat(1,SnP1,SnP2);

        S = SnP(:);
        Rho = Ainv * S;
        
        Im1_W(xx,yy) = Rho(1);
        Im2_W(xx,yy) = Rho(2);
        Im_F(xx,yy) = Rho(3);
        Im_Psi(xx,yy) = real(Ps);
        Im_R2(xx,yy) = imag(Ps);
        
        T2s = 1/(imag(Ps) * pi*2e-3);
        if isnan(T2s) || T2s == Inf; T2s = 0; end
        % Filter T2*
        if T2s < 0; T2s = 0; end
        if T2s > 250; T2s = 0; end
        Im_T2(xx,yy) = T2s;
    end
end

% Water and Fat Images
ID.Mw1 = Im1_W;
ID.Mw2 = Im2_W;
ID.Mf = Im_F;

% Field Map and T2* 
ID.Phi = Im_Psi;
ID.T2 = Im_T2;

mtime(toc);
end

% >---------------------------------------------------------------------< %