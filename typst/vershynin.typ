#import "notes-template.typ": *
#show: notes.with(
  title: [High-Dimensional Probability],
  kicker: [Notes on],
  by: [by Roman Vershynin],
)

= Chapter One Exercises
== 1.1
Let $T = {v_1,...,v_n} subset RR^d$ and consider two points on $"conv"(T)$ written as $sum_(i=1)^n p_i v_i$, $sum_(i=1)^n q_i v_i$ for $p,q in RR^n$ such that $p_i, q_i >= 0, sum p_i = sum q_i = 1$. \ \
Then for $lambda in [0,1]$ we have that
$
  lambda sum_(i=1)^n p_i v_i + (1-lambda) sum_(i=1)^n q_i v_i = sum_(i=1)^n (lambda p_i v_i + (1-lambda) q_i v_i) = sum_(i=1)^n (lambda p_i + (1-lambda)q_i)v_i \
  = sum_(i=1)^n (lambda p + (1-lambda)q)_i v_i
$
where $lambda p_i + (1-lambda) q_i >= 0$ and $sum_(i=1)^n lambda p_i + (1-lambda) q_i = lambda sum_(i=1)^n p_i + (1-lambda)sum_(i=1)^n q_i = 1$ and so the above is within the convex hull.
== 1.2
Let $f_1,...f_n$ be convex functions $K -> RR$ for a convex set $K$. Fix some $u,v in K$ and define $g(v) = max_(i in [n]) f_i (v)$; we claim that
$ alpha g(u) + (1-alpha)g(v) >= g(alpha u + (1-alpha)v). $
To see this observe that
$
  g(alpha u + (1-alpha) v) = max_(i in [n]) f(alpha u + (1-alpha) v) \
$
and let $f^*$ be the maximizer of $f(alpha u + (1-alpha) v)$, by convexity we have
$
  <= alpha f^*(u) + (1-alpha)f^*(v) \
  <= alpha g(u) + (1-alpha) g(u)
$
as desired.
== 1.3
=== A
Let $K$ be a convex set, we claim that $f: K -> RR$ is convex if and only if for any $m in NN$, vectors $x_1,...,x_m in K$, and any $lambda in RR^m$ such that $lambda_i >= 0$ and $sum lambda_i = 1$, we have
$ f(sum_(i=1)^m lambda_i x_i) <= sum_(i=1)^m lambda_i f(x). $ \
Noting the case $m=2$ corresponds to our definition of convexity and $m=1$ is trivial, it suffices to show that convexity (the $m=2$ case) implies the above condition. We proceed by induction, noting that $m in {1,2}$ are our base cases. \ \
Supposing the property holds for convex combinations of $n-1$ vectors, we have
$
  f(sum_(i=1)^n lambda_i x_i) = f(lambda_1 v_1 + sum_(i=2)^n lambda_i v_i) = f(lambda_1 v_1 + (1-lambda_i) sum_(i=2)^n lambda_i/(1-lambda_1) v_i) \
  <= lambda_1 f(v_1) + (1-lambda_1) f(sum_(i=2)^n lambda_i/(1-lambda_1) v_i)
$
where $sum_(i=2)^n lambda_i = 1-lambda_1$ so the second term corresponds to a convex combination of $n-2$ vectors, allowing us to apply the inductive hypothesis as follows:
$
  <= lambda_1 f(v_1) + (1-lambda_1) sum_(i=2)^n lambda_i/(1-lambda_1) f(v_i) = lambda_1 f(v_1) + sum_(i=2)^n lambda_i f(v_i) = sum_(i=1)^n lambda_i f(v_i)
$
as desired.
=== B
Because our random vector $X$ takes only finitely many values we can write our expectations as convex combinations and apply the above to get
$
  f(EE X) = f(sum lambda_i v_i) <= sum lambda_i f(v_i) = EE[f(X)].
$

Note to self: okay so for convex functions you move the function inside the expectation and get $<=$ so think like $(EE X)^2 <= EE X^2$ which agrees with variance being $>=0$ always
== 1.4
Let $f$ be convex and $T subset RR^n$. We claim that
$ sup_(x in "conv"(T)) f(x) = sup_(x in T) f(x). $
Noting that $T subset.eq "conv"(T)$ it suffices to show that taking the convex hull doesn't increase the supremum, so we claim $sum_(x in "conv"(T)) f(x) <= sup_(x in T) f(x)$. Let $x_0 in "conv"(T)$, it suffices to show $f(x_0) <= sup_(x in T) f(x)$. This is clearly true for $x in T$, the point is to show that taking convex combinations can't increase the value of a convex function. \ \
Because $x_0$ lies in the convex hull we can find $lambda$ such that $x_0 = sum lambda_i x_i$ such that
$
  f(x_0) = f(sum_(i=1)^n lambda_i x_i) <= sum_(i=1)^n lambda_i f(x_i) <= sum_(i=1)^n lambda_i sup_(x in T) f(x) = sup_(x in T) f(x)
