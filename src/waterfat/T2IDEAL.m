% >---------------------------------------------------------------------< %
% T2*-IDEAL Water-Fat Separation
% Esteban Denecken C.
% >---------------------------------------------------------------------< %
% Function that performs T2*-IDEAL Water-Fat Separation
% in an MRI acquisition
% Input
%    Sn  : Signal acquisition
%    tn  : Echo times TE
% Output
%    Mw  : Water image
%    Mf  : Fat image
%    Phi : Estimated Field Map
%    T2  : Estimated T2*
% >---------------------------------------------------------------------< %

function ID = T2IDEAL(Sn,tn)
tic;
fprintf('T2*-IDEAL Multi-Peak : ');

% gamma [rad/s/T]  -> Gyromagnetic Constant
% fcs [Hz]         -> Chemical Shift Frequency of Fat
% tn [s]           -> 1 ms = 1e-3 s Echo times

gamma = 2.675e8; % [rad/s/T]
B0 = 1.5; % [T]
sigmafreq = [-3.80, -3.40, -2.60, -1.94, -0.39, 0.60]*1e-6;
amps = [0.087 0.693 0.128 0.004 0.039 0.048];
fcs = -gamma*B0 * sigmafreq;
lpf = 3.4e-3 * gamma*B0/(2*pi); % Low Pass Filter

% IDEAL
Isz = [size(Sn,1) size(Sn,2)];
szt = size(tn,1);
warning off

% Matrix A
A = zeros(szt,2);
e = sum(amps.*exp(-1i*fcs.*tn),2);
for i = 1:szt
    A(i,:) = [1  e(i)];
end

% Inverse of A
Ainv = (A'*A)\A';

% IDEAL, Water-Fat separation

Im_W = zeros(Isz);
Im_F = zeros(Isz);
Im_Psi = zeros(Isz);
Im_R2 = zeros(Isz);
Im_T2 = zeros(Isz);

for xx = 1:Isz(1)
    for yy = 1:Isz(2)

        Snn = squeeze(Sn(xx,yy,:)); % Signal
        Ps = 0; % Initial Phase
        DeltaPsiR = 1;
        DeltaPsiI = 1;
        count = 0;

        % Stop condition
        while (abs(DeltaPsiR) >= 1 || abs(DeltaPsiI) >= 1) && count < 1000
            
            % Matrix P multiplication
            SnP = zeros(size(Snn));
            for i = 1:szt
                SnP(i) = Snn(i)*exp(-1i*pi*2*Ps*tn(i));
            end
            
            S = SnP(:);
            Rho = Ainv * S;
            g = (Rho(1) + Rho(2).*e) * 1i*2*pi.*tn;
            
            % Matrix B
            B = zeros(size(A) + [0, 1]);
            B(:, 2:end) = A;
            B(:,1) = g;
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
        SnP = zeros(size(Snn));
        for i = 1:szt
            SnP(i) = Snn(i)*exp(-1i*pi*2*Ps*tn(i));
        end

        S = SnP(:);
        Rho = Ainv * S;
        
        Im_W(xx,yy) = Rho(1);
        Im_F(xx,yy) = Rho(2);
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
Mw = Im_W;
Mf = Im_F;

% Field Map and T2*
Phi = Im_Psi;
T2 = Im_T2;

ID.Mw = Mw;
ID.Mf = Mf;
ID.Phi = Phi;
ID.T2 = T2;

mtime(toc);
end


% >---------------------------------------------------------------------< %