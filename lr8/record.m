function varargout = record(varargin)
% RECORD Application M-file for record.fig
%    FIG = RECORD launch record GUI.
%    RECORD('callback_name', ...) invoke the named callback.

% Last Modified by GUIDE v2.0 02-Aug-2001 21:32:39

if nargin == 0  % LAUNCH GUI

	fig = openfig(mfilename,'reuse');

	% Generate a structure of handles to pass to callbacks, and store it. 
	handles = guihandles(fig);
    handles.muzon(1:10000,1)=0;
    handles.i=0;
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
axes(handles.axes1);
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
    %soundsc(data,11025);
    grid on;

handles.i=handles.i+1;
handles.muzon(:,handles.i)=data;

set(handles.slider1,'Value',handles.i);
if handles.i>1
    set(handles.slider1,'Enable','on');
    set(handles.slider1,'Max',handles.i);
    set(handles.slider1,'Min',1);
    set(handles.slider1,'SliderStep',[1/(handles.i-1) 1/(handles.i-1)]);
else
    set(handles.slider1,'SliderStep',[1 1]);
end

set(handles.edit1,'String',sprintf('%d of %d',get(handles.slider1,'Value'),size(handles.muzon,2)));

guidata(gcbo,handles);

% --------------------------------------------------------------------
function varargout = pushbutton2_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton2.
soundsc(handles.muzon(:,get(handles.slider1,'Value')),11025);
%guidata(gcbo,handles);


% --------------------------------------------------------------------
function varargout = slider1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.slider1.
set(handles.slider1,'Value',round(get(handles.slider1,'Value')));
axes(handles.axes1);
plot(1:10000,handles.muzon(:,get(handles.slider1,'Value')));
grid on;
set(handles.edit1,'String',sprintf('%d of %d',get(handles.slider1,'Value'),size(handles.muzon,2)));


% --------------------------------------------------------------------
function varargout = edit1_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.edit1.
disp('edit1 Callback not implemented yet.')


% --------------------------------------------------------------------
function varargout = pushbutton4_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton4.
handles.i=handles.i-1;
handles.muzon(:,get(handles.slider1,'Value'))=[];
if get(handles.slider1,'Value')==handles.i+1
    set(handles.slider1,'Value',handles.i);    
end
set(handles.slider1,'Max',handles.i);
if handles.i>1
    set(handles.slider1,'Enable','on');
    set(handles.slider1,'Max',handles.i);
    set(handles.slider1,'Min',1);
    set(handles.slider1,'SliderStep',[1/(handles.i-1) 1/(handles.i-1)]);
else
    set(handles.slider1,'Enable','off');
end

set(handles.edit1,'String',sprintf('%d of %d',get(handles.slider1,'Value'),size(handles.muzon,2)));
guidata(gcbo,handles);

axes(handles.axes1);
plot(handles.muzon(:,get(handles.slider1,'Value')));
grid on;

% --------------------------------------------------------------------
function varargout = pushbutton3_Callback(h, eventdata, handles, varargin)
% Stub for Callback of the uicontrol handles.pushbutton3.
muzon=handles.muzon;
output(1:size(muzon,2))=1;
save 'muzon' muzon output;
clear muzon output;
closereq;