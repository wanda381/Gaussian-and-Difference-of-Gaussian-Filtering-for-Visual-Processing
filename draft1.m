

clear
%% Task 1

%Parameters for calculating one Gausian
sigma = 30;%sigma 5,15,30
sizeFilter = 6*sigma;
x = -sizeFilter:sizeFilter;
y = -sizeFilter:sizeFilter;

%Load image and convert to gray scale
facegray = mat2gray(imread("face.png"));
imshow(facegray);

%Gaussian filter and convolution
G=gaussianfilter(sigma,x,y);

%Convolution
tic;
C=conv2(facegray,G,"same");
elapsedTime =toc;
disp(['Time taken for convolution: ',num2str(elapsedTime),' with Sigma: ',num2str(sigma)])

% Show convoluted image
%imshow(C,[]);
%title(['Convoluted image with Sigma: ',num2str(sigma)], 'FontSize', 10);

% Gaussian Filter plot
subplot(1,2,1);
imshow(G,[]);

subplot(1,2,2);
surf(G);

sgtitle("Gaussian Filter");
%Gaussian filter function
function G = gaussianfilter(sigma,x,y)
    [X,Y] = meshgrid(x,y)
    G = exp(-(X.^2 + Y.^2)./(2*sigma^2))/(2*pi*sigma.^2);
end

% Task 2
Parameters for calculating difference in Gaussian 
sigma1 =10 ; % 1,3,10
sigma2 =30 ; % 3,9,30

%Gaussian filter and convolution
diffGaus=DoG(sigma1,sigma2,x,y);

%Convolution
tic;
convDiffGaus=conv2(facegray,diffGaus,"same");
elapsedTime =toc;
disp(['Time taken for convolution: ',num2str(elapsedTime),' with Sigma1 : ',num2str(sigma1), ' and with Sigma2 : ',num2str(sigma2)])

% Show convoluted image
imshow(convDiffGaus,[]);
colorbar;
title(['Convoluted image with Sigma1 : ',num2str(sigma1), ' and with Sigma2 : ',num2str(sigma2)], 'FontSize', 8);

% DoG function
function diffGaus = DoG(sigma1,sigma2,x,y)
    [X,Y] = meshgrid(x,y);
    G1 = exp(-(X.^2 + Y.^2)./(2*sigma1^2))/(2*pi*sigma1.^2);
    G2 = exp(-(X.^2 + Y.^2)./(2*sigma2^2))/(2*pi*sigma2.^2);
    diffGaus = G1 - G2;
    % diffGaus = diffGaus - mean(diffGaus(:)); %normalisation
    % diffGaus = diffGaus / norm(diffGaus(:));
end 

