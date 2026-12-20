%% Old figures for B2
figure;% This was the old simulation plots for y(t) and u(t)
subplot(2,1,1)
plot(t,x_hist([1 3],:))
title("Trajectory evolution over $T=" + t_end + "s$",Interpreter="latex");
legend("$s(t)$","$\phi(t)$")

subplot(2,1,2)
plot(t,x_hist([2 4],:))
title("Velocity evolution over $T=" + t_end + "s$",Interpreter="latex"); ylabel("Time (s)");
legend("$\dot s(t)$","$\dot\phi(t)$")

% These plots are similar to B3, I just thought it would be best to use
% these for B3 when looking at the physical system
figure;
subplot(1,2,1)
plot(t,e_hist)
title("Error $e(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)"); xlim([t_start,t_end]);

subplot(1,2,2)
plot(t,y_hist(2,:))
title("$\phi(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)"); xlim([t_start,t_end]);

figure;
title("Error $e(t)$ and $\phi(t)$ overlayed on reference $d_2$, $T=" + t_end + "s$",Interpreter="latex");
yyaxis right; plot(t,d_2,'-','Color',[0 0.6 0]); ylabel("$d_2$");
yyaxis left; plot([t_start t_end],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(t,e_hist,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(t,y_hist(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-1.5e-3 1.5e-3]; ax.YAxis(2).Limits = [-1.5 1.5];
legend("$e(t)$","$\phi(t)$","$d_2$",Interpreter="latex"); xlabel("Time (s)");

figure;
title("Error $e(t)$ and $\phi(t)$ overlayed on noise $d_1$, $T=" + t_end + "s$",Interpreter="latex");
yyaxis right; plot(t,d_1,'-','Color',[0 0.6 0]); ylabel("$d_1$");
yyaxis left; plot([t_start t_end],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(t,e_hist,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(t,y_hist(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-0.08 0.08]; ax.YAxis(2).Limits = [-0.6 0.6]; ax.YAxis(2).TickValues = [-0.6 -0.4 -0.2 0 0.2 0.4 0.6];
legend("$e(t)$","$\phi(t)$","$d_1$",Interpreter="latex"); xlabel("Time (s)");

%% Old figures for B3 (Unused)
figure;
subplot(2,1,1)
plot(tt,X([1 3],:))
title("Trajectory evolution over $T=" + t_end + "s$",Interpreter="latex");
legend("$s(t)$","$\phi(t)$")

subplot(2,1,2)
plot(tt,X([2 4],:))
title("Velocity evolution over $T=" + t_end + "s$",Interpreter="latex"); ylabel("Time (s)");
legend("$\dot s(t)$","$\dot\phi(t)$")

figure;
subplot(1,2,1)
plot(tt,E)
title("Error $e(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)"); xlim([t_start,t_end]);

subplot(1,2,2)
plot(tt,Y(2,:))
title("$\phi(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)"); xlim([t_start,t_end]);

figure;
title("Error $e(t)$ and $\phi(t)$ overlayed on reference $d_2$, $T=" + t_end + "s$",Interpreter="latex");
yyaxis right; plot(tt,d_2_mod,'-','Color',[0 0.6 0]); ylabel("$d_2$");
yyaxis left; plot([t_start t_end],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(tt,E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(tt,Y(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-1.5e-3 1.5e-3]; ax.YAxis(2).Limits = [-1.5 1.5];
legend("$e(t)$","$\phi(t)$","$d_2$",Interpreter="latex"); xlabel("Time (s)");

figure;
title("Error $e(t)$ and $\phi(t)$ overlayed on noise $d_1$, $T=" + t_end + "s$",Interpreter="latex");
yyaxis right; plot(tt,d_1_mod,'-','Color',[0 0.6 0]); ylabel("$d_1$");
yyaxis left; plot([t_start t_end],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(tt,E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(tt,Y(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-0.08 0.08]; ax.YAxis(2).Limits = [-0.6 0.6]; ax.YAxis(2).TickValues = [-0.6 -0.4 -0.2 0 0.2 0.4 0.6];
legend("$e(t)$","$\phi(t)$","$d_1$",Interpreter="latex"); xlabel("Time (s)");

%% Old zoom plot for B3, changed it to add more spacing between the tiles
figure;
T_list = [50 500];
for k = 1:2
    subplot(1,2,k)
    yyaxis right; plot(tt,d_2_mod,'-','Color',[0 0.6 0]); ylabel("$d_2$");
    yyaxis left; plot([0 T_list(k)],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(tt,E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(tt,Y(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
    ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-1.5e-3 1.5e-3]; ax.YAxis(2).Limits = [-1.5 1.5]; xlim([0 T_list(k)]);
    title("Error $e(t)$ and $\phi(t)$ overlayed on reference $d_2$, $T=" + T_list(k) + "s$",Interpreter="latex");
    legend("$e(t)$","$\phi(t)$","$d_2$",Interpreter="latex"); xlabel("Time (s)");
end

