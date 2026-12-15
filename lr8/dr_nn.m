%   File Name      : drawrnn3.m
%   Purpose        : Drawing the RNN structure and connections 
%   Author         : Hossam E. Mostafa Abdelbaki, School of Computer Science, 
%                    University of Centeral Florida (UCF). 
%   Release        : ver. 1.0.
%   Date           : October 1998.
%
%       RNNSIM is a software program available to the user without any 
%   license or royalty fees. Permission is hereby granted to use, copy, 
%   modify, and distribute this software for any purpose. The Author 
%   and UCF give no warranty, express, implied, or statuary for the 
%   software including, without limitation, waranty of merchantibility 
%   and warranty of fitness for a particular purpose. The software 
%   provided hereunder is on an "as is"  basis, and the Author and the 
%   UCF has no obligation to provide maintenance, support, updates, 
%   enhancements, or modifications. 
%
%       RNNSIM  is available for any platform (UNIX, PCWIN, MACHITOCH). 
%   It runs under MATLAB ver. 5.0 or highrer. 
%
%       User feedback, bugs, or software and manual suggestions can 
%   be sent via electronic mail to :   ahossam@cs.ucf.edu

function drawnn3(N, OUT)

MaxNum = max(N);
cla
plot(0,0);
axis( [-0.2 size(N,2) 0.5 (MaxNum + 0.5)]);
%axis('off');

hold on
for i=1:size(N,2)
  for j=1:N(i),
       node(i-1,(MaxNum/(N(i)+1))*j, .1, 'blue');
       if and(i==size(N,2),nargin==2)
           text(i-0.7, (MaxNum/(N(i)+1))*j, sprintf('%f', OUT(j)));
       end
  end
end

for i=1:size(N,2)-1,
   for z=1:N(i)
	   for j=1:N(i+1),
   	      plot([i-1 i],[(MaxNum/(N(i)+1))*z (MaxNum/(N(i+1)+1))*j],'red');
      end;
   end      
end

hold off


function node(x0,y0,r,c)
%plot a filled circle
%node(x,y,r,c)
%x :x coordinate of the node
%y :y coordinate of the node
%r :radius of the node
%c :color  of the node

delt = 2*pi/60;
t = 0:delt:2*pi;
x=r*cos(t)+x0;  y = r*sin(t)+y0;
fill(x,y,c);

