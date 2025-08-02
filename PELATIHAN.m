clc; clear; close all; warning off all;

%%%jagung ayam
%membaca file citra
nama_folder = 'data latih/jagung ayam';
nama_file = dir(fullfile(nama_folder,'*.jpg'));
jumlah_file = numel(nama_file);

%menginisialisasi variabel ciri_ayam dan target_ayam
ciri_ayam = zeros(jumlah_file,3);
target_ayam = cell(jumlah_file,1);

% melakukan pengolahan citra terhadap seluruh file
for n = 1:jumlah_file
    %membaca file citra rgb
    Img = im2double(imread(fullfile(nama_folder,nama_file(n).name)));
    
    % mengkonversi citra rgb menjadi citra grayscale
    Img_gray = rgb2gray(Img);
   % figure,imshow(Img)
   % figure,imshow(Img_gray)
    
    %mengkonversi citra grayscale menjadi citra biner
    bw = imbinarize(Img_gray,.9);
   % figure,imshow(bw)
    
    %melakukan operasi komplemen
    bw = imcomplement(bw);
   % figure,imshow(bw)
    
    %melakukan operasi morfologi untuk menyempurnakan hasil segmentasi
    %1. filing holes
    bw = imfill(bw,'holes');
   % figure,imshow(bw)
    
    %2.area opening
    bw = bwareaopen(bw,100);
  %  figure,imshow(bw)
    
    %ekstraksi ciri warna rgb
    R = Img(:,:,1);
    G = Img(:,:,2);
    B = Img(:,:,3);
    R(~bw) = 0;
    G(~bw) = 0;
    B(~bw) = 0;
    RGB = cat(3,R,G,B);
   % figure, imshow(RGB)
    
    Red = sum(sum(R))/sum(sum(bw));
    Green = sum(sum(G))/sum(sum(bw));
    Blue = sum(sum(B))/sum(sum(bw));
    
    %mengisi variable ciri_ayam dengan ciri hasil ekstrasi 
    ciri_ayam(n,1) = Red;
    ciri_ayam(n,2) = Green;
    ciri_ayam(n,3) = Blue;
    
    %mengisi variabel target merah dengan nama kelas jagung ayam
    target_ayam{n} = 'jagung ayam';
end


%%%jagung hitam
%membaca file citra
nama_folder = 'data latih/jagung hitam';
nama_file = dir(fullfile(nama_folder,'*.jpg'));
jumlah_file = numel(nama_file);

%menginisialisasi variabel ciri_hitam dan target_hitam
ciri_hitam = zeros(jumlah_file,3);
target_hitam = cell(jumlah_file,1);

% melakukan pengolahan citra terhadap seluruh file
for n = 1:jumlah_file
    %membaca file citra rgb
    Img = im2double(imread(fullfile(nama_folder,nama_file(n).name)));
    
    % mengkonversi citra rgb menjadi citra grayscale
    Img_gray = rgb2gray(Img);
   % figure,imshow(Img)
   % figure,imshow(Img_gray)
    
    %mengkonversi citra grayscale menjadi citra biner
    bw = imbinarize(Img_gray,.9);
   % figure,imshow(bw)
    
    %melakukan operasi komplemen
    bw = imcomplement(bw);
   % figure,imshow(bw)
    
    %melakukan operasi morfologi untuk menyempurnakan hasil segmentasi
    %1. filing holes
    bw = imfill(bw,'holes');
   % figure,imshow(bw)
    
    %2.area opening
    bw = bwareaopen(bw,100);
  %  figure,imshow(bw)
    
    %ekstraksi ciri warna rgb
    R = Img(:,:,1);
    G = Img(:,:,2);
    B = Img(:,:,3);
    R(~bw) = 0;
    G(~bw) = 0;
    B(~bw) = 0;
    RGB = cat(3,R,G,B);
   % figure, imshow(RGB)
    
    Red = sum(sum(R))/sum(sum(bw));
    Green = sum(sum(G))/sum(sum(bw));
    Blue = sum(sum(B))/sum(sum(bw));
    
    %mengisi variable ciri_hitam dengan ciri hasil ekstrasi 
    ciri_hitam(n,1) = Red;
    ciri_hitam(n,2) = Green;
    ciri_hitam(n,3) = Blue;
    
    %mengisi variabel target merah dengan nama kelas jagung hitam
    target_hitam{n} = 'jagung hitam';
end


%%%jagung manis
%membaca file citra
nama_folder = 'data latih/jagung manis';
nama_file = dir(fullfile(nama_folder,'*.jpg'));
jumlah_file = numel(nama_file);

%menginisialisasi variabel ciri_manis dan target_manis
ciri_manis = zeros(jumlah_file,3);
target_manis = cell(jumlah_file,1);

