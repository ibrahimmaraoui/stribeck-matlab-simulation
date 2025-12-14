
%% =========================================================
clear; clc; close all;

%% -----------------------------
% Axe de vitesse (logarithmique)
%% -----------------------------
v = logspace(-4, 1, 400);   % 10^-4 à 10^1 m/s

%% -----------------------------
% Paramètres communs
%% -----------------------------
mu0    = 0.25;    % Coefficient de frottement à faible vitesse
mu_lim = 0.02;    % Coefficient de frottement minimal
k0     = 60;      % Rugosité de référence
c0     = 0.02;    % Coefficient hydrodynamique de référence

%% =========================================================
% 1) INFLUENCE DE LA VISCOSITÉ
%% =========================================================
eta_low  = 0.005;   % Faible viscosité (Pa.s)
eta_high = 0.05;    % Forte viscosité (Pa.s)

c_low  = eta_low  * 0.6;
c_high = eta_high * 0.6;

% Équation de Stribeck
mu_low_visc  = mu_lim + (mu0 - mu_lim).*exp(-k0.*v) + c_low  .* v;
mu_high_visc = mu_lim + (mu0 - mu_lim).*exp(-k0.*v) + c_high .* v;

% Limites des régimes
v1 = 1e-2;   % Limite → Mixte
v2 = 2e-1;   % Mixte → Hydrodynamique

% Tracé
figure('Position', [100 100 900 600]);
loglog(v, mu_low_visc, 'b-', 'LineWidth', 2.5); hold on;
loglog(v, mu_high_visc, 'r-', 'LineWidth', 2.5);

% Séparation des 3 régimes
xline(v1, '--k', 'LineWidth', 1.5);
xline(v2, '--k', 'LineWidth', 1.5);

% Annotations des régimes
text(5e-4, 0.4, 'Régime limite', 'FontSize', 11, 'FontWeight', 'bold');
text(5e-2, 0.15, 'Régime mixte', 'FontSize', 11, 'FontWeight', 'bold');
text(3e-0, 0.08, 'Régime hydrodynamique', 'FontSize', 11, 'FontWeight', 'bold');

grid on;
title('Influence de la viscosité du lubrifiant', 'FontSize', 14);
xlabel('Vitesse relative v (m/s)', 'FontSize', 12);
ylabel('Coefficient de frottement \mu', 'FontSize', 12);
legend('Faible viscosité (η = 0.005 Pa·s)', ...
       'Forte viscosité (η = 0.05 Pa·s)', ...
       'Location', 'best', 'FontSize', 11);
xlim([1e-4 1e1]);
ylim([1e-3 1]);

%% =========================================================
% 2) INFLUENCE DE LA RUGOSITÉ 
%% =========================================================
% CORRECTION : Inverser les valeurs de k
% k plus faible = décroissance exponentielle plus lente = plus de frottement
k_lisse   = 120;    % Surface lisse → décroissance rapide
k_rugueuse = 20;    % Surface rugueuse → décroissance lente

% Équation de Stribeck
mu_lisse   = mu_lim + (mu0 - mu_lim).*exp(-k_lisse.*v)   + c0 .* v;
mu_rugueuse = mu_lim + (mu0 - mu_lim).*exp(-k_rugueuse.*v) + c0 .* v;

% Tracé
figure('Position', [100 100 900 600]);
loglog(v, mu_lisse, 'g-', 'LineWidth', 2.5); hold on;
loglog(v, mu_rugueuse, 'm-', 'LineWidth', 2.5);

% Séparation des 3 régimes
xline(v1, '--k', 'LineWidth', 1.5);
xline(v2, '--k', 'LineWidth', 1.5);

% Annotations des régimes
text(5e-4, 0.4, 'Régime limite', 'FontSize', 11, 'FontWeight', 'bold');
text(5e-2, 0.15, 'Régime mixte', 'FontSize', 11, 'FontWeight', 'bold');
text(3e-0, 0.08, 'Régime hydrodynamique', 'FontSize', 11, 'FontWeight', 'bold');

grid on;
title('Influence de la rugosité des surfaces', 'FontSize', 14);
xlabel('Vitesse relative v (m/s)', 'FontSize', 12);
ylabel('Coefficient de frottement \mu', 'FontSize', 12);
legend('Surface lisse (k = 120)', ...
       'Surface rugueuse (k = 20)', ...
       'Location', 'best', 'FontSize', 11);
xlim([1e-4 1e1]);
ylim([1e-3 1]);

%% =========================================================
% 3) GRAPHIQUE COMBINÉ 
%% =========================================================
figure('Position', [100 100 1200 500]);

% Sous-graphique 1 : Viscosité
subplot(1,2,1);
loglog(v, mu_low_visc, 'b-', 'LineWidth', 2.5); hold on;
loglog(v, mu_high_visc, 'r-', 'LineWidth', 2.5);
xline(v1, '--k', 'LineWidth', 1.5);
xline(v2, '--k', 'LineWidth', 1.5);
grid on;
title('Effet de la viscosité', 'FontSize', 13);
xlabel('Vitesse v (m/s)', 'FontSize', 11);
ylabel('Coefficient \mu', 'FontSize', 11);
legend('η faible', 'η forte', 'Location', 'best');
xlim([1e-4 1e1]); ylim([1e-3 1]);

% Sous-graphique 2 : Rugosité
subplot(1,2,2);
loglog(v, mu_lisse, 'g-', 'LineWidth', 2.5); hold on;
loglog(v, mu_rugueuse, 'm-', 'LineWidth', 2.5);
xline(v1, '--k', 'LineWidth', 1.5);
xline(v2, '--k', 'LineWidth', 1.5);
grid on;
title('Effet de la rugosité', 'FontSize', 13);
xlabel('Vitesse v (m/s)', 'FontSize', 11);
ylabel('Coefficient \mu', 'FontSize', 11);
legend('Lisse', 'Rugueuse', 'Location', 'best');
xlim([1e-4 1e1]); ylim([1e-3 1]);

sgtitle('Courbe de Stribeck : Analyse comparative', 'FontSize', 15, 'FontWeight', 'bold');