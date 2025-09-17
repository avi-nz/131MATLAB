tinyImage(:,:,1)=[100 200;101 201]; % create red layer
tinyImage(:,:,2)=[0 0;0 0]; % create green layer
tinyImage(:,:,3)=[255 255;255 255]; % create blue layer
lsb = ExtractImageLSB(tinyImage)