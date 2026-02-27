function pe = permutation_entropy(X, num_bins)
    N = size(X, 1);
    % Convert each vector to a permutation
    perm_vectors = zeros(N, size(X, 2));
    for i = 1:N
        [~, perm_vectors(i, :)] = sort(X(i, :));
    end
    
    % Histogram of permutations
    unique_permutations = unique(perm_vectors, 'rows');
    num_permutations = size(unique_permutations, 1);
    histogram = zeros(1, num_permutations);
    
    for i = 1:num_permutations
        histogram(i) = sum(all(bsxfun(@eq, perm_vectors, unique_permutations(i, :)), 2));
    end
    
    % Normalizing histogram
    histogram = histogram / N;
    
    % Compute entropy
    pe = -sum(histogram .* log2(histogram + eps));
end