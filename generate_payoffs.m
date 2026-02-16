% generate payoff matrix (trial list)
% payoff matrices contain different payouts for oneself and the other.
% - Payouts are either symmetric of asymmetric. In the symmetric case, the
%   payout for own and other is flipped in Option A and Option B, e. g., 
%   300 own : 600 other in Option A, 600 own : 300 other in Option B). In
%   the asymmetric case the payout is not flipped, e. g. 750 own : 600
%   other in Option A, and 600 own : 720 other in Option B.
% - asymmetric payoffs can be such that one options favors own and the
% other option favors the other; or that both options favor one own; or
% that both options favor the other.
% - payouts have variable propotions of the ammount given to oeself or the
% other. e. g.. if the base ammount is 300 and the proportion is 1.2, then
% the payout is 300 for oneself and 360 for the other.
% - Payouts are high or low stakes. High stakes is doubled the ammount of
%   low stakes (while the proportion between Option A and B is kept
%   constant)

BASE_VALUE  = 300;
shuff = @(x) x(randperm(numel(x))); % shuffle

stake     = repmat({'l', 'l', 'l', 'l', 'h', 'h', 'h', 'h', ...
             'l', 'l', 'l', 'h', 'h', 'h', ...
             'l', 'l', 'h', 'h', ...
             'l', 'l', 'h', 'h'}, 1, 2)';
ratioA    = repmat([1.2, 1.25, 2, 3, 1.2, 1.25, 2, 3, ...
             1.2, 1.2, 1.2, 1.2, 1.2, 1.2, ...
             1.2, 1.2, 1.2, 1.2, ...
             1.2, 1.2, 1.2, 1.2], 1, 2)';
ratioB    = repmat([1.2, 1.25, 2, 3, 1.2, 1.25, 2, 3, ...
             1.25, 2, 3, 1.25, 2, 3, ...
             1.25, 2, 1.25, 2, ...
             1.25, 2, 1.25, 2], 1, 2)';
symmetry  = repmat({'s', 's', 's', 's', 's', 's', 's', 's', ...
             'a', 'a', 'a', 'a', 'a', 'a', ...
             'a', 'a', 'a', 'a', ...
             'a', 'a', 'a', 'a'}, 1, 2)';
mx_payout = repmat([cellstr(repmat('own_other', 8, 1)); ...
             cellstr(repmat('own_other', 6, 1)); ...
             cellstr(repmat('all_own', 4, 1)); ...
             cellstr(repmat('all_other', 4, 1))], 2, 1);
AvsB      = [shuff([zeros(4,1); ones(4,1)]); ...
             shuff([zeros(3,1); ones(3,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(4,1); ones(4,1)]); ...
             shuff([zeros(3,1); ones(3,1)]); ...
             shuff([zeros(2,1); ones(2,1)]); ...
             shuff([zeros(2,1); ones(2,1)])];
            
stake_value = ismember(stake, 'h') + 1;
[A_own, A_other, B_own, B_other] = deal(nan(numel(stake_value),1));

for k = 1:numel(A_own)
    switch mx_payout{k}
        case 'own_other'
            A_own(k)   = BASE_VALUE * stake_value(k)  .* ratioA(k);
            A_other(k) = BASE_VALUE * stake_value(k);
            B_own(k)   = BASE_VALUE * stake_value(k);
            B_other(k) = BASE_VALUE * stake_value(k)  .* ratioB(k);
        case 'all_own'
            A_own(k)   = BASE_VALUE * stake_value(k)  .* ratioA(k);
            A_other(k) = BASE_VALUE * stake_value(k);
            B_own(k)   = BASE_VALUE * stake_value(k) .* ratioB(k);
            B_other(k) = BASE_VALUE * stake_value(k);  
        case 'all_other'
            A_own(k)   = BASE_VALUE * stake_value(k);
            A_other(k) = BASE_VALUE * stake_value(k) .* ratioA(k);
            B_own(k)   = BASE_VALUE * stake_value(k);
            B_other(k) = BASE_VALUE * stake_value(k) .* ratioB(k);
    end
    switch AvsB(k)
        case 0
            OptionA_own(k)   = A_own(k);
            OptionA_other(k) = A_other(k);
            OptionB_own(k)   = B_own(k);
            OptionB_other(k) = B_other(k);
        case 1
            OptionA_own(k)   = B_own(k);
            OptionA_other(k) = B_other(k);
            OptionB_own(k)   = A_own(k);
            OptionB_other(k) = A_other(k);
    end
end

payoff1 = table(stake, AvsB, ratioA, ratioB, symmetry, ...
    OptionA_own, OptionA_other, OptionB_own, OptionB_other);

payoff.AvsB = categorical(payoff.AvsB,0:1,{'A' 'B'});

payoff2 = table(stake, AvsB, ratioA, ratioB, symmetry, ...
    OptionA_own, OptionA_other, OptionB_own, OptionB_other);

