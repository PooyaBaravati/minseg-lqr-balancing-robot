%% MinSeg – build state-space model from parameters

clc; clear; close all;

% --- Parameters (SI units) -------------------------
k_t   = 0.323;
k_b   = 0.495;
R     = 5.9;
m_p   = 0.312;
m_w   = 0.025;
r_w   = 0.021;
I_p   = 0.0008;
I_cmw = 7.46e-6;
g     = 9.81;
L     = 0.108;
Gs    = pi/(180*131);
As    = g/16384;
Es    = (2*pi)/720;
Ts    = 0.0065;

%% --- Mass matrix M for [alpha_dd; x_dd] ----------------
a11 = I_p + L^2*m_p;
a12 = L*m_p;
a21 = L*m_p;
a22 = I_cmw/r_w^2 + m_p + m_w;
M = [a11 a12;
     a21 a22];

%% --- RHS terms:  M * q_dd = F*x + G*u ------------------
% states x = [alpha; alpha_dot; x; x_dot]

F = [ g*L*m_p,         -k_b*k_t/R,          0,   k_b*k_t/(R*r_w);
      0,               k_b*k_t/(R*r_w),     0,  -k_b*k_t/(R*r_w^2) ];

G = [ -k_t/R;
       k_t/(R*r_w) ];

%% Solve for q_dd = M^{-1}(F*x + G*u)

A_dyn = M \ F;
B_dyn = M \ G;

%% --- Build complete A, B matrices ----------------------

A = [ 0          1           0           0;
      A_dyn(1,:);
      0          0           0           1;
      A_dyn(2,:) ];

B = [ 0;
      B_dyn(1);
      0;
      B_dyn(2) ];

C = eye(4);
D = zeros(4,1);


%% ---------- LQR design and step tests -------------------

% Q and  R values 
Q  = 100*eye(4);   % Q = diag([100 100 100 100])
%Q = diag([200 50 50 5])
Rr = 0.1;

% LQR gains  
K = lqr(A,B,Q,Rr)    % gain for R = 0.1

% Closed-loop A matrices  (A_cl = A - B*K)
Acl = A - B*K;


% Eigenvalues of closed-loop systems (compare with slide)
lambda_cl = eig(Acl)


