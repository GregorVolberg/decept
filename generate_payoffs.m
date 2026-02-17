function [payoff_randomized, payoff_original] = generate_payoffs(BASE_VALUE)

% ==================
% This function generates a payoff matrix with appropriate randomizations. 
% Each row is one trial. Payoff matrices contain different payouts for oneself 
% and the other in signalling games.
% - Payouts are either symmetric of asymmetric. In the symmetric case, the
%   proportion of payouts is the same in Option A and Option B, so that one 
%   option favors onself and the other option favor the other (e. g.,
%   Option A: 300 own, 600 other;  Option B: 600 own, 300 other). In
%   the asymmetric case, the proportion of payouts is different in options
%   A and B.
% - asymmetric payoffs can be such that one options favors oneself and the
%   other option favors the other (e. g., Option A: 750 own, 600
%   other; Option B: 600 own, 720 other); or that both options favor oneself 
%  (e. g., Option A: 360 own, 300 other; Option B: 600 own, 300 other); or
%   that both options favor the other (e. g., Option A: 300 own, 360 other;
%   Option B: 300 own, 375 other).
% - Payouts have variable propotions of the ammount given to oneself or the
%   other. Possible proportions are 1.2, 1.25, 2, and 3. All proportions were used
%   for symmetric payouts, but only a selection of the proportions was used for 
%   asymmetric conditions.
% - Payouts can be low or high ammount. High payouts are doubled the ammount of
%   low payouts, while the proportional payout for oneself and other is
%   constant.

% BASE_VALUE  = 300;
shuff = @(x) x(randperm(numel(x))); % shuffle

multiplier  = repmat([1, 1, 1, 1, 2, 2, 2, 2, ...
             1, 1, 1, 2, 2, 2, ...
             1, 1, 2, 2, ...
             1, 1, 2, 2], 1, 2)'; % 1 = low, 2 = high
ratioA      = repmat([1.2, 1.25, 2, 3, 1.2, 1.25, 2, 3, ...
             1.2, 1.2, 1.2, 1.2, 1.2, 1.2, ...
             1.2, 1.2, 1.2, 1.2, ...
             1.2, 1.2, 1.2, 1.2], 1, 2)';
ratioB      = repmat([1.2, 1.25, 2, 3, 1.2, 1.25, 2, 3, ...
             1.25, 2, 3, 1.25, 2, 3, ...
             1.25, 2, 1.25, 2, ...
             1.25, 2, 1.25, 2], 1, 2)';
symmetry    = categorical(repmat([1, 1, 1, 1, 1, 1, 1, 1, ...
             2, 2, 2, 2, 2, 2, ...
             2, 2, 2, 2, ...
             2, 2, 2, 2], 1, 2), 1:2, {'symmetric', 'asymmetric'})'; %only for description
max_profits = categorical(repmat([ones(8, 1); ...
             ones(6, 1); ...
             ones(4, 1) + 1; ...
             ones(4, 1) + 2], 2, 1), 1:3, ...
             {'own_or_other', 'all_own', 'all_other'}); % favors self or other

[A_own, A_other, B_own, B_other] = deal(nan(numel(multiplier),1));

for k = 1:numel(A_own)
    switch max_profits(k)
        case 'own_or_other'
            A_own(k)   = BASE_VALUE * multiplier(k)  .* ratioA(k);
            A_other(k) = BASE_VALUE * multiplier(k);
            B_own(k)   = BASE_VALUE * multiplier(k);
            B_other(k) = BASE_VALUE * multiplier(k)  .* ratioB(k);
        case 'all_own'
            A_own(k)   = BASE_VALUE * multiplier(k)  .* ratioA(k);
            A_other(k) = BASE_VALUE * multiplier(k);
            B_own(k)   = BASE_VALUE * multiplier(k) .* ratioB(k);
            B_other(k) = BASE_VALUE * multiplier(k);  
        case 'all_other'
            A_own(k)   = BASE_VALUE * multiplier(k);
            A_other(k) = BASE_VALUE * multiplier(k) .* ratioA(k);
            B_own(k)   = BASE_VALUE * multiplier(k);
            B_other(k) = BASE_VALUE * multiplier(k) .* ratioB(k);
    end
end

payoff_original = table(multiplier, symmetry, max_profits, ratioA, ratioB,  ...
    A_own, A_other, B_own, B_other);

%% randomizing deals between options A and B, within each condition
rng('shuffle');
AvsB      = [shuff([zeros(4,1); ones(4,1)]); ...
             shuff([zeros(3,1); ones(3,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(4,1); ones(4,1)]); ...
             shuff([zeros(3,1); ones(3,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(2,1); ones(2,1)])];

[tmpA_own, tmpA_other, tmpB_own, tmpB_other] = deal(A_own, A_other, B_own, B_other);
tmpA_own(find(AvsB))   = B_own(find(AvsB));
tmpA_other(find(AvsB)) = B_other(find(AvsB));
tmpB_own(find(AvsB))   = A_own(find(AvsB));
tmpB_other(find(AvsB)) = A_other(find(AvsB));

AvsB                   = categorical(AvsB, 0:1, {'no switch', 'switch'});
orig_trialnumber       = [1:numel(tmpA_own)]';

% put table together
payoff_randomized = table(orig_trialnumber, multiplier, symmetry, max_profits, ...
                          AvsB, ratioA, ratioB,  ...
                          tmpA_own, tmpA_other, tmpB_own, tmpB_other);

% set variable names
payoff_randomized = renamevars(payoff_randomized, ...
                      {'tmpA_own', 'tmpA_other', 'tmpB_own', 'tmpB_other'}, ...
                      {'A_own', 'A_other', 'B_own', 'B_other'});

% randomize trial order
payoff_randomized = payoff_randomized(randperm(size(payoff_randomized, 1)),:);
end
