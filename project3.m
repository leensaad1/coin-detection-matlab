%Leen Alobaidi 443201010

img = imread('coins.png');
figure; imshow(img); title('Original Image');

if size(img,3)==3
    img = rgb2gray(img); 
    disp('Converted to grayscale.');
else
    disp('Already grayscale image.');
end
% just to ensure that it is grey scale image  

%threshold
T = graythresh(img);
binaryCoins = imbinarize(img, T);  
figure; imshow(binaryCoins); title('Binary Image');

filledCoins = imfill(binaryCoins, 'holes');
figure; imshow(filledCoins); title('Filled Coins');

%counting coins
connected_component = bwconncomp(filledCoins);
countCoins = connected_component.NumObjects;

disp(['Total number of coins = ', num2str(countCoins)]);
%title(['Total coins = ' num2str(countCoins)]);

%each coin will have a label
labeledCoins = bwlabel(filledCoins);

stats = regionprops(labeledCoins, 'EquivDiameter', 'Centroid');
diameters = [stats.EquivDiameter]; 
centers = vertcat(stats.Centroid);

%for histogram
figure;
histogram(diameters, 10);
xlabel('EquivDiameter (pixels)');
ylabel('Number of coins');
title('Histogram of Coin Diameters');

%choose threshold from histogram
threshold = 55;

%classification to tell difference: small or large
large = diameters >= threshold;
small = diameters <  threshold;

numLarge = sum(large);
numSmall = sum(small);

fprintf('Small coins: %d\n', numSmall);
fprintf('Large coins: %d\n', numLarge);

