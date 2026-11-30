function ewma_series = EWMA(x, alpha)
%EWMA Exponentially weighted moving average with first-sample initialization.
    if nargin < 2
        alpha = 0.3;
    end
    validateattributes(x, {'numeric'}, {'vector','real','finite','nonempty'});
    validateattributes(alpha, {'numeric'}, {'scalar','real','finite','>=',0,'<=',1});

    ewma_series = zeros(size(x));
    ewma_series(1) = x(1);
    for t = 2:numel(x)
        ewma_series(t) = alpha * x(t) + (1 - alpha) * ewma_series(t - 1);
    end
end
