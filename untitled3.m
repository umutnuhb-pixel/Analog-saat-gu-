figure('Color','k','MenuBar','none','ToolBar','none');
axis equal off
xlim([-1.2 1.2])
ylim([-1.2 1.2])
hold on

theta = linspace(0,2*pi,360);
plot(cos(theta), sin(theta), 'w', 'LineWidth', 2)

for i = 1:12
    a = pi/2 - i*2*pi/12;
    text(0.85*cos(a),0.85*sin(a),num2str(i), ...
        'Color','w','FontSize',14,'HorizontalAlignment','center','FontWeight','bold')
end

hHand = plot([0 0],[0 0],'w','LineWidth',5);
mHand = plot([0 0],[0 0],'c','LineWidth',3);
sHand = plot([0 0],[0 0],'r','LineWidth',1.5);

while ishandle(hHand)
    t = datetime('now');
    sec = second(t);
    min = minute(t) + sec/60;
    hr = hour(t) + min/60;

    angS = pi/2 - sec*2*pi/60;
    angM = pi/2 - min*2*pi/60;
    angH = pi/2 - hr*2*pi/12;

    set(sHand,'XData',[0 0.95*cos(angS)],'YData',[0 0.95*sin(angS)])
    set(mHand,'XData',[0 0.75*cos(angM)],'YData',[0 0.75*sin(angM)])
    set(hHand,'XData',[0 0.55*cos(angH)],'YData',[0 0.55*sin(angH)])

    drawnow
    pause(0.05)
end