$
as desired.
== 1.5
We proceed by induction over $d$, at a high level our approach will be to find a suitable convex combination for all but the last dimension, then use the $d=1$ case to interpolate the final coordinate while preserving the others. When $d=1$ we can take, for any $x in [-1,1]$, $alpha = (1+x)/2$ such that $alpha(1) + (1-alpha)(-1) = 2alpha - 1 = x$. \ \
Considering some $x in RR^(d+1)$ let $overline(x) in RR^(d)$ be its first $d$ coordinates; by induction we can find a convex combination $lambda$ such that
$ overline(x) = sum_(i) lambda_i v_i $
for $v_i in {-1,1}^d$. For each $v_i$ let $v_i^+, v_i^- in RR^(d+1)$ be the corresponding vector with $1,-1$ appended in entry $d+1$, and consider the $d+1$ dimensional vector
$ sum_i alpha(lambda_i v_i^+) + (1-alpha)(lambda_i v_i^-) $
where $alpha$ is chosen so that $alpha(1) + (1-alpha)(-1) = x_d$. For $k in [d]$ the $k$th entry of the above vector equals $overline(x)_k = x_k$ as $v_(i,k)^+ = v_(i,k)^- = v_(i,k)$ by construction and so each term of the above summation equals the corresponding term in the sum $sum_i lambda_i v_i$. For $k=d+1$ the above sum becomes
$ sum_(i) alpha lambda_i (1) + (1-alpha)lambda_i (-1) = sum_i lambda_i (2 alpha - 1) = x_d sum_i lambda_i = x_d $
and so the above vector equals $x$. We finally note that this is a convex combination as we are splitting each $lambda_i$ into $alpha lambda_i + (1-alpha) lambda_i$ terms for $v_i^+, v_i^+$ so adding all of these coefficients recovers $sum_i lambda_i = 1$ with all terms non-negative.
== 1.6
#let sgn = math.op("sgn")
We will start from the observation that any vector of $ell_1$ norm at most one can be interpreted as a weighted sum of basis vectors with total weight summing to at most one, with each dimension choosing either $e_i,-e_i$ depending on $sgn(x_i)$. From there we simply rescale the mass used in each dimension according to the $ell_1$ norm of $x$ to form a convex combination. \ \
For $x in B_1^n$ such that $sum_(i=1)^d abs(x_i) <= 1$ we can write
$
  x = sum_i abs(x_i) (sgn(x_i)e_i) + frac(abs(x_i) (1-norm(x)_1), 2norm(x)_1) (sgn(x_i) e_i) + frac(abs(x_i) (1-norm(x)_1), 2norm(x)_1) (-sgn(x_i) e_i)
$
where the equality follows from the fact the last two terms of each summand cancel. We proceed to check that the above weights define a convex combination; we first observe that the weight associated with each vector $plus.minus e_i$ is clearly nonnegative so it suffices to show they sum to one. We have that
$
  sum_i abs(x_i) + frac(abs(x_i) (1-norm(x)_1), 2norm(x)_1) + frac(abs(x_i) (1-norm(x)_1), 2norm(x)_1) = sum_i abs(x_i) + frac(abs(x_i) (1-norm(x)_1), norm(x)_1) = sum_i (abs(x_i))/(norm(x)_1) = 1/norm(x)_1 sum_i abs(x_i) = 1
$
as desired.
== 1.7
We bound the probability of an isolated vertex in $G(n,p)$ for $n ~ "Poi"(lambda)$ with
$ <= sum_k e^(-lambda) lambda^k/(k!) k(1-p)^(k-1) $
and you can show this is at most $1 slash lambda$ by combining terms, reindexing and applying the Taylor series expansion for $exp$ and using the assumption on $p$.
== 1.8
This is the classic probabilistic method proof bounding the diagonal Ramsey number you can either just do that then invert the bound to show there are no big independent sets or directly plug in and manipulate to get the results, the relevant fact is that the probability of there being some independent set of size $k$ is at most $binom(n, k) (1/2)^(binom(k, 2))$.
== 1.9
This is the same calculation as before, the probability of an isolated vertex is at most
$
  n(1-frac((1+epsilon)ln(n), n))^(n-1) <= n dot n^(-frac((1+epsilon)(n-1), n)) ~ n/n^(1+epsilon) = 1 slash n^epsilon = o(1).
$
