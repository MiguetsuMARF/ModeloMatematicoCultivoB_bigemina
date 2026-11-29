close all
clear all
clc

tic

pro = pro_Create();

Nominal_parameters=[2.9165e-05, 19.4943, 0.037793, 1.784, 1.784, 0.10025, 8.0*10^5, 1.*(10.^7)] 


pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(1)*0.05 Nominal_parameters(1)*50]), 'beta');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(2)*0.05 Nominal_parameters(2)*50]), 'muB');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(3)*0.05 Nominal_parameters(3)*50]), 'muE');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(4)*0.05 Nominal_parameters(4)*50]), 'muI');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(5)*0.05 Nominal_parameters(5)*50]), 'rho');

pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(6)*0.05 Nominal_parameters(5)*50]), 'B0');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(7)*0.05 Nominal_parameters(5)*50]), 'E0');
pro = pro_AddInput(pro, @()pdf_Sobol([Nominal_parameters(8)*0.05 Nominal_parameters(5)*50]), 'I0');

pro = pro_SetModel(pro, @(x)mymodelbabesia2IMAX(x), 'model');

pro.N = 10000;

pro = GSA_Init(pro);

[S1 eS1 pro] = GSA_GetSy(pro, {1});
[S2 eS2 pro] = GSA_GetSy(pro, {2});
[S3 eS3 pro] = GSA_GetSy(pro, {3});
[S4 eS4 pro] = GSA_GetSy(pro, {4});
[S5 eS5 pro] = GSA_GetSy(pro, {5});
[S6 eS6 pro] = GSA_GetSy(pro, {6});
[S7 eS7 pro] = GSA_GetSy(pro, {7});
[S8 eS8 pro] = GSA_GetSy(pro, {8});

sensitivity_indexes_vector = [S1 S2 S3 S4 S5 S6 S7 S8];
parameter_names = {'beta','muB','muE','muI','rho','B0','E0','I0'};

[sorted_sotols, index_sorted_sotols]=sort(abs(sensitivity_indexes_vector),'descend');

Sobol_sorted = sensitivity_indexes_vector(index_sorted_sotols);

figure;
bar(Sobol_sorted);

ylabel('Sobol sensitivity indices');
xlabel('Parameters');
set(gca, 'XTick', 1:8,'XTickLabel', parameter_names(index_sorted_sotols));
xlim([0 9]);
yline(0, 'k-', 'LineWidth', 1.2);
limite = max(abs(Sobol_sorted))*1.15;
ylim([-limite limite]);

Sfast = GSA_FAST_GetSi(pro);

[sorted_eFAST, index_sorted_eFAST]=sort(abs(Sfast),'descend');
eFAST_sorted = Sfast(index_sorted_eFAST);
figure;
bar(eFAST_sorted);
ylabel('eFAST sensitivity indices');
xlabel('Parameters');
set(gca, 'XTick', 1:8,'XTickLabel', parameter_names(index_sorted_eFAST));
xlim([0 9]);
yline(0, 'k-', 'LineWidth', 1);
limiteE = max(abs(eFAST_sorted))*1.15;
ylim([-limiteE limiteE]);

%% Figuras condiciones iniciales

idx_IC = 6:8;

% SOBOL

[~, orden_IC] = sort(abs(sensitivity_indexes_vector(idx_IC)), 'descend');

Sobol_IC = sensitivity_indexes_vector(idx_IC(orden_IC));
nombres_IC = parameter_names(idx_IC(orden_IC));

figure;
b = bar(Sobol_IC);
b.FaceColor = 'flat';
colores = [
    0.2 0.5 0.8;
    0.3 0.7 0.4;
    0.9 0.5 0.2
];
b.CData = colores(orden_IC,:);
set(gca,'XTick',1:3,'XTickLabel',nombres_IC);
ylabel('Indice de sensibilidad de SOBOL');
xlabel('Parametro');
title('Sensibilidad de condiciones iniciales INDICE SOBOL');
xlim([0 4]);
yline(0, 'k-', 'LineWidth', 1.2);
limite = max(abs(Sobol_IC))*1.15;
ylim([-limite limite]);

