clc;
clear;
close all;

A = [2 -1  0;
    -1  2  0;
     0  0 -3];

disp('Matrix A:');
disp(A);
fprintf('\n');

disp('Characteristic Polynomial');
coeff = poly(A);
disp('Characteristic Polynomial Coefficients:');
disp(coeff);

fprintf('Characteristic Equation: %s = 0\n', ...
    poly2str(coeff, 'lambda'));

disp(' ');
disp('EigenValues and EigenVectors');
[P,D] = eig(A);

eigenvalues = diag(D);

for i = 1:3
    fprintf('\nEigenValue lambda%d = %.4f\n', ...
        i,eigenvalues(i));

    disp('Corresponding EigenVector:');
    disp(P(:,i));

    disp('Matrix (A - lambda*I):');
    disp(A - eigenvalues(i)*eye(3));
end

disp(' ');
disp('Modal Matrix P:');
disp(P);

disp(' ');
disp('Inverse of Modal Matrix P:');

if rank(P) == 3
    Pinv = inv(P);
    disp(Pinv);

    disp('Diagonal Matrix D:');
    disp(D);

    disp('Verification: P^-1 * A * P:');
    Result = P \ (A * P);
    disp(Result);

    if norm(Result-D, 'fro') < 1e-8
        disp('Matrix is Diagonalizable');
        disp('Verification Successful: P^-1 * A * P = D');
    else
        disp('Verification Failed');
    end
else
    disp('Matrix is NOT Diagonalizable');
end