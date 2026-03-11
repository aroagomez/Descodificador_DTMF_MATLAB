function num=decdtmiir(file)

file="numero.wav";
%lectura fichero numeros
[s fs]=audioread(file);
soundsc(s, fs)

%generacion filtros de paso de banda (+/- 1.5%) centradas en las 7 frecuencias
f = [697 770 852 941 1209 1336 1477]/fs;
ordfilt = 4; 
for i=1:7
   [B(i,:) A(i,:)] = butter(    );
   [H(:,i) w] = freqz(B(i,:), A(i,:));
end
figure, plot(w/2/pi*fs,abs(H)), axis([0 1700 0 1]);title('filtros paso-banda centradas en las 7 frecuencias (+/- 1.5%) ');

 echo on, pause, echo off;

 %inicializaciones
nW = .03*fs;
ind = 1:nW;
num = [];
digant = '';
umbral = 0.1; 
zi = zeros(ordfilt*2, 7); 
figure

%inicio del proceso:
% 1. dividir señal en segmentos de 30 ms y para cada uno:

% 2. aplicar los siete filtros (el estado final de cada filtro  y utilizarlo como condición inicial para el siguiente segmento)
%   [Y,Zf] = filter(B,A,X,Zi) 
%
% 3. calcular la energía media de la salida y comprobar que supera un cierto umbral.
%   mean(yi.^2) > umbral
%   decidir asi si contiene esa frecuencia o no.
% 
% 4. analizando los 7 valores lógicos obtenidos, decidir si hay tecla pulsada y cuál,
%   y comprobar si acaba de pulsarse o ya estaba pulsada en el segmento anterior
%   (por cada pulsación habrá más de un segmento con el código correspondiente).




