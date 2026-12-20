function dpdt = cartpolemodel(t,p,mu,d_1)

g = 9.81;

s_ddot = -p(2) + mu + d_1;
p_ddot = g*sin(p(3)) - s_ddot*cos(p(3));

dpdt = [p(2);
        s_ddot;
        p(4);
        p_ddot];
end