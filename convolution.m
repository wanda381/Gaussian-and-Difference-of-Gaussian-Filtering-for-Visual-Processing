leopard = imread("tiger.png"); 
face = imread("face.png");
tiger = imread("tiger.png");

leopard = double(leopard)*0.02; %multiplies the image by value
imshow(leopard); %display
imagesc(leopard); %contrast
%colorbar;
imshow(tiger);
imagesc(tiger);
A= mat2gray(tiger); %convert to gray scale
imshow(A)

%Gaussian filter
sigma=5;
[X,Y] = meshgrid(-5:5,-5:5);
G = exp(-(X.^2 + Y.^2)./2/sigma^2)/2*pi*sigma.^2;
imshow(G, [])    

%Gaussian Filter
function G = gaussianfilter(sigma,sizeFilter)
    [X,Y] = meshgrid(-sizeFilter:sizeFilter,-sizeFilter:sizeFilter);
    G = exp(-(X.^2 + Y.^2)./2/sigma^2)/2/pi/sigma.^2;
end 

function G = DoG(sigma1,sigma2,sizeFilter)
    [X,Y] = meshgrid(-sizeFilter:sizeFilter,-sizeFilter,sizeFilter);
    G1 = exp(-(X.^2 + Y.^2)./2/sigma^2)/2/pi/sigma^2;
    G2 = exp(-(X.^2 + Y.^2)./2/sigma^2)/2/pi/sigma^2;
    G = G1 + G2;
end 