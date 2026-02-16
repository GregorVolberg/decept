% citation from Zhu et al 2014
%These games capture a core dilemma involved in honest behavior where interests of the signaler conflict with those of the signal receiver, such as that of a seller (signaler) choosing to either truthfully disclose or misrepresent information about a product's quality, which has direct monetary consequences for the buyer (signal receiver).

%To isolate effect of honesty, message and choice conditions. Message incluces proposing a trade to a receiver; choice is choosing a trade without informing (and potentially misleading) receiver.


Ms = 12; % monetary payoff for self
Mo = 5;  % monetary payoff for other
I  = 0;  % Indicator function: 1 if dishonest, 0 if honest

% utility is three-parameter function
alpha = xy; % relative weight of payoff for self and other (large alpha means higher weight on own payoff)
rho   = xy; % "elasticity of substitution". Assumed to be constant across levels of Ms and Mo. Wie austauschbar Mo und Ms sind (?)
            % see https://www.econgraphs.org/textbooks/intermediate_micro/scarcity_and_choice/preferences_and_utility/indifference_curves_mrs
            % seems to be the "marginal rate of substitution". 
delta = xy; % biasing effect of honesty concerns. Degree to which honesty reduces self-interested motives

% for utility functions see 
% https://www.econgraphs.org/textbooks/intermediate_micro/scarcity_and_choice/preferences_and_utility/utility_functions
% there are also nested versions of the utility functions (with two or
% three factors)

% Zhu et al 2014 use the log likelihood function for parameter estimation
% P_it (but what is the binary output here and what is i and t?)

% for modelling see R package https://cran.r-project.org/web/packages/micEconCES/micEconCES.pdf

% what is missing is a parameter for social costs
% Think about if feedback (e. g., whether recipient accepted the deal) can
% be included in the experiment. This could depend on how trustful
% (correct) the messages from the sender were.
