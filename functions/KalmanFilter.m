function output = KalmanFilter(z, Q, R)
%KALMANFILTER Scalar random-walk Kalman filter with fixed noise variances.
%   z: measured sample entropy; Q: process variance; R: measurement variance.
    validateattributes(z, {'numeric'}, {'vector','real','finite','nonempty'});
    validateattributes(Q, {'numeric'}, {'scalar','real','finite','nonnegative'});
    validateattributes(R, {'numeric'}, {'scalar','real','finite','positive'});

    A = 1;
    H = 1;
    P = 1;
    x = z(1);
    output = zeros(1, numel(z));

    for k = 1:numel(z)
        % Predict the state and error covariance.
        x = A * x;
        P = A * P * A' + Q;

        % Correct the prediction using the current observation.
        K = P * H' / (H * P * H' + R);
        x = x + K * (z(k) - H * x);
        P = (1 - K * H) * P;
        output(k) = x;
    end
end
