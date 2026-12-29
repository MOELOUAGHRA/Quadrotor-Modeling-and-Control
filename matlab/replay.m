function replay(t, reference, actual)
% Replay N-by-3 position arrays in metres at the timestamps of a Simulink log.
t = t(:);
assert(numel(t) > 1 && all(isfinite(t)) && all(diff(t)>0));
assert(isequal(size(reference),[numel(t),3]) && isequal(size(actual),size(reference)));
assert(all(isfinite([reference(:);actual(:)])));
figure('Color','w');
plot3(reference(:,1),reference(:,2),reference(:,3),'--','Color',[.3 .4 .5]);
hold on
line = animatedline('Color',[0 .5 .8],'LineWidth',1.7);
point = plot3(actual(1,1),actual(1,2),actual(1,3),'o','MarkerFaceColor',[0 .5 .8]);
axis equal; grid on; view(37,24)
xyz = [reference;actual];
bounds = [min(xyz)-0.1; max(xyz)+0.1];
axis(bounds(:).')
xlabel('x (m)'); ylabel('y (m)'); zlabel('z (m)')
legend('Reference','Simulated path','Current position','Location','best')
timer = tic;
for k=1:numel(t)
    if ~isgraphics(point), break; end
    pause(max(0, t(k)-t(1)-toc(timer)));
    addpoints(line,actual(k,1),actual(k,2),actual(k,3));
    set(point,'XData',actual(k,1),'YData',actual(k,2),'ZData',actual(k,3));
    drawnow limitrate
end
drawnow
end
