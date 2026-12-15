function varargout = training(varargin)
% TRAINING Application M-file for training.fig
%    FIG = TRAINING launch training GUI.
%    TRAINING('callback_name', ...) invoke the named callback.

% Last Modified by GUIDE v2.0 26-Mar-2002 20:29:48

if nargin == 0  % LAUNCH GUI

	fig = openfig(mfilename,'reuse');

	% Generate a structure of handles to pass to callbacks, and store it. 
	handles = guihandles(fig);
	guidata(fig, handles);

	if nargout > 0
		varargout{1} = fig;
	end

elseif ischar(varargin{1}) % INVOKE NAMED SUBFUNCTION OR CALLBACK

	try
		[varargout{1:nargout}] = feval(varargin{:}); % FEVAL switchyard
	catch
		disp(lasterr);
	end

end


%| ABOUT CALLBACKS:
%| GUIDE automatically appends subfunction prototypes to this file, and 
%| sets objects' callback properties to call them through the FEVAL 
%| switchyard above. This comment describes that mechanism.
%|
%| Each callback subfunction declaration has the following form:
%| <SUBFUNCTION_NAME>(H, EVENTDATA, HANDLES, VARARGIN)
%|
%| The subfunction name is composed using the object's Tag and the 
%| callback type separated by '_', e.g. 'slider2_Callback',
%| 'figure1_CloseRequestFcn', 'axis1_ButtondownFcn'.
%|
%| H is the callback object's handle (obtained using GCBO).
%|
%| EVENTDATA is empty, but reserved for future use.
%|
%| HANDLES is a structure containing handles of components in GUI using
%| tags as fieldnames, e.g. handles.figure1, handles.slider2. This
%| structure is created at GUI startup using GUIHANDLES and stored in
%| the figure's application data using GUIDATA. A copy of the structure
%| is passed to each callback.  You can store additional information in
%| this structure at GUI startup, and you can change the structure
%| during callbacks.  Call guidata(h, handles) after changing your
%| copy to replace the stored original so that subsequent callbacks see
%| the updates. Type "help guihandles" and "help guidata" for more
%| information.
%|
%| VARARGIN contains any extra arguments you have passed to the
%| callback. Specify the extra arguments by editing the callback
%| property in the inspector. By default, GUIDE sets the property to:
%| <MFILENAME>('<SUBFUNCTION_NAME>', gcbo, [], guidata(gcbo))
%| Add any extra arguments after the last argument, before the final
%| closing parenthesis.



% --------------------------------------------------------------------
function varargout = edit1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit1.
z='';
temp=eval(get(handles.edit1,'String'));
for i=1:1:temp(size(temp,2)) z=sprintf('%s%d|',z,i); end
z=z(1:length(z)-1);
set(handles.popupmenu1,'String',z);
guidata(gcbo,handles);

%--Rewrite structure of Newural Network
set(handles.edit4,'String','Drawing Structure of Newral Network - Please Wait!!!');
drawnow;
Stru_Neur = str2num(get(handles.edit1,'String'));
axes(handles.axes1);
dr_nn([50 Stru_Neur]);
set(handles.edit4,'String','Redrawing Structure of Newral Network Complete...');
drawnow;


