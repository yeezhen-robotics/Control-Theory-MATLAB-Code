clear; clc; close all;

% At x_eq (0,0,0,0)
x_2 = 0;
x_3 = 0;
d_1 = 0; mu = 0; % Assume 0 first, do change if mu is a real value later
g   = 9.81;

% A2) Linearised State Space
A = [0 1 0 0; 0 -1 0 0; 0 0 0 1; 0 cos(x_3) g*cos(x_3)+(mu+d_1-x_2)*sin(x_3) 0];
B = [0;1;0;-cos(x_3)];

% A4) Check for controllability using the rank condition
isitcontrollable = rank([ctrb(A,B) A^4]) == rank(ctrb(A,B));

% A5) Check current eigenvalues
eigA = eig(A);
R    = ctrb(A,B);
Rinv = inv(ctrb(A,B));

CH = A^4 +18*A^3 + 119*A^2 + 342*A + 360*eye(4);
K = -[0 0 0 1]*Rinv*CH
Acl = A+B*K;
eigAcl = eig(Acl);

% A test example
K_test = -place(A,B,[-3,-4,-5,-6])

w = 1;
% A6) 
P = [0 0 0; 1 0 0; 0 0 0; -1 0 0];
S = [0 0 0; 0 0 w; 0 -w 0];
C = [1 0 0 0];
Q = [0 -1 0];

C = [1 0 0 0; 0 0 1 0];
Q = [0 -1 0; 0 0 0];

% This is to check the determinant of the combined matrix (Lemma 0.2)
Invertible_for_0 = det([0 *eye(size(A))+A B; C 0]);
Invertible_for_j = det([1i*eye(size(A))+A B; C 0]); % Can be generalised for any imaginary constant

% Check the observability of the system
Compound_M = [A P; zeros(3,4) S];
Compound_C = [C Q];
O_MC = obsv(Compound_M,Compound_C);
rank(O_MC) % This will fail

% Swap it to our original system C matrix (Sorry if this is confusing, I
% dont think I will rename all of the Cs previously)
Compound_M = [A P; zeros(3,4) S];
Compound_C(3) = 1;
O_MC = obsv(Compound_M,Compound_C);
rank(O_MC) % This won't fail (Full rank) well... unless \omega = 0, which means the signal is just constant for sine and cos

%% B1
% Got to do this or else latex does not render 
set(groot,'defaultTextInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesTickLabelInterpreter','latex');

% Simulate the Cart-Pole System for 10 seconds
t_start = 0; t_end = 500; DT = 0.0001;
t = t_start:DT:t_end; g = 9.81;

% Build d_1(t), d_2(t) and d_3(t) 
% At T = 20*pi, w_square=w and the tracked error will disappear
T = 50; w_square = 2*pi/T; alpha_square = 0.5; alpha = 1; w = 1;
d_1 = alpha_square*sign(sin(w_square*t)); d_1(1) = alpha_square;
d_2 = alpha*sin(w*t); d_3 = alpha*cos(w*t);

% Show the square wave
figure;
plot(t,d_1);
title("Square Wave, $\alpha=0.5,\quad T=50$", Interpreter='latex');
xlabel("Time (s)");
ylabel("$d_1$");

% The full regulator problem consists of three equations:
% 1) sigma d = S d
S = [0 0 0; 0 0 w; 0 -w 0];
d = [d_1; d_2; d_3];

% 2) e = C*x + Q*d (Non-conventional, as not all errors are included)
C = [1 0 0 0]; Q = [0 -1 0];

% 3) (A + B*K) *x + (B*L + P) *d
A = [0 1 0 0; 0 -1 0 0; 0 0 0 1; 0 1 g 0];
B = [0; 1; 0; -1];
P = [0 0 0; 1 0 0; 0 0 0; -1 0 0]; % I am not tracking d_2 or d_3

% Get (K)
eigA = eig(A); R = ctrb(A,B); Rinv = inv(ctrb(A,B));
CH = A^4 +18*A^3 + 119*A^2 + 342*A + 360*eye(4);
K = -[0 0 0 1]*Rinv*CH;
Acl = A+B*K; eigAcl = eig(Acl); % Check for (S), Def 0.1 (5)

% To get (L), the FBI equations need to be solved
% PI*S = A*PI + B*GAMMA + P
PI = [0 1 0; 0 0 w; 0 -w^2/(g+w^2) 0; 0 0 -w^3/(g+w^2)];
GAMMA = [-1 -w^2 w];

