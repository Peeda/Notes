#import "@preview/touying:0.7.4": *
#import themes.metropolis: *

// #set text(font: "Fira Sans")
// #show math.equation: set text(font: "Fira Math")
#set text(font: "New Computer Modern Sans")
#set list(spacing: 1em)
#set par(spacing: 1em)

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  footer: self => self.info.institution,
  config-info(
    title: [Locality Exists in Graph Processing: Workload Characterization on an Ivy Bridge Server],
    subtitle: [],
    author: [Peter Chen],
    date: datetime.today(),
    institution: [],
  ),
  // config-common(handout: false)
)

// okay what's the argument again? just that we get this good
// effect of cache hits which has this side effect of fewer MLP
// we're latency bound (explain what that means)
// this isn't alleviated by more threading, you gotta get a new processor
// what does this tell us about when we'd expect integer compression to help
// ios behave differently than reads, and our picture is more complex
// since we have reads and ios competing for the bandwidth

#title-slide()
== The Argument of the Paper
- Claim: graph programs are unexpectedly local, which implies a failure to use bandwidth fully
  - More cache hits means fewer reads going out to ram as a side effect
  - Our memory usage is *latency-bound*: the reorder buffer has few reads in it so the CPU can't send out many reads
== Microbenchmark, and other results
- parallel pointer chasing microbenchmark to see how many reads a single core can have
- we don't reach this amount of MLP in graph programs, run with one core
#image("beamer_fig1.png")
- High IPM (spread out reads) implies low MLP and high IPC, low IMP is reverse
- CPU and bandwidth aren't, on their own, bottlenecks
== Claims
#image("beamer_fig2.png")
1. Graph programs are not memory bound as people suggest
// #pause
2. Graph programs are not random, they actually have locality and high cache hit rates
// #pause
3. Low MLP (memory level paralellism, so number of reads in flight) is the cause
== Caveats
- They use benchmarks to argue that the size of the reorder buffer is crucial
  - Later papers had used simulators to change ROB size, didn't matter!
  - Agree that low MLP is the issue, but claim it's really about chains of dependent reads
- Later papers point out that only key parts of graph workloads are local
  - Edgemaps are probably local but vertex chasing will not be
== Recap and thoughts
- Graph programs are not memory bound is probably true
  - The benchmarks I did later generally don't use all of the bandwidth
#pause
- The second claim (graph codes are local) is probably too general?
  - I didn't measure this one
  #pause
- The third claim (it's ROB size/low MLP that causes low usage) is also questionable
  - because of the papers mentioned before
== What does this tell us about the Multi-SSD setting
- I think the main takeaway is:
  - Graph program seem not to always use all of the bandwidth, that alone implies that Multi SSD versions should be able to have competitive performance
- The locality stuff and reorder buffer idea doesn't seem to be true
= The Decoder Experiments
== Question
- Question: how come the decoders only seem to speed up programs only sometimes?
== Results on Kernels
- Adding all neighbor weights (should be bandwidth bound)
#pause
- do a lot of computations per neighbor (should be CPU bound)
#pause
- do dependent reads/pointer chasing per neighbor (should be latency bound)
#pause
- Results: the bandwidth bound ones depend on the decode speed:
  - The provided decoders are actually slower on baldr
  - StreamVbyte, when backported, is faster, but only with 128 threads
    - The decode time is a little under the time to read an uncompressed edge
  - And it doesn't seem to change perf on the other two
== Results on Algorithms
- Basically the same picture which makes sense
#pause
- but it's not so precise to characterize an algorithm as just "bandwidth/cpu/latency" bound
#image("Screenshot 2026-12-08 at 7.40.06 PM.png")
== SSDs
- I also did a version of this experiment on the SSDs code
#pause
- There it seems like you always get a speedup but it's smaller for Pagerank than BFS
  - it's like 3x for BFS, 10 percent for Pagerank
#pause
== Conclusion on decoders
- Okay so maybe you think of it just like:
  - Decoders help when the time to decode an edge can be hidden
#pause
  - Here hidden doesn't just mean that we have spare CPU cycles
  - time to decode an edge is shorter than the time to read an uncompressed
- and this depends on the machine
= Conclusion
- Graph Codes are Local paper
  - probably not local, but maybe latency boundedness is real
#pause
- Decoders:
  - Help only in bandwidth bound programs, speedup according to decode cost and byte savings
  - and we save even more in the Multi-SSD setting because reading an edge is more costly
- But this is all very machine, graph, and algorithm dependent
#pause
  - Is there a way to make things less complicated?
= Also
- I asked Claude to implement all of the GBBS primitives for Multi-SSD pointing it at the BFS code
  - the results are within 3 times everywhere but this is not using streamvbyte
  - the in memory version is not compressed, but that's fine? streamvbyte isn't more than 1.5 times faster than uncompressed
