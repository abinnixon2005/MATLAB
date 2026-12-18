%% RSA and Fermat's Little Theorem - classroom demonstration
% Uses small primes only. Educational, not secure.
% Needs no toolboxes. Local functions at the end need MATLAB R2016b or later.
clc; clear;

%% 1. Choose primes and message
p = 3;  q = 11;      % two distinct primes
e = 3;               % encryption exponent
M = 4;               % numerical message (must be less than n)

assert(isprime(p) && isprime(q) && p ~= q, 'p and q must be different primes');

%% 2. Fermat's Little Theorem: a^(p-1) = 1 (mod p)
fprintf('--- Fermat''s Little Theorem ---\n');
for prime = [p q]
    for a = 2:prime-1
        fprintf('%d^%d mod %d = %d\n', a, prime-1, prime, modpow(a, prime-1, prime));
    end
end

%% 3. Key generation
n   = p * q;
phi = (p-1) * (q-1);
assert(gcd(e, phi) == 1, 'e must satisfy gcd(e, phi(n)) = 1');
d = modinv(e, phi);

fprintf('\n--- Key generation ---\n');
fprintf('n = %d x %d = %d\n', p, q, n);
fprintf('phi(n) = (%d-1)(%d-1) = %d\n', p, q, phi);
fprintf('e = %d, gcd(e, phi) = %d\n', e, gcd(e, phi));
fprintf('d = %d, check e*d mod phi = %d\n', d, mod(e*d, phi));
fprintf('Public key  (e, n) = (%d, %d)\n', e, n);
fprintf('Private key (d, n) = (%d, %d)\n', d, n);

%% 4. Euler phi check (count numbers below n that share no factor with n)
count = 0;
for k = 1:n-1
    if gcd(k, n) == 1
        count = count + 1;
    end
end
fprintf('\nEuler phi check: counted %d, formula gives %d\n', count, phi);

%% 5. Encrypt and decrypt a number
assert(M >= 0 && M < n, 'M must satisfy 0 <= M < n');
C  = modpow(M, e, n);      % C = M^e mod n
Mr = modpow(C, d, n);      % M = C^d mod n

fprintf('\n--- Encryption and decryption ---\n');
fprintf('Message M = %d\n', M);
fprintf('Cipher  C = %d^%d mod %d = %d\n', M, e, n, C);
fprintf('Decrypt   = %d^%d mod %d = %d\n', C, d, n, Mr);
if Mr == M
    fprintf('Verified: recovered message equals original.\n');
else
    fprintf('ERROR: recovered message does not match.\n');
end

%% 6. Step-by-step multiplication (matches the wheel model)
fprintf('\n--- Wheel steps for encryption ---\n');
v = M;
fprintf('Start: %d\n', v);
for k = 2:e
    prev = v;
    v = mod(v * M, n);
    fprintf('Step %d: %d x %d = %d, mod %d = %d\n', k, prev, M, prev*M, n, v);
end

%% 7. Test every possible message
allOK = true;
for m = 0:n-1
    if modpow(modpow(m, e, n), d, n) ~= m
        allOK = false;
    end
end
fprintf('\nAll messages 0 to %d recovered correctly: %d\n', n-1, allOK);

%% 8. Text example (A=1, B=2, ... Z=26; needs n > 26)
if n > 26
    text = 'HI';
    nums = double(text) - 64;
    cipher = arrayfun(@(m) modpow(m, e, n), nums);
    plain  = arrayfun(@(c) modpow(c, d, n), cipher);
    fprintf('\n--- Text example ---\n');
    fprintf('Text: %s\n', text);
    fprintf('Numbers: %s\n', num2str(nums));
    fprintf('Cipher:  %s\n', num2str(cipher));
    fprintf('Decrypted: %s\n', char(plain + 64));
end

%% 9. Plot: encryption map M -> C
Ms = 0:n-1;
Cs = arrayfun(@(m) modpow(m, e, n), Ms);
figure;
stem(Ms, Cs, 'filled');
xlabel('Message M'); ylabel('Cipher C');
title(sprintf('RSA encryption map, n = %d, e = %d', n, e));
grid on;

%% Local functions
function r = modpow(b, x, m)
% Fast modular exponentiation: b^x mod m
    r = 1;
    b = mod(b, m);
    while x > 0
        if mod(x, 2) == 1
            r = mod(r * b, m);
        end
        b = mod(b * b, m);
        x = floor(x / 2);
    end
end

function d = modinv(e, phi)
% Modular inverse: smallest d with e*d = 1 (mod phi)
    d = find(mod(e * (1:phi-1), phi) == 1, 1);
    if isempty(d)
        error('No modular inverse exists');
    end
end