% VERIFY FBI CONDITION IS SATISFIED
FBIcheck = norm(PI * S - A * PI - B * GAMMA - P);
% Error here is 0, therefore this does verify that a PI and GAMMA indeed
% does exist.

% Get (L)
L = GAMMA - K*PI;

% Initial state
x_0 = [0;0;0;0];
x = x_0;
x_hist = zeros(4,length(t)); x_hist(:,1) = x_0;
u_hist = zeros(1,length(t)-1);
y_hist = zeros(2,length(t)-1);
e_hist = zeros(1,length(t)-1); 
% Assume s(t) and phi(t) begins at 0

C_system = [1 0 0 0; 0 0 1 0]; % Remember this is the system observability matrix

%% B2 Plots
for t_sim = 1:length(t)
    % I can reconstruct u(t) and y(t) from their definitions
    u_hist(t_sim)   = K*x + L*d(:,t_sim);
    y_hist(:,t_sim) = C_system*x;
    e_hist(t_sim)   = C*x + Q*d(:,t_sim);

    % The background semantics,this is the explicit eqn for (R), (5)
    if t_sim < length(t)
        x_dot = (A+B*K)*x + (B*L+P)*d(:,t_sim); % I assume this CT
        x = x + (x_dot*DT);
        x_hist(:,t_sim+1) = x;                    % Saving the state
    end
end

