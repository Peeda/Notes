# Ideas from meeting with Tyler, and meeting the week before
- Generalize the L_rho loss calculations to the case where margins aren't equal and opposite but are still bimodal, so parameterize over gamma^+, gamma^- instead of their average
    - This could let us track dynamics more generally?
- We could maybe do an analysis that only tracks the averages
    - This seems hard to me though, since the easiest way to say something about components is neuron by neuron gradients
- Does the Phase 1a norm ordering stay roughly fixed?
- Could we same something more precise in Phase I about sig/opp norms?
    - An exact dependence on w_sp instead of absorbing the probability
    - Give a lower bound for a deterministic trajectory conditioned on the good event
- Phase II has neuron interactions, independence isn't going to hold
    - we only use this p >> logd lower bound for the balance though
    - Maybe we could track gamma^+, gamma^- for p=4
    - This can learn xor in isolation, by ignoring the third coordinate
        - Maybe we could get some weird network where the spurious part cancels, leaving the optimal network?
- There was some talk of how important initialization is, and whether we could include a good event for a decent amount of mass landing in one of the subspacess we care about
# Open TODOS:
## Theory work, in order of importance/excitingness
- p=4 analysis
    - understand the gronwall stuff and continuous time argument
    - track whether this "well calibratedness" holds
        - It's too weird to just be a coincidence that a purely spurious predictor sends w_sp -> infinity but somehow including signal holds it back at learning the true conditional distribution
	* update: the appendix thing is NOT a p=2 proof it's just a proof on two variables, think of it like p=1 or making very strong assumption on the means
		* So maybe we could get a maximally accurate p=2 thing? or p=4? tracking each thing in particular? maybe it's not any easier than saying something for any neuron
- Generalize the L_rho losses
- Lower bound sig/opp recurrences
- Think about parameterizing over epsilon, the gap from 0 in 1 - lambda - sigmoid(margin)
- The wsp Phase II recurrence needs 1-lambda-sigmoid(margin) >> 1/log(d) or something to absorb lower order terms, rerun the argument with these guys explicit
## Experimental work
- check whether the norm ordering is fixed
