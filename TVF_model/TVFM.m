
% %% TVF formation 时变编队
% h=[];
% 
% N1=3;
% 
% cx=1;cy=1;
% alp=atan(cy/cx);
% 
% t=10;a=0.1;b=0.1; %a=b时为圆形环绕
% w=0.08; %跟随无人机绕虚拟领航者的旋转速率
% 
% ah=[0 0 1 0;0 0 0 1;
%     w^2 0 0 -2*a*w/b;
%     0 w^2 2*b*w/a 0];
% 
% dcm=[cos(alp) -sin(alp);
%     sin(alp) cos(alp)];  %% rate metrix
% invdcm=[cos(alp) sin(alp);
%     -sin(alp)  cos(alp)];
% DCM=blkdiag(dcm,dcm);
% IDCM=blkdiag(invdcm,invdcm);
% 
% Ah=DCM*ah*IDCM;
% 
% for i=1:3
%    h(i,1)=a*t*cos(w*t+(i-1)*2*pi/N1); 
%    h(i,2)=b*t*sin(w*t+(i-1)*2*pi/N1);
%    h(i,3)=a*cos(w*t+(i-1)*2*pi/N1)-a*t*w*sin(w*t+(i-1)*2*pi/N1); 
%    h(i,4)=b*sin(w*t+(i-1)*2*pi/N1)+b*t*w*cos(w*t+(i-1)*2*pi/N1);
% end
% 
% 
% hh0=DCM*h';
% h0=hh0(:)';
% 
% nh=length(Ah);
% Bh=zeros(nh,1);
% Ch=[1 0 0 0]; 
% Dh=zeros(nh,1);
% 
% Aht=blkdiag(Ah,Ah,Ah);
% Bht=blkdiag(Bh,Bh,Bh);
% Cht=blkdiag(Ch,Ch,Ch);
% Dht=blkdiag(Dh,Dh,Dh);
% 
% ChI=eye(length(Aht));
% 
% ChY=[0 1 0 0]; 
% ChYt=blkdiag(ChY,ChY,ChY);



%% TVF formation
h=[];

N1=3;

cx=1;cy=1;
alp=atan(cy/cx);

t=20;  % 和初始半径有关
a=0.1;b=0.1;   %a=b时为圆形环绕
w=0.08;           %跟随无人机绕虚拟领航者的旋转速率

ah=[0 0 1 0;0 0 0 1;
    w^2 0 0 -2*a*w/b;
    0 w^2 2*b*w/a 0];

dcm=[cos(alp) -sin(alp);
    sin(alp) cos(alp)];  %% rate metrix
invdcm=[cos(alp) sin(alp);
    -sin(alp)  cos(alp)];
DCM=blkdiag(dcm,dcm);
IDCM=blkdiag(invdcm,invdcm);

Ah=DCM*ah*IDCM;

for i=1:3
   h(i,1)=a*t*cos(w*t+(i-1)*2*pi/N1); 
   h(i,2)=b*t*sin(w*t+(i-1)*2*pi/N1);
   h(i,3)=a*cos(w*t+(i-1)*2*pi/N1)-a*t*w*sin(w*t+(i-1)*2*pi/N1); 
   h(i,4)=b*sin(w*t+(i-1)*2*pi/N1)+b*t*w*cos(w*t+(i-1)*2*pi/N1);
end


hh0=DCM*h';
h0=hh0(:)';
 
nh=length(Ah);
Bh=zeros(nh,1);
Ch=[1 0 0 0]; 
Dh=zeros(nh,1);

Aht=blkdiag(Ah,Ah,Ah);
Bht=blkdiag(Bh,Bh,Bh);
Cht=blkdiag(Ch,Ch,Ch);
Dht=blkdiag(Dh,Dh,Dh);

ChI=eye(length(Aht));

ChY=[0 1 0 0]; 
ChYt=blkdiag(ChY,ChY,ChY);
