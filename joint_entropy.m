function joint_entropy = joint_entropy(X, Y, num_bins)
    N = size(X, 1);
    
    % Convert to permutation vectors
    perm_X = zeros(N, size(X, 2));
    perm_Y = zeros(N, size(Y, 2));
    for i = 1:N
        [~, perm_X(i, :)] = sort(X(i, :));
        [~, perm_Y(i, :)] = sort(Y(i, :));
    end
    
    % Create joint permutations
    joint_perm = [perm_X, perm_Y];
    
    % Compute histogram for joint permutations
    unique_joint_permutations = unique(joint_perm, 'rows');
    num_joint_permutations = size(unique_joint_permutations, 1);
    joint_histogram = zeros(1, num_joint_permutations);
    
    for i = 1:num_joint_permutations
        joint_histogram(i) = sum(all(bsxfun(@eq, joint_perm, unique_joint_permutations(i, :)), 2));
    end
    
    % Normalizing histogram
    joint_histogram = joint_histogram / N;
    
    % Compute joint entropy
    joint_entropy = -sum(joint_histogram .* log2(joint_histogram + eps));
end