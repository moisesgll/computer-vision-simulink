v = VideoReader('C3_gallardo_640.mp4');
v.CurrentTime = 6;
I = readFrame(v);
hsv = rgb2hsv(I);
m = createMask(I);           
h = hsv(:,:,1);
disp([min(h(m)) median(h(m)) max(h(m))])
figure; histogram(h(m), 50); title('Tono (H) de los píxeles del objeto')

hsv = rgb2hsv(imgaussfilt(I,1.5));
m = hsv(:,:,1)>=0.42 & hsv(:,:,1)<=0.58 & hsv(:,:,2)>=0.375 & hsv(:,:,3)>=0.359;
S = hsv(:,:,2); V = hsv(:,:,3);
disp('S del objeto [mín mediana máx]'); disp([min(S(m)) median(S(m)) max(S(m))])
disp('V del objeto [mín mediana máx]');  disp([min(V(m)) median(V(m)) max(V(m))])
