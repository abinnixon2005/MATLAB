clc;
clear;
close all;

disp('x + y + z + w = 10');
disp('2x - y + z + w = 7');
disp('x + 2y - z + w = 6');
disp('x + y + 2z - w = 5');
fprintf('\n');

A = [1  1  1  1;
    2  -1  1  1;
    1   2 -1  1;
    1   1  2 -1];

X = ['x'; 'y'; 'z'; 'w'];

B = [10; 7; 6; 5];

disp('Let AX = B, where');
disp('Coefficient Matrix A:');
disp(A);

disp('Variable Matrix X:');
disp(X);

disp('Constant Matrix B:');
disp(B);

AB = [A B];
disp('Augmented Matrix [A|B]:');
disp(AB);

R = rref(AB);
disp('Row Reduced Echelon Form:');
disp(R);
fprintf('\n');

rankA = rank(A);
rankAB = rank(AB);

fprintf('Rank of A = %d\n', rankA);
fprintf('Rank of [A|B] = %d\n', rankAB);
fprintf('\n');

n = size(A,2);

if rankA ~= rankAB
    disp('No Solution Exists');
    disp('The system is inconsistent.');
elseif rankA == rankAB && rankA == n
    disp('Unique Solution:');
    fprintf('\n');
    Sol = A \ B;

    disp('The values of the variables are:');
    fprintf('x = %.2f\n', Sol(1));
    fprintf('y = %.2f\n', Sol(2));
    fprintf('z = %.2f\n', Sol(3));
    fprintf('w = %.2f\n', Sol(4));
else
    disp('Infinitely Many Solutions Exist');
    disp('General solution in reduced row echelon form:');
    disp(R);

    fprintf('Number of free variables = %d\n', n-rankA)
end
