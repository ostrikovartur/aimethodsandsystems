function varargout = enterence(varargin)
% ENTERENCE Application M-file for enterence.fig
%    FIG = ENTERENCE launch enterence GUI.
%    ENTERENCE('callback_name', ...) invoke the named callback.

% Last Modified by GUIDE v2.0 22-Aug-2001 13:29:40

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
function varargout = pushbutton1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton1.
axes(handles.axes2);
    ai = analoginput('winsound');
    addchannel(ai,1);
    set(ai,'SampleRate',11025);
    set(ai,'SamplesPerTrigger',10000);
    start(ai);
    data = getdata(ai);

    i=2;
    out=0;
    while out~=1
        if data(i,1)>0.1
            temp(:,1)=data(1:i-1,1);
            data(1:size(data,1)-i+1)=data(i:size(data,1),1);
            data(size(data,1)-i+2:size(data,1),1)=temp;
            out=1;
        else
            i=i+1;            
            if i>size(data,1)
                out=1;
            end
        end        
    end

    plot(data);
    grid on;
    soundsc(data,11025);

    set(handles.pushbutton2,'Enable','on');
    set(handles.pushbutton4,'Enable','on');
    
    handles.data=data;
    guidata(gcbo,handles);

% --------------------------------------------------------------------
function varargout = pushbutton2_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton2.
load net;
OUT=sim(net,handles.data)
set(handles.text1,'String',sprintf('Results are the following = [%s]',num2str(OUT')));
axes(handles.axes2);
dr_nn([50 Stru_Neur], OUT);

% --------------------------------------------------------------------
function varargout = pushbutton3_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton3.
disp('pushbutton3 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = pushbutton4_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton4.
axes(handles.axes2);
plot(handles.data);
grid on;
soundsc(handles.data,11025);
    