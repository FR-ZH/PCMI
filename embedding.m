function X = embedding(signal, m, tau)
    N = length(signal);
    X = zeros(N - (m - 1) * tau, m);
    for i = 1:m
        X(:, i) = signal(1 + (i - 1) * tau : N - (m - i) * tau);
    end
end