for i = 1:3
    if Sobol_IC(i) >= 0
        posicion = 'bottom';
    else
        posicion = 'top';
    end
    text(i,Sobol_IC(i),sprintf('%.4f',Sobol_IC(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',posicion);
end


% eFAST

Sfast = GSA_FAST_GetSi(pro);

[~, orden_IC] = sort(abs(Sfast(idx_IC)), 'descend');

eFAST_IC = Sfast(idx_IC(orden_IC));
nombres_IC = parameter_names(idx_IC(orden_IC));

figure;
b = bar(eFAST_IC);
b.FaceColor = 'flat';
b.CData = colores(orden_IC,:);
set(gca,'XTick',1:3,'XTickLabel',nombres_IC);
ylabel('eFAST Indice de sensibilidad');
xlabel('Parametro');
title('Sensibilidad de condiciones iniciales INDICE eFAST');
xlim([0 4]);
yline(0, 'k-', 'LineWidth', 1.2);
limite = max(abs(eFAST_IC))*1.15;
ylim([-limite limite]);

for i = 1:3
    if eFAST_IC(i) >= 0
        posicion = 'bottom';
    else
        posicion = 'top';
    end
    text(i,eFAST_IC(i),sprintf('%.4f',eFAST_IC(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',posicion);
end

%% Figuras PARAMETROS

idx_IC = 1:5;

% SOBOL 

[~, orden_IC] = sort(abs(sensitivity_indexes_vector(idx_IC)), 'descend');

Sobol_IC = sensitivity_indexes_vector(idx_IC(orden_IC));
nombres_IC = parameter_names(idx_IC(orden_IC));

figure;
b = bar(Sobol_IC);
b.FaceColor = 'flat';
colores = [
    0.2 0.5 0.8;
    0.3 0.7 0.4;
    0.9 0.5 0.2;
    0.5 0.5 0.1;
    0.1 0.5 0.5
];
b.CData = colores(orden_IC,:);
set(gca,'XTick',1:5,'XTickLabel',nombres_IC);
ylabel('Indice de sensibilidad de SOBOL');
xlabel('Parametro');
title('Sensibilidad de parametros INDICE SOBOL');
xlim([0 6]);
yline(0, 'k-', 'LineWidth', 1.2);
limite = max(abs(Sobol_IC))*1.15;
ylim([-limite limite]);

for i = 1:5
    if Sobol_IC(i) >= 0
        posicion = 'bottom';
    else
        posicion = 'top';
    end
    text(i,Sobol_IC(i),sprintf('%.4f',Sobol_IC(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',posicion);
end


% eFAST

Sfast = GSA_FAST_GetSi(pro);

[~, orden_IC] = sort(abs(Sfast(idx_IC)), 'descend');

eFAST_IC = Sfast(idx_IC(orden_IC));
nombres_IC = parameter_names(idx_IC(orden_IC));

figure;
b = bar(eFAST_IC);
b.FaceColor = 'flat';
b.CData = colores(orden_IC,:);
set(gca,'XTick',1:5,'XTickLabel',nombres_IC);
ylabel('eFAST Indice de sensibilidad');
xlabel('Parametro');
title('Sensibilidad de parametros INDICE eFAST');
xlim([0 6]);
yline(0, 'k-', 'LineWidth', 1.2);
limite = max(abs(eFAST_IC))*1.15;
ylim([-limite limite]);

for i = 1:5
    if eFAST_IC(i) >= 0
        posicion = 'bottom';
    else
        posicion = 'top';
    end
    text(i,eFAST_IC(i),sprintf('%.4f',eFAST_IC(i)), ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',posicion);
end
