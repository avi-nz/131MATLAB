lsb(:,:,1)=[0 0 0 0; 1 1 1 1]; % create red LSB layer
lsb(:,:,2)=[0 0 1 1; 0 0 1 1]; % create green LSB layer
lsb(:,:,3)=[0 1 0 1; 0 1 0 1]; % create blue LSB layer
greyscale = LSB2GreyscaleImage(lsb)