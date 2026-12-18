% VIDEO DE ENTRADA
vin = VideoReader('rep_gallardo.mp4.mp4');

% VIDEO DE SALIDA
vout = VideoWriter('REP_gallardo_640.mp4', 'MPEG-4');

% Mantener frecuencia original
vout.FrameRate = vin.FrameRate;

open(vout);

% Procesamiento de cada cuadro
while hasFrame(vin)
    f = readFrame(vin);

    % Redimensionar: alto x ancho
    f = imresize(f, [352 640]);

    writeVideo(vout, f);
end

close(vout);

% COMPROBAR RESULTADO
v = VideoReader('REP_gallardo_640.mp4');

disp([v.Width v.Height v.FrameRate v.Duration])