figure;
subplot(2,1,1)
plot(t,d_1,'-','Color',[0.8 0.8 0.8],'LineWidth',1.6); hold on;
plot(t,u_hist,'-','Color',[0.8 0.33 0],'LineWidth',0.8);
ylabel("Force (N)"); ylim([-4 1]);
title("Input $u(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); legend("$d_1(t)$","$u(t)$",Interpreter="latex");

subplot(2,1,2)
plot(t,y_hist); hold on; %plot(t,e_hist); % Maybe dont put error here, too small
title("Output $y(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)");
legend("$s(t)$","$\phi(t)$",Interpreter="latex") %,"$e(t)$"

%% Testing this on the real model (B3)
% Simulate the Cart-Pole System for 10 seconds
t_start = 0; t_end = 500; DT = 0.1;
t = t_start:DT:t_end; g = 9.81;

% Build d_1(t), d_2(t) and d_3(t)
T = 50; w_square = 2*pi/T; alpha_square = 0.5; alpha = 1; w = 1;
d1fun = @(t) alpha_square*(2*(sin(w_square*t) >= 0) - 1);   % +0.5 at t = 0, matches linear run
dfun  = @(t) [d1fun(t); alpha*sin(w*t); alpha*cos(w*t)];
S = [0 0 0; 0 0 w; 0 -w 0];
PI = [0 1 0; 0 0 w; 0 -w^2/(g+w^2) 0; 0 0 -w^3/(g+w^2)]; GAMMA = [-1 -w^2 w]; L = GAMMA - K*PI;

% Build a standard cart pole model
f = @(t,p) cartpolemodel(t, p, K*p + L*dfun(t), d1fun(t));

opts = odeset('RelTol',1e-8,'AbsTol',1e-10,'MaxStep',0.01);
[tt, X] = ode45(f, [t_start t_end], zeros(4,1), opts);

X = X'; tt = tt';
d_1_mod = d1fun(tt); % For plotting
d_2_mod = alpha*sin(w*tt);
D = [d1fun(tt); alpha*sin(w*tt); alpha*cos(w*tt)];
Y = C_system*X;
U = K*X + L*D;
E = X(1,:) - D(2,:);

figure;
subplot(2,1,1)
plot(tt,d_1_mod,'-','Color',[0.8 0.8 0.8],'LineWidth',1.6); hold on;
plot(tt,U,'-','Color',[0.8 0.33 0],'LineWidth',0.8);
ylabel("Force (N)"); ylim([-4 1]);
title("Input $u(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); legend("$d_1(t)$","$u(t)$",Interpreter="latex");

subplot(2,1,2)
plot(tt,Y); hold on; %plot(t,e_hist); % Maybe dont put error here, too small
title("Output $y(t)$ evolution over $T=" + t_end + "s$",Interpreter="latex"); xlabel("Time (s)"); ylim([-1.5 1.5]);
legend("$s(t)$","$\phi(t)$") %,"$e(t)$"

%% This one plots phi and the error to see how they evolve
figure('Position',[100 100 1100 700]);

subplot(2,2,1)
plot(tt,E)
title("Error $e(t)$ evolution over $T=50s$",Interpreter="latex"); xlabel("Time (s)"); xlim([0 50]);

subplot(2,2,2)
plot(tt,Y(2,:))
title("$\phi(t)$ evolution over $T=50s$",Interpreter="latex"); xlabel("Time (s)"); xlim([0 50]);

subplot(2,2,3)
plot(tt,E)
title("Error $e(t)$ evolution over $T=500s$",Interpreter="latex"); xlabel("Time (s)"); xlim([0 500]);

subplot(2,2,4)
plot(tt,Y(2,:))
title("$\phi(t)$ evolution over $T=500s$",Interpreter="latex"); xlabel("Time (s)"); xlim([0 500]);

%% Final overlaid figure, the left plot zooms in for T=[0,50]
% This one makes the charts look more spaced out, the original version is
% in rejected_simulations.m
figure('Position',[100 100 1250 600]);
subplot(1,2,1)
yyaxis right; plot(tt,d_2_mod,'-','Color',[0 0.6 0]); ylabel("$d_2$");
yyaxis left; plot([0 50],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(tt,E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(tt,Y(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-1.5e-3 1.5e-3]; ax.YAxis(2).Limits = [-1.5 1.5]; xlim([0 50]);
title("Error $e(t)$ and $\phi(t)$ overlayed on reference $d_2$, $T=50s$",Interpreter="latex");
legend("$e(t)$","$\phi(t)$","$d_2$",Interpreter="latex"); xlabel("Time (s)");

subplot(1,2,2)
yyaxis right; plot(tt,d_2_mod,'-','Color',[0 0.6 0]); ylabel("$d_2$");
yyaxis left; plot([0 500],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(tt,E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(tt,Y(2,:),':','Color','k','LineWidth',1.8); ylabel("Scale for $e(t)$ and $\phi(t)$");
ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-1.5e-3 1.5e-3]; ax.YAxis(2).Limits = [-1.5 1.5]; xlim([0 500]);
title("Error $e(t)$ and $\phi(t)$ overlayed on reference $d_2$, $T=500s$",Interpreter="latex");
legend("$e(t)$","$\phi(t)$","$d_2$",Interpreter="latex"); xlabel("Time (s)");

%%  Frequency sweep, linear (Euler, as B2) and nonlinear (ode45) plants (Super Sweep)
% Redefined my variables compied from other sections
w_list = [0.1 1 10]; cases = ["Linear","Nonlinear"]; t_start = 0; t_end = 50;
T = 50; w_square = 2*pi/T; alpha_square = 0.5; alpha = 1; w = 0.1; g = 9.81;
d1fun = @(t) alpha_square*(2*(sin(w_square*t) >= 0) - 1);
dfun  = @(t) [d1fun(t); alpha*sin(w*t); alpha*cos(w*t)];

cols = [0 0.447 0.741; 0.85 0.325 0.098; 0.494 0.184 0.556]; lw = [1.4 1.0 0.6];
opts = odeset('RelTol',1e-8,'AbsTol',1e-10,'MaxStep',0.01);
DT = 0.0001; t = t_start:DT:t_end; N = length(t); stride = 10; idx = 1:stride:N; n = numel(idx);
d_1 = d1fun(t);
clear res
for c = 1:2
    for k = 1:3
        w = w_list(k);
        PI = [0 1 0; 0 0 w; 0 -w^2/(g+w^2) 0; 0 0 -w^3/(g+w^2)]; GAMMA = [-1 -w^2 w]; L = GAMMA - K*PI;
        if c == 1
            d = [d_1; alpha*sin(w*t); alpha*cos(w*t)];
            x = x_0; x_hist = zeros(4,n); u_hist = zeros(1,n); y_hist = zeros(2,n); e_hist = zeros(1,n); m = 1;
            for t_sim = 1:N
                if mod(t_sim-1,stride) == 0
                    x_hist(:,m) = x;
                    u_hist(m)   = K*x + L*d(:,t_sim);
                    y_hist(:,m) = C_system*x;
                    e_hist(m)   = C*x + Q*d(:,t_sim);
                    m = m + 1;
                end
                if t_sim < N
                    x_dot = (A+B*K)*x + (B*L+P)*d(:,t_sim);
                    x = x + (x_dot*DT);
                end
            end
            res(c,k).tt = t(idx); res(c,k).X = x_hist; res(c,k).U = u_hist; res(c,k).E = e_hist; res(c,k).d2 = d(2,idx); res(c,k).w = w;
            clear d
        else
            dfun = @(t) [d1fun(t); alpha*sin(w*t); alpha*cos(w*t)];
            f = @(t,p) cartpolemodel(t,p,K*p+L*dfun(t),d1fun(t));
            [tt,X] = ode45(f,[0 t_end],zeros(4,1),odeset(opts,'Events',@phiFall)); tt = tt'; X = X';
            D = [d1fun(tt); alpha*sin(w*tt); alpha*cos(w*tt)];
            res(c,k).tt = tt; res(c,k).X = X; res(c,k).U = K*X + L*D; res(c,k).E = X(1,:) - D(2,:); res(c,k).d2 = D(2,:); res(c,k).w = w;
            if tt(end) < t_end, fprintf("%s, w = %g: run stopped at t = %.2f s\n", cases(c), w, tt(end)); end
        end
    end
end
leg = "$\omega=" + w_list + "$"; 

% Input u(t): full scale (top) and zoomed (bottom), Linear (left) vs Nonlinear (right)
figure('Position',[100 100 1250 700]);
for c = 1:2
    subplot(2,2,c); hold on; h = gobjects(1,3);
    for k = [3 2 1], h(k) = plot(res(c,k).tt,res(c,k).U,'-','Color',cols(k,:),'LineWidth',lw(k)); end
    title(cases(c) + ": input $u(t)$, all $\omega$, $T=" + t_end + "s$"); ylabel("Force (N)"); xlim([0 t_end]); ylim([-110 110]); legend(h,leg);
    subplot(2,2,2+c); hold on; h = gobjects(1,3);
    h(3) = plot(res(c,1).tt,d1fun(res(c,1).tt),'-','Color',[0.75 0.75 0.75],'LineWidth',1.6);
    for k = [2 1], h(k) = plot(res(c,k).tt,res(c,k).U,'-','Color',cols(k,:),'LineWidth',lw(k)); end
    title(cases(c) + ": input $u(t)$ zoomed, $\omega=0.1$ and $\omega=1$"); xlabel("Time (s)"); ylabel("Force (N)"); xlim([0 t_end]); ylim([-3 3]); legend(h,[leg(1:2) "$d_1(t)$"]);
end

% e(t), s(t), phi(t) (rows), Linear (left) vs Nonlinear (right)
figure('Position',[100 100 1250 1000]);
nm = ["Error $e(t)$","$s(t)$","$\phi(t)$"]; yl = ["$e(t)$ (m)","$s(t)$ (m)","$\phi(t)$ (rad)"];
for j = 1:3
    for c = 1:2
        subplot(3,2,2*(j-1)+c); hold on; h = gobjects(1,3);
        for k = [3 2 1]
            if j == 1, v = res(c,k).E; elseif j == 2, v = res(c,k).X(1,:); else, v = res(c,k).X(3,:); end
            h(k) = plot(res(c,k).tt,v,'-','Color',cols(k,:),'LineWidth',lw(k));
        end
        title(cases(c) + ": " + nm(j) + ", $T=" + t_end + "s$"); xlabel("Time (s)"); ylabel(yl(j)); xlim([0 t_end]); legend(h,leg);
    end
end

% Overlay on reference d_2, rows = omega, Linear (left) vs Nonlinear (right)
figure('Position',[100 100 1250 1000]);
for k = 1:3
    w = w_list(k); lim = 1.5*alpha*w^2/(g+w^2);
    for c = 1:2
        r = res(c,k); subplot(3,2,2*(k-1)+c);
        yyaxis right; plot(r.tt,r.d2,'-','Color',[0 0.6 0]); ylabel("$d_2$");
        yyaxis left; plot([0 t_end],[0 0],'r-','LineWidth',1,'HandleVisibility','off'); hold on; plot(r.tt,r.E,'-','Color',[0 0.447 0.741],'LineWidth',1.2); plot(r.tt,r.X(3,:),':','Color','k','LineWidth',1.8); ylabel("$e(t)$, $\phi(t)$");
        ax = gca; ax.YAxis(1).Color = 'k'; ax.YAxis(2).Color = [0 0.6 0]; ax.YAxis(1).Limits = [-lim lim]; ax.YAxis(2).Limits = [-1.5 1.5]; xlim([0 t_end]);
        title(cases(c) + ": $\omega=" + w + "$, $T=" + t_end + "s$"); xlabel("Time (s)");
        if k == 1 && c == 1, legend("$e(t)$","$\phi(t)$","$d_2$"); end
    end
end

% Local functions (must be at the end of the script)
% w = 10 breaks the ODE solver as the problem diverges, so this function is
% here to track if phi falls
function [value,isterminal,direction] = phiFall(~,p)
value = abs(p(3)) - pi/2; isterminal = 1; direction = 0;
end
