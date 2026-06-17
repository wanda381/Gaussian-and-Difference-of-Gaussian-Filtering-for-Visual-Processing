# Gaussian-and-Difference-of-Gaussian-Filtering-for-Visual-Processing
Applied Gaussian and DoG filters to model retinal processing and edge detection, demonstrating biologically inspired multi-scale visual feature extraction in images.

Human Retina with two type of ganglion cells: ON-center and OFF-center(Kolb, 2003)
<img width="692" height="728" alt="image" src="https://github.com/user-attachments/assets/ee113b25-a4a7-491c-b81e-5a198c6f4a0a" />


The function for Gaussian Filter is given by:

function G = gaussianfilter(sigma,x,y)

    [X,Y] = meshgrid(x,y)
    
    G = exp(-(X.^2 + Y.^2)./(2*sigma^2))/(2*pi*sigma.^2);
    
end




The function for Difference in Gaussian is given below:

function diffGaus = DoG(sigma1,sigma2,x,y)

    [X,Y] = meshgrid(x,y);
    
    G1 = exp(-(X.^2 + Y.^2)./(2*sigma1^2))/(2*pi*sigma1.^2);
    
    G2 = exp(-(X.^2 + Y.^2)./(2*sigma2^2))/(2*pi*sigma2.^2);
    
    diffGaus = G1 - G2;
    
end 
