clc;
clear all;
echo off;
%============= ¬в≥д матриць вход≥в та ц≥лей ≥з файл≥в ===========
Out_proc=0;
while Out_proc<1
	clear all;
	F = input(' Enter the predicted function F(x) [sin(x)]: ','s');
	if isempty(F) F='sin(x)'; end;
	range = input(' Enter the range of the function [0:0.4:4]: ');
	if isempty(range) range=0:0.1:10; end;
	Z=input('Number of obraz or Windows size [5]');
	if isempty(Z) Z = 5; end;
	eg = input(' Enter sum-squared error goal [0.0001]: ');
	if isempty(eg)	eg = 0.0001; end;

	for i=1:length(range)
	   x=range(i);
	   P(i) = eval(F);
	end

	disp(' ...forming the learning matrix... please wait...');
	for i=1:(length(P)-Z) in_m(i,:)=P(i:i+Z-1); end;
	target_m=P(Z+1:length(P))';
	q=size(in_m);
	Obraz_n=q(1);
	inp = input(' Do You want to create file with values of predicted function? (Enter) - No, (0) - Yes ');
	if not(isempty(inp))
	    disp('      ');
	    fn1 = input(' Enter filename of input[in2.txt]: ', 's');
	    if isempty(fn1) fn1 = 'in2.txt'; end;
	    fn2 = input(' Enter filename of Out [out2.txt]: ', 's');
	    if isempty(fn2) fn2 = 'out2.txt'; end;
	    fid1 = fopen(fn1, 'w');
	    fid2 = fopen(fn2, 'w');
	    rozmir=size(in_m)
	    for i=1:rozmir(1) 
	       for j=1:rozmir(2)
	          fprintf(fid1, '%10.8f\t', in_m(i,j)); 
	       end;
	       fprintf(fid1, '\n'); 
	       fprintf(fid2, '%10.8f\n', target_m(i)); 
	    end;
	    fclose(fid2);
	    fclose(fid1);
	end;

	%------------------------------------------------------------------
	input('Pres any key to display Input & Target matrixes');
	disp('Input matrix')
	disp(in_m)
	disp('Target matrix')
	disp(target_m)
	disp('Matrix is finished visualized!!!')
	input('Pres any key to continue!');
	
    %------------------NN design
    net1 = feedforwardnet([10],'trainlm');
net1=init(net1);
net1.layers{1}.transferFcn='purelin';
net1.layers{2}.transferFcn='purelin';
net1.performFcn = 'sse';        % Sum-Squared Error performance function
net1.trainParam.goal = 0;     % Sum-squared error goal.
net1.trainParam.show = 10;      % Frequency of progress displays (in epochs).
net1.trainParam.epochs = 4000;  % Maximum number of epochs to train.
%net.b{2} = net.b{2}*0.001;
%net.LW{2,1} = net.LW{2,1}*0.001;
net1=train(net1,in_m',target_m','showResources','yes');

%simulation=sim(net,in);
%figure; plot(out,'g'); hold on; grid on; plot(simulation,'r');
%figure; plot(out-round(simulation));


% 	[w1,b1,w2,b2,w3,b3] = initff(in_m',Z,'purelin',10,'purelin',1,'purelin');
% 	df = 25;          		% Frequency of progress displays (in epochs).
% 	me = 40000;     		% Maximum number of epochs to train.
% 	tp = [df me eg];		% Vector of training record.
% 	[w1,b1,w2,b2,w3,b3,ep,tr] = trainlm(w1,b1,'tansig',w2,b2,'tansig',w3,b3,'purelin',in_m',target_m',tp);
% 
% 	%------ Form and train neural network ------
% 	%net1=newff([min(in_m)' max(in_m)'],[5 10 1],{'tansig' 'tansig' 'purelin'});
% 	%net1.trainparam.show = 50;          		% Frequency of progress displays (in epochs).
% 	%net1.trainparam.epochs = 4000;     		% Maximum number of epochs to train.
% 	%net1.trainparam.goal = eg;
% 	%net1 = train(net1,in_m',target_m');


	disp('-------Now you can simulate a prediction -------');
	interval=input('Enter a prediction range [0:0.4:20]');
	if isempty(interval)
	   interval=[0:0.1:20];
	end;
	step=interval(2)-interval(1);
	for i=1:length(interval)
	   x=interval(i);
	   y_fun(i)=eval(F);
	end;
	for i=1:(length(y_fun)-Z) 
	   in_p(i,:)=y_fun(i:i+Z-1); 
	end;
	targ_p=y_fun(Z+1:length(y_fun));
	targ_p=targ_p';

	%OUT1 = sim(net1,in_p');
    OUT1=sim(net1,in_p');
	%OUT1 = simuff(in_p',w1,b1,'tansig',w2,b2,'tansig',w3,b3,'purelin');   
	
	plot([interval(1)+Z*step:step:interval(size(interval,2))],targ_p,'-o',[interval(1)+Z*step:step:interval(size(interval,2))],OUT1);
        
	k=input('Do you want quit a program? [No - Enter] [Yes - Any key]','s');
       	Out_proc=1;
        if isempty(k)
		Out_proc=0;
        end;
        clc;
end;