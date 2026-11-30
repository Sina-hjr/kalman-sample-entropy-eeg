function output = KalmanFilter_Modified(z, R, alpha)
%KALMANFILTER_MODIFIED Scalar Kalman filter with window-specific variance.
%   R contains the original estimator's variance for each entropy window.
%   Q = alpha * mean(R) is fixed for the selected recording (offline).
    validateattributes(z, {'numeric'}, {'vector','real','finite','nonempty'});
    validateattributes(R, {'numeric'}, {'vector','real','finite','positive','numel',numel(z)});
    validateattributes(alpha, {'numeric'}, {'scalar','real','finite','nonnegative'});

    A = 1;
    H = 1;
    Q = alpha * mean(R);
    P = 1;
    x = z(1);
    output = zeros(1, numel(z));

    for k = 1:numel(z)
        % Predict using the recording-level process variance.
        x = A * x;
        P = A * P * A' + Q;

        % Update using the measurement variance of this window.
        K = P * H' / (H * P * H' + R(k));
        x = x + K * (z(k) - H * x);
        P = (1 - K * H) * P;
        output(k) = x;
    end
end
