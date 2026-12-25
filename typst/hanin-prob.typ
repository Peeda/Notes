#import "notes-template.typ": *
#show: notes.with(
  title: [Probability for Modern Machine Learning],
  kicker: [Notes on],
  by: [taught by Boris Hanin],
)
= Lectures 1,2 - Gaussians
== Misc Facts
- Recovery, derivatives, isometry, characteristic function properties for Fourier transforms
- Dominated convergence, Fatou, differentiation inside expectation, Fubini

#definition(title: [characteristic function])[
  $phi_X (xi) = EE_X [e^(-i X dot xi)]$ is the characteristic function of a random variable $X$
]
- Note we're integrating over the unit disc ($X dot xi$ is real so $-i X dot xi$ is purely imaginary) so this is always defined
- $phi_X (0) = EE_X [e^0] = 1$, $phi_X (-xi) = overline(phi_X (xi))$ as negating $xi$ negates the angle of $e^(-i X dot xi)$

#definition(title: [Gaussians])[
  For $mu in RR^d, Sigma in RR^(d times d)$ symmetric we say $X ~ N(mu, Sigma)$ if
  $ phi_X (xi) = exp(-i mu dot xi - 1/2 xi^top Sigma xi) $
]
note this is like the Gaussian MGF $exp(mu dot v + 1/2 v^top Sigma v)$ you're just scaling $v$ by $-i$

#proposition(title: [$mu, Sigma$ are the mean, covariance])[
  If $X ~ N(mu, Sigma)$ then $EE abs(X)^2 < oo, EE[X_j] = mu_j, EE[(X_j - mu_j) (X_k - mu_k)] = Sigma_(j k)$.
]
#proof[
  We first consider the derivatives of the characteristic function and will justify later that these give the moments we are interested in, recall $phi_(X) (xi) = exp(-i mu dot xi - 1/2 xi^top Sigma xi)$ and for notation define $phi_X (xi) =: exp(psi(xi))$.

  $
    partial_j phi_X (xi) = e^(psi(xi)) (partial_j [-i mu dot xi - 1/2 xi^top Sigma xi]) \
    = e^(psi(xi)) (partial_j [sum_k -i mu_k xi_k - 1/2 sum_(k,ell) Sigma_(k l) xi_k xi_ell]) \
    = e^(psi(xi)) (partial_j [sum_k -i mu_k xi_k - 1/2 (sum_k Sigma_(k k) xi_k^2 + 2 sum_(k < ell) Sigma_(k l) xi_k xi_ell)])
    = e^(psi(xi)) (-i mu_j -sum_i xi_i Sigma_(i j))
  $
  so $partial_j phi_X (xi) |_(xi = 0) = -i mu_j$. We also have
  $
    partial_j partial_k phi_X (xi) = e^(psi(xi)) (partial_j partial_k psi(xi) + partial_j psi(xi) dot partial_k psi(xi)) \ \
  $
  and evaluating at zero gives $-Sigma_(j k) - mu_j mu_k$. \ \
  To see that these give the mean and covariance of $X$ you first justify that you're allowed to differentiate under the expectation and then you have the standard identities for characteristic functions via this domination by an integrable random variable thing which first requires justifying the existence of the second absolute moment; I'll skip this for now to be honest
  TODO: do this
]

#proposition(title: "Affine Images")[
  Let $X ~ N(mu, Sigma)$ and let $A in RR^(m times d), b in RR^(m)$, then $A X ~ N(A mu + b, A Sigma A^top)$.
]
#proof[
  This follows from inspecting the characteristic function and observing how the linear transformation $X arrow.bar A X + b$ interacts with the inner product; we have that
  $
    phi_(A X + b) (xi) = EE_X [e^(-i (A X +b) dot xi)] = e^(-i b dot xi) EE_X [e^((-i X) dot A^top xi)] = e^(-i b dot xi) phi_(X) (A^top xi) \ \
    = exp(-i(A mu + b) dot xi - 1/2 xi^top A Sigma A^top xi)
  $
  which implies $A X + b ~ N(A mu + b, A Sigma A^top)$ by definition.
]
As a corollary note that some gaussian $X$ will be distributionally invariant under a transformation when $A mu + b = mu, A Sigma A^top = Sigma$ so for example when $mu=0, Sigma = I_d$ and we apply some orthogonal matrix $O$ we get $O X ~ N(0, O I_d O^top)$ where $O I_d O^top = O O^top = I_d$.
#proposition(title: "Gaussians are the random vectors with Gaussian projections")[
  $X ~ N(mu, Sigma)$ if and only if $forall v in RR^d, v dot X ~ N(v dot mu, v^top Sigma v)$.
]
#proof[
  The forwards direction is just using that linear transformations of Gaussians are still Gaussian by choosing $A = v^top$; for the other direction we will show that by knowing the projections of $X$ are Gaussian we can show the characteristic function is $exp$ of the desired quadratic. Let $u:=xi slash norm(xi)$, we have
  $
    EE_X [e^(-i X dot xi)] = EE_X [e^(-i (X dot u)norm(xi))] = phi_(X dot u) (norm(xi)) = exp(-i(mu dot u)norm(xi) - norm(xi)^2u^top Sigma u) \
    = exp(-i mu dot xi -1/2 xi^top Sigma xi)
  $
  which gives that $X ~ N(mu, Sigma)$. Put another way you can think of the characteristic function as first projecting the random vector and then considering the scalar characteristic function with $norm(xi)$ playing the role of the real valued input, so if we know every projection is of the form we want then using linearity establishes the vector is gaussian.
]