% melakukan pengolahan citra terhadap seluruh file
for n = 1:jumlah_file
    %membaca file citra rgb
    Img = im2double(imread(fullfile(nama_folder,nama_file(n).name)));
    
    % mengkonversi citra rgb menjadi citra grayscale
    Img_gray = rgb2gray(Img);
   % figure,imshow(Img)
   % figure,imshow(Img_gray)
    
    %mengkonversi citra grayscale menjadi citra biner
    bw = imbinarize(Img_gray,.9);
   % figure,imshow(bw)
    
    %melakukan operasi komplemen
    bw = imcomplement(bw);
   % figure,imshow(bw)
    
    %melakukan operasi morfologi untuk menyempurnakan hasil segmentasi
    %1. filing holes
    bw = imfill(bw,'holes');
   % figure,imshow(bw)
    
    %2.area opening
    bw = bwareaopen(bw,100);
  %  figure,imshow(bw)
    
    %ekstraksi ciri warna rgb
    R = Img(:,:,1);
    G = Img(:,:,2);
    B = Img(:,:,3);
    R(~bw) = 0;
    G(~bw) = 0;
    B(~bw) = 0;
    RGB = cat(3,R,G,B);
   % figure, imshow(RGB)
    
    Red = sum(sum(R))/sum(sum(bw));
    Green = sum(sum(G))/sum(sum(bw));
    Blue = sum(sum(B))/sum(sum(bw));
    
    %mengisi variable ciri_manis dengan ciri hasil ekstrasi 
    ciri_manis(n,1) = Red;
    ciri_manis(n,2) = Green;
    ciri_manis(n,3) = Blue;
    
    %mengisi variabel target merah dengan nama kelas jagung manis
    target_manis{n} = 'jagung manis';
end


%%%jagung popcron
%membaca file citra
nama_folder = 'data latih/jagung popcron';
nama_file = dir(fullfile(nama_folder,'*.jpg'));
jumlah_file = numel(nama_file);

%menginisialisasi variabel ciri_popcron dan target_popcron
ciri_popcron = zeros(jumlah_file,3);
target_popcron = cell(jumlah_file,1);

% melakukan pengolahan citra terhadap seluruh file
for n = 1:jumlah_file
    %membaca file citra rgb
    Img = im2double(imread(fullfile(nama_folder,nama_file(n).name)));
    
    % mengkonversi citra rgb menjadi citra grayscale
    Img_gray = rgb2gray(Img);
   % figure,imshow(Img)
   % figure,imshow(Img_gray)
    
    %mengkonversi citra grayscale menjadi citra biner
    bw = imbinarize(Img_gray,.9);
   % figure,imshow(bw)
    
    %melakukan operasi komplemen
    bw = imcomplement(bw);
   % figure,imshow(bw)
    
    %melakukan operasi morfologi untuk menyempurnakan hasil segmentasi
    %1. filing holes
    bw = imfill(bw,'holes');
   % figure,imshow(bw)
    
    %2.area opening
    bw = bwareaopen(bw,100);
  %  figure,imshow(bw)
    
    %ekstraksi ciri warna rgb
    R = Img(:,:,1);
    G = Img(:,:,2);
    B = Img(:,:,3);
    R(~bw) = 0;
    G(~bw) = 0;
    B(~bw) = 0;
    RGB = cat(3,R,G,B);
   % figure, imshow(RGB)
    
    Red = sum(sum(R))/sum(sum(bw));
    Green = sum(sum(G))/sum(sum(bw));
    Blue = sum(sum(B))/sum(sum(bw));
    
    %mengisi variable ciri_popcron dengan ciri hasil ekstrasi 
    ciri_popcron(n,1) = Red;
    ciri_popcron(n,2) = Green;
    ciri_popcron(n,3) = Blue;
    
    %mengisi variabel target merah dengan nama kelas jagung popcron
    target_popcron{n} = 'jagung popcron';
end

%menyusun variabel ciri_latih dan target_latih
ciri_latih = [ciri_ayam;ciri_hitam;ciri_manis;ciri_popcron];
target_latih = [target_ayam;target_hitam;target_manis;target_popcron];

%melakukan pelatihan menggunakan algoritma k-nn
Mdl = fitcknn(ciri_latih,target_latih,'NumNeighbors',1);

%membaca kelas keluaran hasil pelatihan
hasil_latih = predict(Mdl,ciri_latih);

%menghitung akurasi pelatihan
jumlah_benar = 0;
jumlah_data = size(ciri_latih,1);
for k = 1:jumlah_data
    if isequal (hasil_latih{k},target_latih{k})
        jumlah_benar = jumlah_benar+1;
    end
end
akurasi_pelatihan = jumlah_benar/jumlah_data*100

%menyimpan vaariabel Mdl hasil pelatihan
save Mdl Mdl


