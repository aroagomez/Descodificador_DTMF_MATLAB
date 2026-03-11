function gennumwav(strTel,nombre)
% strTel: cadena de caracteres conteniendo los digitos del número de teléfono
fs=8000;
s=gendtmf(strTel);
soundsc(s, fs)
audiowrite(nombre,s,fs);