% --------------------------------------------------------------------
function varargout = edit2_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit2.
disp('edit2 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = edit3_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit3.
disp('edit3 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = edit4_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit4.
disp('edit4 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = slider1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.slider1.
set(handles.slider1,'Value',round(get(handles.slider1,'Value')));
axes(handles.axes2);
plot(1:10000,handles.muzon(:,get(handles.slider1,'Value')));
grid on;
set(handles.edit6,'String',sprintf('%d of %d',get(handles.slider1,'Value'),size(handles.muzon,2)));
set(handles.popupmenu1,'Value',handles.output(get(handles.slider1,'Value')));


% --------------------------------------------------------------------
function varargout = pushbutton4_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton4.
set(handles.edit4,'String','Loading ...');
drawnow;
load('muzon');
[m_row,m_column]=size(muzon);
handles.muzon=muzon;
handles.output=output;
clear output;
handles.i=m_column;
%handles.output(1:handles.i)=1;
z='';
temp=eval(get(handles.edit1,'String'));
for i=1:1:temp(size(temp,2)) z=sprintf('%s%d|',z,i); end
z=z(1:length(z)-1);
set(handles.popupmenu1,'String',z);
guidata(gcbo,handles);
clear muzon;

set(handles.slider1,'Enable','on');
set(handles.popupmenu1,'Enable','on');
set(handles.pushbutton5,'Enable','on','ForegroundColor',[0 0 0]);
set(handles.pushbutton9,'Enable','on','ForegroundColor',[0 0 0]);

set(handles.slider1,'Value',1);    
set(handles.slider1,'Max',handles.i);
set(handles.slider1,'Min',1);
set(handles.slider1,'SliderStep',[1/(handles.i-1) 1/(handles.i-1)]);
set(handles.edit6,'String',sprintf('%d of %d',get(handles.slider1,'Value'),size(handles.muzon,2)));
axes(handles.axes2);
plot(handles.muzon(:,1))
guidata(gcbo,handles);
set(handles.edit4,'String','Loading Complete');
drawnow;


% --------------------------------------------------------------------
function varargout = pushbutton5_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton5.
set(handles.edit4,'String','Proces of Training Newral Network - Please Wait!!!');
drawnow;
Stru_Neur = str2num(get(handles.edit1,'String'));
Stru_Biases = eval(get(handles.edit7,'String'));
Train_func = get(handles.edit8,'String');
Train_Epoch = str2num(get(handles.edit2,'String'));
Train_Accuracy = str2num(get(handles.edit3,'String'));


net = newff(minmax(handles.muzon),Stru_Neur,Stru_Biases,Train_func);
net.LW{2,1} = net.LW{2,1}*0.001;
net.b{2} = net.b{2}*0.01;

%pause % Strike any key to train the network...
%    TRAINING THE NETWORK WITHOUT NOISE
%    ==================================

net.performFcn = 'sse';        % Sum-Squared Error performance function
net.trainParam.goal = Train_Accuracy;     % Sum-squared error goal.
net.trainParam.show = 5;      % Frequency of progress displays (in epochs).
net.trainParam.epochs = Train_Epoch;  % Maximum number of epochs to train.
net.trainParam.mc = 0.95;      % Momentum constant.

for i=1:size(handles.muzon,2)
    for j=1:Stru_Neur(size(Stru_Neur,2))
        if handles.output(i)==j
            T(i,j)=1;
        else
            T(i,j)=0;
        end
    end
end

T=T'

axes(handles.axes1);
[net,tr] = train(net,handles.muzon,T);
set(handles.edit4,'String','Training Complete...');
drawnow;
axes(handles.axes1);
semilogy(tr.epoch,tr.perf)
handles.tr=tr;
guidata(gcbo,handles);

set(handles.pushbutton6,'Enable','on','ForegroundColor',[0 0 0]);
set(handles.pushbutton11,'Enable','on','ForegroundColor',[0 0 0]);
save net net Stru_Neur

% --------------------------------------------------------------------
function varargout = pushbutton6_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton6.
output=handles.output;
muzon=handles.muzon;
save muzon muzon output;


% --------------------------------------------------------------------
function varargout = pushbutton7_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton7.
disp('pushbutton7 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = edit5_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit5.
disp('edit5 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = pushbutton8_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton8.

set(handles.edit4,'String','Drawing Structure of Newral Network - Please Wait!!!');
drawnow;
Stru_Neur = str2num(get(handles.edit1,'String'));
axes(handles.axes1);
dr_nn([50 Stru_Neur]);
set(handles.edit4,'String','Drawing Structure of Newral Network Complete...');
drawnow;


% --------------------------------------------------------------------
function varargout = edit6_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit6.
disp('edit6 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = pushbutton9_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton9.
soundsc(handles.muzon(:,get(handles.slider1,'Value')),11025);



% --------------------------------------------------------------------
function varargout = popupmenu1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.popupmenu1.
handles.output(get(handles.slider1,'Value'))=get(handles.popupmenu1,'Value');
guidata(gcbo,handles);


% --------------------------------------------------------------------
function varargout = pushbutton11_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton11.
set(handles.edit4,'String','Training Error');
drawnow;
axes(handles.axes1);
semilogy(handles.tr.perf)


% --------------------------------------------------------------------
function varargout = pushbutton3_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton3.
closereq