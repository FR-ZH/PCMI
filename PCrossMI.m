function pcmi = PCrossMI(x, y, m, tau, num_bins)
    % x, y: input signals (time series data)
    % m: embedding dimension
    % tau: time delay
    % num_bins: number of bins to compute the histogram for joint entropy

    % Step 1: Create permuted vectors of x and y
    X = embedding(x, m, tau);
    Y = embedding(y, m, tau);
    
    % Step 2: Compute the permutation entropy (PE) for x and y
    PE_x = permutation_entropy(X, num_bins);
    PE_y = permutation_entropy(Y, num_bins);
    
    % Step 3: Compute the joint entropy of X and Y
    joint_EN = joint_entropy(X, Y, num_bins);
    
    % Step 4: Compute the Permutation Cross Mutual Information (PCMI)
    % MI = H(X) + H(Y) - H(X, Y)
    pcmi = PE_x + PE_y - joint_EN;
end