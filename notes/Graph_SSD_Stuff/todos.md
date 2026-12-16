# Current TODOs
1) I want to better understand decoding and this tradeoff with space and compression quality
2) I wanted to get a synthetic graph tool

Okay so 2 is done and I think 1 is more or less understood?
* You basically can just do StreamVByte and I don't think you can do much better
    * Adding webgraph style references with bounded linking gets like half the space on web graphs but not in general
* And I'm not sure that this direct correspondence between space usage and speed matters in general
    * Oh this is something I could test okay I'll do that


* Idea: we basically only need to come up with efficient ways to do edge primitives:
	* everything operating on vertices can be done in memory unless the function call depends on edges (not sure if this is common)
* Can we do something cool with precomputing constant space per-vertex information
	* some useful statistic for multi-ssd edge primitives, i dont know maybe clustering type stuff