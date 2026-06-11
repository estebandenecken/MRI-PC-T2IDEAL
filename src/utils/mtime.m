% >---------------------------------------------------------------------< %
% MATLAB Console Time
% Esteban Denecken C.
% >---------------------------------------------------------------------< %

function mtime(t)
day = string(datetime('now','Format','yyyy-MM-dd HH:mm:ss'));
h = floor(t/3600);
m = floor(t/60 - 60*h);
s = floor(t - 60*m - 3600*h);
sts = string(s);
if s < 10; sts = '0'+string(s); end
if h > 0
    stm = string(m);
    if m < 10; stm = '0'+string(m); end
    logt = 't = '+string(h)+':'+stm+':'+sts;
else
    logt = 't = '+string(m)+':'+sts;
end
fprintf(day+'  '+logt+ '\n');
end


% >---------------------------------------------------------------------< %
