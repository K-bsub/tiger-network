# References

*(2026-12-01, task 21.5 (uv1, rf1, rg1): each entry gets a note "Verified
<date>: <the record>" or "Not verified: <the reason>". A record was read
through a search tool (the snippets of the record page) unless the note
names a PDF file of the project. The story site lists the verified entries
only (uv1).)*

*(2026-12-01, batch 2 of task 21.5: no note includes a check for a
retraction or a correction notice at a registry. Crossref and the PubMed
E-utilities refuse the tools of this chat. No record that was read shows
such a notice.)*

*(2026-12-02, batch 3 of task 21.5: a PubMed connector of this chat gives
the publication types of a paper in PubMed. A note "PubMed shows no
retraction type" comes from it; the connector does not show the links to
errata. rc1: a check of all DOIs at Crossref at the end of the reference
check, run by the author.)*

*(2026-12-03, rc1 of task 21.5: `scripts/check_dois.R` asked Crossref,
DataCite and the doi.org handle service about the 89 DOIs of this file (run
by the author). 87 resolve; for each, the title and the first author agree
with the entry. In 14 entries the year of the record is one year before the
year of the entry: the paper was online before its issue, and the entry
gives the year of the issue. Notices: a correction to Singh et al. 2015 and
a correction to Theobald et al. 2025, both for figures only. Not found:
10.2307/2346101 (named in a note) and a Taylor & Francis address that is
not a DOI. No retraction and no expression of concern.)*

*(2026-12-04, rl2 of task 21.5: the first line of each entry is a tag, an
HTML comment `<!-- ref: <type> -->`. The type is the group of the entry in
the list of the Data page: `paper` (papers, reports, books and pages of
organisations), `data` (data sets), `software` (software and
documentation), `news` (news and web articles) or `forum` (forum posts and
user answers, rf1). `dup`: the list gives the work through another entry
(the same document, so each work is in the list once). STEP 18.1 of
`scripts/11_build_site.R` writes the list from the verified entries (uv1),
the citation only: the text before the first note. A new entry needs a tag
and a note "Verified <date>" or "Not verified"; else the run stops.)*

## Tiger population and landscape

<!-- ref: paper -->
Qureshi, Q., Jhala, Y.V., Yadav, S.P., & Mallick, A. (Eds.). (2023). *Status
of tigers, co-predators and prey in India, 2022*. National Tiger Conservation
Authority, Government of India, New Delhi, and Wildlife Institute of India,
Dehradun. ISBN 81-85496-92-7. *(Verified 2026-12-01 against the citation
page of the report that the project uses, `data/raw/ntca/Tiger_Status_2022.pdf`,
and the summary page of WII. Corrected: the entry gave "Jhala, Y.V., Qureshi,
Q., Nayak, A.K., et al." and the title "All India Tiger Estimation Report
2022".)*

<!-- ref: paper -->
Jhala, Y.V., Gopal, R., & Qureshi, Q. (Eds.). (2008). *Status of tigers,
co-predators and prey in India*. National Tiger Conservation Authority and
Wildlife Institute of India. TR08/001. *(Verified 2026-12-01 against the
citation page of `data/raw/ntca/Tiger_Status_2006.pdf`.)*

<!-- ref: paper -->
Jhala, Y.V., Qureshi, Q., Gopal, R., & Sinha, P.R. (Eds.). (2011). *Status of
the tigers, co-predators, and prey in India, 2010*. National Tiger
Conservation Authority, Government of India, New Delhi, and Wildlife
Institute of India, Dehradun. TR 2011/003. *(Verified 2026-12-01 against the
citation page of `data/raw/ntca/Tiger_Status_2010.pdf`.)*

<!-- ref: dup -->
Jhala, Y.V., Qureshi, Q., & Gopal, R. (Eds.). (2015). *The status of tigers,
copredators & prey in India 2014*. National Tiger Conservation Authority, New
Delhi, and Wildlife Institute of India, Dehradun. TR2015/021. *(Verified
2026-12-01 against the citation page of `data/raw/ntca/Tiger_Status_2014.pdf`.)*

<!-- ref: paper -->
Jhala, Y.V., Qureshi, Q., & Nayak, A.K. (Eds.). (2020). *Status of tigers,
copredators and prey in India, 2018*. National Tiger Conservation Authority,
Government of India, New Delhi, and Wildlife Institute of India, Dehradun.
ISBN 81-85496-50-1. *(Verified 2026-12-01 against the citation page of
`data/raw/ntca/Tiger_Status_2018.pdf`. These four entries replace one entry,
"Jhala, Y.V., Qureshi, Q., & Gopal, R. (Eds.). (2008–2019). Status of Tigers
in India (2006, 2010, 2014, 2018 rounds)": the editors, the titles and the
years differ by round. A summary report of 2018 has the year 2019 (Jhala,
Qureshi & Nayak; TR No./2019/05); the project uses the full report.)*

<!-- ref: paper -->
Singh, B.V.R., & Sen, A. (2015). Comparative analysis of tiger landscape
complexes and reserves in India: an evaluation of the tiger population
2006–2014. *American Research Thoughts*, 1(8), 1796–1812.
https://doi.org/10.6084/m9.figshare.1456225 *(Verified 2026-12-01 against
the paper, `data/raw/ntca/2015ART1-8BVRSinghAnjanSen.pdf`: the authors, the
title, the journal, the volume, the issue, the pages and the DOI (figshare).
Corrected: the subtitle was missing, the journal name was short, and the
issue was missing. Context only, not a data source (`data-sources.md`).)*

<!-- ref: paper -->
Gopal, R., Qureshi, Q., Bhardwaj, M., Singh, R.K.J., & Jhala, Y.V. (2010).
Evaluating the status of the Endangered tiger *Panthera tigris* and its prey in
Panna Tiger Reserve, Madhya Pradesh, India. *Oryx*, 44(3), 383–389.
https://doi.org/10.1017/S0030605310000529 · *(Reserve-specific 2006 occupancy;
secondary context only — see
outputs/tables/tbl_04_secondary_sources_2006_2010.md.)*
*(Verified 2026-12-01: the record and the article PDF of the publisher
(Cambridge Core): the authors, the title, Oryx 44(3), 383–389, the DOI.)*

<!-- ref: paper -->
Jhala, Y.V., Qureshi, Q., & Gopal, R. (2011). Can the abundance of tigers be
assessed from their signs? *Journal of Applied Ecology*, 48, 14–24.
https://doi.org/10.1111/j.1365-2664.2010.01901.x · *(Method behind the 2010
double-sampling; source-population scale, not per-reserve.)*
*(Verified 2026-12-01: the article PDF and the record of the British
Ecological Society: the authors, the title, the journal, 48, 14–24, the
DOI.)*

<!-- ref: paper -->
Harihar, A., Chanchani, P., Pariwakam, M., Noon, B.R., & Goodrich, J. (2017).
Defensible inference: questioning global trends in tiger populations.
*Conservation Letters*, 10(5), 502–505. https://doi.org/10.1111/conl.12406 ·
*(Documents non-comparability of 2006/2010 vs 2014+ estimates — supports
Decision 6.)* *(Verified 2026-12-01: the article PDF and a library record: the
authors, the title, the journal, 10, 502–505, the DOI; the issue number 5 was
not seen. Corrected: the entry gave the co-authors "Pandav, B., MacMillan,
D.C., et al.", who are not authors of this paper; the DOI is added.)*

<!-- ref: paper -->
Wikramanayake, E., Dinerstein, E., Seidensticker, J., et al. (2011). A
landscape-based conservation strategy to double the wild tiger population.
*Conservation Letters*, 4(3), 219–227.
https://doi.org/10.1111/j.1755-263X.2010.00162.x *(Verified 2026-12-01: the
records of the Smithsonian and of the University of New England: the authors,
the title, the journal, 4(3), 219–227, the DOI (added).)*

## Tiger ranging and connectivity (Decision 11)

<!-- ref: paper -->
Naha, D., Jhala, Y.V., Qureshi, Q., Roy, M., Sankar, K., & Gopal, R. (2016).
Ranging, activity and habitat use by tigers in the mangrove forests of the
Sundarban. *PLOS ONE*, 11(4), e0152119.
https://doi.org/10.1371/journal.pone.0152119 · *(Resident female mean home
range 56.4 km² (95% fixed kernel); review of small female ranges ~10 km² in
high-prey sites; tiger movement across water channels — about five channels
> 30 m crossed per day, channels > 400 m rarely crossed, one 800 m crossing.
Decision 11: buffer width, threshold. Decision 14: water values, the
Sundarban water region, mangroves. Decision 18: the 5 km route tolerance.)*
*(Verified 2026-12-01: the record of PubMed Central: the authors, the title,
PLOS ONE 11(4), e0152119, the DOI.)*

<!-- ref: paper -->
Sarkar, M.S., Ramesh, K., Johnson, J.A., et al. (2016). Movement and home range
characteristics of reintroduced tiger (*Panthera tigris*) population in Panna
Tiger Reserve, central India. *European Journal of Wildlife Research*, 62(5),
537–547. https://doi.org/10.1007/s10344-016-1026-9 · *(Mean annual female home
range 73.6 km², male 132.7 km². Decision 11: buffer width and threshold.
Decision 18: the 5 km route tolerance, with Naha et al. 2016.)*
*(Verified 2026-12-01: two library records: the authors, the title, the
journal, 62(5), 537–547, the DOI; the issue is added.)*

<!-- ref: dup -->
Yumnam, B., Jhala, Y.V., Qureshi, Q., et al. (2014). Prioritizing tiger
conservation through landscape genetics and habitat linkages. *PLOS ONE*,
9(11), e111207. https://doi.org/10.1371/journal.pone.0111207 · *(Least-cost
corridors between central-Indian tiger reserves, buffered by 1.5 km as the
minimal corridor. Decision 11: a narrower buffer, considered and rejected.)*
*(Verified 2026-12-01: the record of PubMed Central: the authors (eight),
the title, PLOS ONE 9(11), e111207, the DOI.)*

<!-- ref: paper -->
Hussain, Z., Ghaskadbi, P., Panchbhai, P., Govekar, R., Nigam, P., & Habib, B.
(2022). Long-distance
dispersal by a male sub-adult tiger in a human-dominated landscape. *Ecology
and Evolution*, 12(9), e9307. https://doi.org/10.1002/ece3.9307 · *(T1-C1 from
Tipeshwar: 315 km straight-line dispersal over 225 days, about 3,000 km
cumulative. Decision 17: the pair gap cap.)* *(Verified 2026-12-01: the article PDF
and the record of PubMed Central: the six authors, the title, Ecology and
Evolution 12(9), e9307, the DOI; the author list is complete now.)*

## Connectivity methods (Decision 17)

<!-- ref: paper -->
Washington Wildlife Habitat Connectivity Working Group (WHCWG). (2010).
*Washington Connected Landscapes Project: Statewide Analysis*, Appendix D.
Washington Departments of Fish and Wildlife and Transportation, Olympia, WA.
https://waconnected.org/ · *(Linkage Mapper workflow: adjacent cores in
Euclidean or cost-weighted space, a maximum Euclidean distance, cost-weighted
distance from core edges. Decision 17: pair rule, edge to edge.)* *(Verified
2026-12-01: the report and its Appendix D on waconnected.org: the citation
of the report (WHCWG 2010; Washington Departments of Fish and Wildlife, and
Transportation, Olympia, WA); Appendix D is "Linkage Modeling Algorithms"
(its file is dated 2 February 2011).)*

<!-- ref: software -->
McRae, B.H., & Kavanagh, D.M. (2011). *Linkage Mapper* (connectivity analysis
software; an ArcGIS toolbox). The Nature Conservancy, Seattle, WA. · *(Option
to drop corridors that cross a core area. Decision 17: point 2.)* *(Verified
2026-12-01: the authors, the year, the name of the software and the
organisation agree with the report of the first author to the North Pacific
LCC (2014) and with other works that cite "McRae and Kavanagh 2011" for the
toolbox. The title of the old entry, "Linkage Mapper Connectivity Analysis
Software", and a version were not seen on a record; the entry gives the name
of the software.)*

## Week-10 path extremes — literature check (2026-10-03)

*Context for the least-cost-path extremes of task 10.6 (`tbl_12_lcp_qa.csv`).
Not used for any value. Grey literature is marked.*

<!-- ref: paper -->
Sharma, R., Stuckas, H., Bhaskar, R., Rajput, S., Khan, I., Goyal, S.P., &
Tiedemann, R. (2009). mtDNA indicates profound population structure in
Indian tiger (*Panthera tigris tigris*). *Conservation Genetics*, 10(4),
909–914. https://doi.org/10.1007/s10592-008-9568-3 · *(Northern populations
carry unique haplotypes (genetic isolation); Sariska and Ranthambore are
genetically similar. Agrees with the high Sariska–Corbett / Sariska–Rajaji
costs.)* *(Verified 2026-12-01: the record of the publisher (Springer), the
Crossref record (as a search tool shows it) and a library record: the seven
authors, the title, Conservation Genetics 10(4), 909–914, the DOI; online
25 March 2008. Corrected: the entry gave the pages 909–912. The author list
is complete now.)*

<!-- ref: paper -->
Sharma, R., Stuckas, H., Bhaskar, R., Khan, I., Goyal, S.P., & Tiedemann, R.
(2011). Genetically distinct population of Bengal tiger (*Panthera tigris
tigris*) in Terai Arc Landscape (TAL) of India. *Mammalian Biology*, 76(4),
484–490. https://doi.org/10.1016/j.mambio.2010.10.005 · *(A TAL/Buxa
haplotype absent elsewhere; Chitwan distinct from TAL. Agrees with the
Sariska–Terai costs.)* *(Verified 2026-12-01: a library record and the
record of the publisher (Springer): the six authors, the title, Mammalian
Biology 76(4), 484–490, the DOI. The author list is complete now.)*

<!-- ref: paper -->
Johnsingh, A.J.T., Ramesh, K., Qureshi, Q., David, A., Goyal, S.P., Rawat,
G.S., Rajapandian, K., & Prasad, S. (2004). *Conservation status of tiger
and associated species in the Terai Arc Landscape, India*. RR-04/001.
Wildlife Institute of India, Dehradun. viii + 110 pp.
https://digitalrepository.wii.gov.in/handle/123456789/1334 ·
*(Indian TAL highly fragmented; tiger habitat in nine blocks. Agrees with the
high Valmiki–Dudhwa cost.)* *(Verified 2026-12-01: the record of the WII
digital repository (2004, WII, Dehradun), the title page of the report PDF
in the same repository (RR-04/001, March 2004, viii + 110 pp.) and the
publication list of WII (eight authors). The author list is complete
now.)*

<!-- ref: paper -->
Yadav, H., Jhala, Y.V., Qureshi, Q., Vattakaven, J., & Borah, J. (2014).
*Tigers of the Transboundary Terai Arc Landscape: Status, distribution and
movement in the Terai of India and Nepal*. National Tiger Conservation
Authority, Government of India, and Department of National Parks and
Wildlife Conservation, Government of Nepal. Global Tiger Forum.
https://digitalrepository.wii.gov.in/handle/123456789/1048 · *(Valmiki
connected with Chitwan; Pilibhit with Shuklaphanta; movement on the Khata and
Shuklaphanta–Tatarjanj–Pilibhit corridors. The Valmiki and Dudhwa links run
through Nepal, outside our India-only surface.)* *(Verified 2026-12-01: the
title page and the citation line of the report PDF (WWF file store), the
record of the WII digital repository (2014) and the record of the India
Environment Portal (16 September 2014, Global Tiger Forum). Corrected: the
entry gave the two agencies as the authors, WII as the publisher and no
year. The citation line of the report names five authors and the two
agencies; the report names the Global Tiger Forum as the publisher (the WII
record gives WII).)*

<!-- ref: paper -->
National Tiger Conservation Authority. *Panna Tiger Reserve* (brief note).
https://ntca.gov.in/assets/uploads/briefnote/panna.pdf (accessed
2026-10-03) · *(Corridor links with Bandhavgarh, Nauradehi and the
Chitrakoot forests of Satna; a ~30 km gap between Panna and Bandhavgarh along
the Ken and Midhassan needs restoration. Does not support the Bandhavgarh–
Panna detour.)*
*(Verified 2026-12-01: the PDF opens; its title is "Panna Tiger Reserve";
it names the corridor links and the gap of about 30 km of the note.)*

<!-- ref: paper -->
Sarkar, M.S., Niyogi, R., Masih, R.L., Hazra, P., Maiorano, L., & John, R.
(2021). Long-distance dispersal and home range establishment by a female
sub-adult tiger (*Panthera tigris*) in the Panna landscape, central India.
*European Journal of Wildlife Research*, 67(3), 54.
https://doi.org/10.1007/s10344-021-01494-2 · *(A 99 km dispersal; a major
corridor links Panna and Ranipur. Agrees with the Panna–Ranipur part of the
Bandhavgarh–Panna route.)* *(Verified 2026-12-01: two library records (one
gives the DOI and the date online, 12 May 2021): the six authors, the
title, European Journal of Wildlife Research 67(3), 54, the DOI (added).
The author list is complete now.)*

<!-- ref: paper -->
National Tiger Conservation Authority. *Kaziranga Tiger Reserve* (brief
note). https://ntca.gov.in/assets/uploads/briefnote/kaziranga.pdf (accessed
2026-10-03) · *(Corridor connectivity through the Brahmaputra island systems
with Orang and Nameri. Does not support the Nameri–Kaziranga and
Kaziranga–Orang detours.)*
*(Verified 2026-12-01: the PDF opens; its title is "Kaziranga Tiger
Reserve"; it names the connectivity through the Brahmaputra island systems
with Orang and Nameri.)*

<!-- ref: paper -->
Sagar, V., Ghosh, T., Vadar, K., Mayekar, V.K., Harihar, A., & Ramakrishnan,
U. (2026). Demographic history, geographic distance, and landscape features
shape the genetic divergence of wild tigers in northeast India. *bioRxiv*
(preprint, version 1, posted 6 June 2026). DOI 10.64898/2026.06.02.729668.
https://www.biorxiv.org/content/10.64898/2026.06.02.729668.full.pdf ·
*(Three genetic clusters: Kaziranga-Nameri, Manas, Orang; Nameri linked to
Kaziranga by riverine corridors. Preprint, not peer-reviewed.)*
*(Verified 2026-12-01: the Sciety record of the preprint: the six authors,
the title, bioRxiv, version 1, posted 6 June 2026, the DOI. The authors are
added.)*

<!-- ref: news -->
Basu, M. (2020, March 3). How Maharashtra's dam on 'Human' river threatens
tigers. *Down To Earth*.
https://www.downtoearth.org.in/news/wildlife-and-biodiversity/how-maharashtra-s-dam-on-human-river-threatens-tigers-69554
· *(News: Tadoba tigers move to Umred-Karhandla, Nagzira and Navegaon, over
100–120 km. Grey literature; partly supports the Tadoba–Pench (MH)
detour.)* *(Verified 2026-12-01: the page opens; the headline, the author
(Moushumi Basu) and the date (3 March 2020) are on the page; the page gives
the movement of 100–120 km. Corrected: the entry gave no author and no
date ("n.d.").)*

<!-- ref: news -->
Times of India (Nagpur). (2015, November 1). NH6, NH7 cut tiger corridors with
highest movement: Study. Via India Environment Portal.
https://www.indiaenvironmentportal.org.in/news-clippings/nh6-nh7-cut-tiger-corridors-with-highest-movement-study
· *(News report of Dutta et al. 2016: highest current flow includes
Nagzira–Pench. Grey literature; check the claim in the paper.)*
*(Verified 2026-12-01: the clipping page opens; the headline, the source
(Times of India, Nagpur) and the date 01/11/2015 are on the page; no author
is named. The page names Nagzira–Pench among the highest flows.)*

## Path comparison (Decision 18)

<!-- ref: paper -->
Goodchild, M.F., & Hunter, G.J. (1997). A simple positional accuracy measure
for linear features. *International Journal of Geographical Information
Science*, 11(3), 299–306. https://doi.org/10.1080/136588197242419 · *(The
buffer method. Decision 18: route overlap.)* *(Verified 2026-12-01: two
citation index records: the authors, the title, the journal, 11(3),
299–306, the DOI (added).)*

<!-- ref: paper -->
Jan, O., Horowitz, A.J., & Peng, Z.-R. (2000). Using global positioning system
data to understand variations in path choice. *Transportation Research
Record*, 1725, 37–44. https://doi.org/10.3141/1725-06 · *(The Path Deviation
Index. Decision 18: considered and rejected.)* *(Verified 2026-12-01: a
university research portal (Pure; the pages 37–44), a citation index record
(the DOI) and a reference list of the US Federal Highway Administration: the
authors, the title, Transportation Research Record 1725, 37–44, the year
2000, the DOI (added). Corrected: the entry gave the year 1999.)*

<!-- ref: paper -->
Rayfield, B., Fortin, M.-J., & Fall, A. (2010). The sensitivity of
least-cost habitat graphs to relative cost surface values. *Landscape
Ecology*, 25(4), 519–532. https://doi.org/10.1007/s10980-009-9436-7 · *(Route
position is more sensitive in fragmented landscapes and less where the matrix
is easy to cross. Decision 18: report per pair.)* *(Verified 2026-12-01: the
record of AGRIS (FAO) and a citation index record: the authors, the title,
Landscape Ecology 25(4), 519–532, the DOI (added).)*

<!-- ref: paper -->
Savary, P., Foltête, J.-C., & Garnier, S. (2022). Cost distances and least
cost paths respond differently to cost scenario variations: a sensitivity
analysis of ecological connectivity modeling. *International Journal of
Geographical Information Science*, 36(8), 1652–1676.
https://doi.org/10.1080/13658816.2021.2014852 · *(Path overlap changed more
than cost distance across cost scenarios; very different scenarios gave
highly correlated cost-distance matrices. Decision 18: route and cost
measured separately.)* *(Verified 2026-12-01: the HAL record and a library
record: the authors, the title, the journal, 36(8), 1652–1676, the year
2022 (online 2021), the DOI (added). The author version is on HAL,
hal-03508121.)*

## Reserve network (Decision 19)

<!-- ref: paper -->
Brandes, U. (2001). A faster algorithm for betweenness centrality. *Journal of
Mathematical Sociology*, 25(2), 163–177.
https://doi.org/10.1080/0022250X.2001.9990249 · *(The algorithm that
`igraph::betweenness()` cites. Decision 19 point 5.)* *(Verified 2026-12-01:
a citation index record and two library records: the author, the title, the
journal, 25(2), 163–177 (June 2001), the DOI (added).)*

<!-- ref: paper -->
Brooks, C.P. (2003). A scalar analysis of landscape connectivity. *Oikos*,
102(2), 433–439. https://doi.org/10.1034/j.1600-0579.2003.11511.x · *(Graph
built at a series of link thresholds; components become fewer as the
threshold goes up. Decision 19 point 8, the threshold scan.)* *(The statement
was read through the `grainscape` documentation only.)*
*(Verified 2026-12-01: a citation index record: the title, Oikos 102(2),
433–439, 4 July 2003, the DOI (added). The record shows no author; the
`grainscape` page and other papers cite the paper as Brooks 2003.)*

<!-- ref: paper -->
Carroll, C., McRae, B.H., & Brookes, A. (2012). Use of linkage mapping and
centrality analysis across habitat gradients to conserve connectivity of gray
wolf populations in western North America. *Conservation Biology*, 26(1),
78–87. https://doi.org/10.1111/j.1523-1739.2011.01753.x · PMID 22010832 ·
*(Shortest-path betweenness identified a minimal
network like least-cost-path mapping; current-flow betweenness identified a
diffuse network with alternative linkages. Decision 19: shortest-path
betweenness goes with least-cost paths; current-flow centrality not built.)*
*(Verified 2026-12-01: a library record and the PubMed abstract: the three
authors, the title, Conservation Biology 26(1), 78–87 (online 2011); the
PMID (added). No DOI was seen in a record.)* *(2026-12-02, batch 3: the
PubMed record gives the DOI (added). PubMed shows no retraction type.)*

<!-- ref: paper -->
Freeman, L.C. (1977). A set of measures of centrality based on betweenness.
*Sociometry*, 40(1), 35–41. https://doi.org/10.2307/3033543 · *(Definition of
betweenness. Decision 19 point 5.)* *(Verified 2026-12-01: two library
records and a ScienceOpen record: the author, the title, Sociometry 40(1),
35–41 (March 1977), the DOI (added).)*

<!-- ref: software -->
Galpern, P., & Chubaty, A. `grainscape`: `threshold()` — produce a minimum
planar graph at multiple scales (package documentation).
https://rdrr.io/github/achubaty/grainscape/man/threshold.html (accessed
2026-10-03) · *(The threshold scan as a method; source of the Brooks 2003
statement.)*
*(Verified 2026-12-01: the page opens; its title is "Produce a minimum
planar graph (MPG) at multiple scales"; it names Paul Galpern and Alex
Chubaty and cites Brooks (2003).)*

<!-- ref: software -->
igraph R package. `betweenness()` reference page.
https://r.igraph.org/reference/betweenness.html (accessed 2026-10-03) ·
*(Weights must be positive and are distances; `normalized = TRUE` divides by
(n − 1)(n − 2) / 2 with n = all vertices of the graph. Decision 19 points 2
and 5. Tested in `igraph` 1.6.0 on 2026-10-03: a zero weight stops the
call.)*
*(Verified 2026-12-01: the page opens; it requires positive weights and
reads them as distances; for an undirected graph, `normalized = TRUE` gives
2B / ((n − 1)(n − 2)); it cites Brandes (2001).)*

<!-- ref: paper -->
Joshi, A., Vaidyanathan, S., Mondol, S., Edgaonkar, A., & Ramakrishnan, U.
(2013). Connectivity of tiger (*Panthera tigris*) populations in the
human-influenced forest mosaic of central India. *PLoS ONE*, 8(11), e77980.
https://doi.org/10.1371/journal.pone.0077980 · *(Six protected areas, 55
tigers: connectivity affected by human settlements, road density and
host-population tiger density, not by distance between populations; dispersal
on the order of 650 km from assignment tests. Decision 19 point 1: no
threshold. Read from the abstract.)*
*(Verified 2026-12-01: the record of PubMed Central and two library
records: the five authors, the title, PLoS ONE 8(11), e77980, the DOI;
PMID 24223132.)*
*(2026-12-02, batch 3: PubMed shows no retraction type.)*

<!-- ref: software -->
NetworkX. `edge_betweenness_centrality` (documentation, version 1.9.1).
https://networkx.org/documentation/networkx-1.9.1/reference/generated/networkx.algorithms.centrality.edge_betweenness_centrality.html
(accessed 2026-10-03) · *(Zero edge weights can give an unlimited number of
equal-length paths. Decision 19 point 2: the reason for no zero weight.)*
*(Verified 2026-12-01: the page opens; its title is
"edge_betweenness_centrality (NetworkX 1.9.1 documentation)"; its notes
require edge weights greater than zero, because a zero weight can give an
infinite number of equal-length paths.)*

<!-- ref: paper -->
Urban, D., & Keitt, T. (2001). Landscape connectivity: a graph-theoretic
perspective. *Ecology*, 82(5), 1205–1218. · *(The minimum spanning tree as a
guide to the relative importance of patches for connectivity. Decision 19
point 8. Read from the abstract.)*
*(Verified 2026-12-01: the record of Duke Scholars: the authors, the title,
Ecology 82(5), 1205–1218. No DOI was seen in a record.)*

*See also:* Dutta, T., et al. (2016), under "Tiger movement and landscape
resistance" — current flow centrality for 16 central-Indian protected areas,
highest for Kanha and Pench; Bor, Nawegaon and Phen high for their area. A
comparison for the Week-11 linchpins (task 11.6, description only). Sharma et
al. (2009, 2011), under "Week-10 path extremes" — the reason for the second
run without cross-group links (Decision 19 point 9).

## Week-11 network — literature check (2026-10-04)

*Context for the linchpin, cut and weakly connected nodes of task 11.6
(`tbl_13_network_metrics.csv`, `tbl_13_network_links.csv`). Not used for any
value. Grey literature is marked. Most notes are from abstracts, web pages or
search extracts, not from the full text; "fragments" marks a report that was
read in parts only.*

**Each named node, with its source or a "no source found" note:**

| Node | Network result (baseline) | Source | Note |
|---|---|---|---|
| Madhav | Linchpin, set 1 rank 1; stable; `cross_group_dependent` | Qureshi et al. (2014); News On Air (2025) | Lies between Ranthambore, Kuno and Panna; described as a sink and a site where tigers were released. **No source found** that gives Madhav a high centrality. |
| Guru Ghasidas-Tamor Pingla | Linchpin, set 1 rank 2; stable | Cheema (2024, Outlook Traveller) | Connected with Bandhavgarh (west) and Palamau (east). Agrees with its pairs. See the contiguity note below. |
| Sanjay Dubri | Linchpin, set 1 rank 3; not stable | Cheema (2024, Outlook Traveller) | Described as contiguous with Guru Ghasidas-Tamor Pingla. See the contiguity note below. |
| Pench (MH) | Linchpin on `noghm` and `road50` only | Dutta et al. (2016) | Centrality highest for Kanha and Pench. Which Pench unit (MP or MH) is not verified. |
| Kanha | Linchpin in the second run only (rank 2) | Dutta et al. (2016) | Centrality highest for Kanha and Pench. Agrees with the second run. |
| Bandipur + Nagarhole + Mudumalai + Sathyamangalam | Linchpin, set 2 rank 1; cut node | Jhala et al. (2015); Zumbish (2023, Down To Earth); WII MEE-TR (Bandipur) | The largest tiger population; a source for nearby areas. The sources add Wayanad and BRT to this block. |
| Bhadra | Linchpin, set 2 rank 2; cut node | Jhala et al. (2015) | Loss of tiger occupancy between Kudremukh–Bhadra and Anshi-Dandeli (Kali) threatens that connection. Agrees with Bhadra between Kali and the Bandipur block; the Bhadra–Kali link (a bridge) is described as at risk. |
| Parambikulam + Anamalai | Linchpin, set 2 rank 2; cut node | Johnsingh et al. (2009) | A primary source habitat. Connection from Anamalai to Periyar along Kerala is described as non-existent. Does not support the Anamalai–Srivilliputhur-Megamalai link (a bridge) as a route in use. |
| Pakke + Nameri | Linchpin, set 3 rank 1; cut node | Jhala et al. (2015); Qureshi et al. (2014, fragments) | Part of one metapopulation with Kaziranga, Karbi Anglong and Orang. Kaziranga connects with Nameri; its connection north to Pakke is described as lost because of agriculture on the north bank of the Brahmaputra (corrected 2026-12-02, batch 3 of task 21.5). |
| Orang | Linchpin, set 3 rank 2; cut node | WII MEE-TR (Orang); Qureshi et al. (2014, fragments); NTCA Kaziranga brief note (Week-10 section) | Sources connect Orang with Kaziranga through the river islands. In the network, Kaziranga–Orang is not a link (P3); Orang's edges go to Nameri, Manas and Dampa. **No source found** for an Orang–Dampa connection (a 305 km gap). |
| Valmiki | Pendant; cheapest-link rank 1 | Week-10 section (Johnsingh et al. 2004; Yadav et al. 2014); Zumbish (2023, Down To Earth) | Connected with Chitwan (Nepal), outside the India-only surface; genetically divergent. Agrees. |
| Sundarbans | Pendant; cheapest-link rank 2 | Singh et al. (2015) | Not connected to any mainland tiger population at present. Agrees. |
| Nagarjunsagar-Srisailam + Amrabad | Degree 2; cheapest-link rank 3 | WII MEE-TR (NSTR) | The two reserves are contiguous; connected south to Seshachalam (no tiger reserve there). **No source found** for a connection north to Indravati or Kawal. |
| Sariska | Cut node; cheapest-link rank 4 | Week-10 section (Sharma et al. 2009) | No new search. |
| Dampa | Pendant; cheapest-link rank 5 | WII MEE-TR (Dampa); NTCA Dampa brief note | A single, probably isolated tiger population; low density; connected with Thorangtlang WLS and the Chittagong Hill Tracts (Bangladesh). Agrees with weak connection inside India. |
| Sahyadri | Pendant | WII MEE-TR (Sahyadri); Mithawala (2021, Wildlife Conservation Trust); Jhala et al. (2015) | No resident population; the one remaining connection to a source is the corridor to Kali. Agrees with one link, to Kali. |
| Kalakad-Mundanthurai | Pendant; low cheapest-link cost (98.8) | Tamil Nadu Forest Department; Johnsingh et al. (2009) | Separated from the Periyar part by the Shencottah gap (roads, a railway, a power line). The sources describe a barrier that the low cost does not show. |
| Biligiri Ranganatha Temple | Pendant; low cheapest-link cost (30.2) | Jhala et al. (2015) | Named as part of the Nagarhole–Bandipur block. Pendant because it is a separate node with one edge to that block. |
| Dudhwa, Corbett | Linchpins of the `north` set in the second run | Week-10 section (Johnsingh et al. 2004) | No new search. |

**Contiguity note (data, not literature).** The sources describe Guru
Ghasidas-Tamor Pingla as contiguous with Sanjay Dubri (one complex of about
4,500 km²). In `tbl_12_reserve_pairs.csv` the gap between the two is 1.59 km,
so the pair is not contiguous by Decision 17 and the two are separate nodes;
both are baseline linchpins. The same applies to BRT (10.1 km from
Sathyamangalam). No value or rule was changed.

<!-- ref: news -->
Zumbish. (2023, April 9). Tiger Census 2022: India's tiger population
increased by 200 in last four years. *Down To Earth*.
https://www.downtoearth.org.in/news/wildlife-biodiversity/tiger-census-2022-india-s-tiger-population-increased-by-200-in-last-four-years-88673
· *(News report of the Status of Tigers 2022: the Nilgiri cluster (Nagarahole
to Biligiriranga Hills) is the largest tiger population and has contributed
to colonisation of neighbouring areas; the Valmiki population is genetically
divergent; the Simlipal population is genetically unique and small. Grey
literature; check the claims in the 2022 census report, Qureshi et al.
2023.)* *(Verified 2026-12-02: the page opens; the headline, the author
(Zumbish) and the date (9 April 2023) are on the page, and the three
statements of the note. The author and the day are added; the
cross-reference "Jhala et al. 2023" is now Qureshi et al. 2023.)*

<!-- ref: paper -->
Jhala, Y.V., Qureshi, Q., & Gopal, R. (Eds.). (2015). *The status of tigers,
copredators & prey in India 2014*. National Tiger Conservation Authority, New
Delhi, and Wildlife Institute of India, Dehradun. TR2015/021.
https://digitalrepository.wii.gov.in/handle/123456789/1029 · *(From the
repository abstract: the Nagarhole–Bandipur–Mudumalai–Wayanad–Sathyamangalam–
BRT population is the largest; loss of tiger occupancy between
Kudremukh–Bhadra and Anshi-Dandeli threatens the connection between those
populations; the Kaziranga–Karbi Anglong–Pakke–Nameri–Orang population is the
largest source in the north-east and should be managed as one metapopulation;
populations south of the Palghat gap differ from those to the north; Sahyadri
tigers share their genetic makeup with central India.)*
*(Verified 2026-12-02: the same work as the 2015 census entry under "Tiger
population and landscape" (verified 2026-12-01 against the citation page of
`data/raw/ntca/Tiger_Status_2014.pdf`: the title with "&", TR2015/021); the
WII repository record of the link gives the three editors, the title with
"and", the year 2014, WII and NTCA. The report number is added. Corrected:
the cross-reference to a "2008–2019 series entry" (that entry is now four
entries).)*

<!-- ref: paper -->
Johnsingh, A.J.T., Pillay, R., Raghunath, R., Osuri, A.M., & Madhusudan, M.D.
(2009). Opportunities and challenges for tiger (*Panthera tigris*)
conservation in the southern Western Ghats, India. Conference proceedings;
abstract at https://www.ncf-india.org/western-ghats/350 · *(Parambikulam,
Anamalai and Periyar are primary source habitats; the region is divided from
north to south into the Anamalai, Periyar and Agasthyamalai parts;
connection between the Anamalai and Periyar parts along Kerala is
non-existent, with a possible corridor at Kottavasal; tigers in
Kalakad-Mundanthurai are in a precarious state.)* *(Verified 2026-12-02: the
publication record of the Nature Conservation Foundation (NCF): the five
authors, the title, the year, the type "Conference Proceedings". Corrected:
the entry gave "M., Anand" for Anand M. Osuri and did not name M.D.
Madhusudan. The name of the proceedings is not on the record and was not
found.)*

<!-- ref: news -->
News On Air (Akashvani). (2025, March 10). Madhya Pradesh to get its 9th
Tiger Reserve today.
https://www.newsonair.gov.in/madhya-pradesh-to-get-its-9th-tiger-reserve-with-inauguration-of-madhav-national-park/
· *(Madhav Tiger Reserve lies between Panna and Ranthambore and is connected
to Kuno; a male and a female tiger were to be released at the inauguration. Grey
literature, government broadcaster.)*
*(Verified 2026-12-02: the page opens; the headline and the date (10 March
2025, 9:44 AM) are on the page, and the statements of the note. Corrected:
the note said that the tigers "were released"; the article is of the
morning of the inauguration and says that they will be released.)*

<!-- ref: paper -->
National Tiger Conservation Authority. *Dampa Tiger Reserve* (brief note).
https://ntca.gov.in/assets/uploads/briefnote/dampa.pdf (accessed
2026-10-04) · *(Low tiger density; connected with Thorang Wildlife Sanctuary
to the south-east and with the Sazek hill range of Bangladesh.)*
*(Verified 2026-12-02: the PDF opens; its title is "Dampa Tiger Reserve";
it gives the low tiger density and the two connections of the note.)*

<!-- ref: news -->
Cheema, S. (2024, November 21). Chhattisgarh's Guru Ghasidas-Tamor Pingla
declared India's 56th and 3rd largest tiger reserve. *Outlook Traveller*.
https://www.outlooktraveller.com/whats-new/chhattisgarhs-guru-ghasidas-tamor-pingla-declared-indias-56th-and-3rd-largest-tiger-reserve
· *(The reserve connects to Sanjay Dubri, a complex of about 4,500 km², and
links to Bandhavgarh in the west and Palamau in the east. Grey literature;
the origin is the government notification release, not read.)*
*(Verified 2026-12-02: the page opens; the headline, the author (Shreya
Cheema) and the date (21 November 2024) are on the page, and the statements
of the note. The author and the day are added.)*

<!-- ref: dup -->
Qureshi, Q., et al. (2014). *Connecting Tiger Populations for Long-term
Conservation* — see the full entry under "Tiger movement and landscape
resistance (Decision 14)". Regional
chapters:
https://wii.gov.in/uploads/media/software/tiger-reports/conn_tiger_central_india-landsacpe-eastern-ghat.pdf
and
https://wii.gov.in/uploads/media/software/tiger-reports/conn_tiger_north_east.pdf
· *(Fragments only: a Ranthambhore–Kuno–Madhav corridor, with Ranthambore
as the source population and Madhav National Park among the sink areas at
that time; the Kaziranga population is contiguous with Orang through the
island systems of the Brahmaputra and connects with Nameri; Kaziranga's
connection north to Pakke is lost because of agriculture on the north bank
of the Brahmaputra.)*
*(Verified 2026-12-02, the two chapter links only (the full entry is
checked under "Tiger movement and landscape resistance"): the north-east
chapter opens (the title of the report and the heading "North-East
Landscape") and gives the Orang, Nameri and Pakke statements. Corrected:
the note said that the connection to Pakke is lost "because of the river";
the chapter gives agriculture on the north bank as the reason. The
central-India chapter did not open with a page fetch (client error); a
search snippet of the same address shows the title of the report and a
section "Ranthambore-Kuno-Madhav National Park".)*

<!-- ref: paper -->
Singh, S.K., Mishra, S., Aspi, J., Kvist, L., Nigam, P., Pandey, P., Sharma,
R., & Goyal, S.P. (2015). Tigers of Sundarbans in India: is the population a
separate conservation unit? *PLoS ONE*, 10(4), e0118846.
https://doi.org/10.1371/journal.pone.0118846 · PMC:
https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4412631/ · *(The Sundarbans
population is not connected to any mainland tiger population at present; it
has low genetic variation and is the most divergent group of Bengal tigers;
the molecular data support migration with the mainland until recent times.)*
*(Verified 2026-12-02: the PubMed record (PMID 25919139): the eight
authors, the title, PLoS ONE 10(4), e0118846, the DOI (added); online 28
April 2015 (PubMed gives the issue year as 2014). PubMed shows no
retraction type. The author list is complete now.)*
*(rc1, 2026-12-03: Crossref lists a correction, 10.1371/journal.pone.0131135.
According to PubMed (PMID 26106892), the notice says that the article was
republished on 28 May 2015 to replace Figs. 1–4, which were from a different
article. The note above does not use the figures.)*

<!-- ref: paper -->
Tamil Nadu Forest Department. *Tiger reserves* (web page).
https://forests.tn.gov.in/pages/view/TigerReserve (accessed 2026-10-04) ·
*(The Periyar and Agasthyamalai parts were once contiguous and are now
separated by the Shencottah gap (about 450 km²), with national highways, the
Punalur–Shencottah railway and a 400 kV power line as barriers. Grey
literature, government page.)*
*(Verified 2026-12-02: the page opens (no title of its own; profiles of
the tiger reserves) and gives the Shencottah gap of 450 km² and the three
barriers of the note.)*

<!-- ref: news -->
Mithawala, R. (2021, April 8). *Securing the Sahyadri-Konkan corridor*
(web article). Wildlife Conservation Trust.
https://www.wildlifeconservationtrust.org/securing-the-sahyadri-konkan-corridor/
(accessed 2026-10-04) · *(The corridor connects Sahyadri Tiger Reserve with
Kali Tiger Reserve and is the only way for a dispersing tiger to colonise
Sahyadri; the source population is in Kali and the nearby protected areas
of Goa and Karnataka; breeding tigresses only in the Tillari and Chandgad
area. Grey literature, NGO.)* *(Verified 2026-12-02: the page opens; the
title, the author (Rizwan Mithawala) and the date (8 April 2021) are on the
page, and the statements of the note. This entry and the next were one
entry with no author and no date; the note now follows the words of the
article (it said "the one remaining connection from Sahyadri to the
nearest tiger source population").)*

<!-- ref: news -->
Variyar, P. (2023, August 20). *Piecing together a threatened corridor and
fates of large carnivores* (web article). Wildlife Conservation Trust.
https://www.wildlifeconservationtrust.org/piecing-together-a-threatened-corridor-and-fates-of-large-carnivores/
(accessed 2026-10-04) · *(The four large carnivores along the
Sahyadri-Konkan corridor. Read with the article above; each statement of
its note is in that article. Grey literature, NGO.)* *(Verified 2026-12-02:
the page opens; the title, the author (Purva Variyar) and the date (20
August 2023) are on the page; the address is the canonical address of the
page.)*

<!-- ref: paper -->
Wildlife Institute of India. *Management Effectiveness Evaluation of Tiger
Reserves — reserve pages* (web portal, accessed 2026-10-04). Gray literature,
government portal. *(Verified 2026-12-02: the five pages open; each
gives the statement of its line. The pages have no title of their own; the
heading is "About Tiger Reserve".)*
- Orang: https://mee-tr.wii.gov.in/Home/Geospatial/orang-tiger-reserve ·
  *(Connection with the Kaziranga buffer (Laokhowa-Burhachapori) is through
  the river and its islands, and has been affected; the future of the Orang
  population depends on it.)*
- Dampa: https://mee-tr.wii.gov.in/Home/Geospatial/dampa-tiger-reserve ·
  *(A single and probably isolated tiger population; contiguous with the
  Chittagong Hill Tracts; a possible connection with Thorangtlang WLS.)*
- Sahyadri: https://mee-tr.wii.gov.in/Home/Geospatial/sahyadri-tiger-reserve
  · *(The source population is far away; only transient tigers; no resident
  population so far.)*
- Nagarjunasagar–Srisailam:
  https://mee-tr.wii.gov.in/Home/Geospatial/nagarjunasagar-srisailam-tiger-reserve
  · *(Contiguous with Amrabad to the north; connected south to Seshachalam
  and Sri Venkateswara National Park through forest patches.)*
- Bandipur: https://mee-tr.wii.gov.in/Home/Geospatial/bandipur-tiger-reserve
  · *(Part of the Bandipur–Mudumalai–Sathyamangalam–Wayanad–Nagarhole
  complex, the largest source population of wild tigers.)*

*See also:* Dutta, T., et al. (2016), under "Tiger movement and landscape
resistance" — from the abstract: current flow centrality is highest for the
Kanha and Pench tiger reserves and for the linkages Kanha–Phen, Kanha–Pench
and Pench–Satpura.

## Road pinch points (Decision 20)

*All entries in this section were read from abstracts, web pages and search
extracts on 2026-10-10. None was read in full.*

<!-- ref: paper -->
Carter, N., Killion, A., Easter, T., Brandt, J., & Ford, A. (2020). Road
development in Asia: Assessing the range-wide risks to tigers. *Science
Advances*, 6(18), eaaz9619. https://doi.org/10.1126/sciadv.aaz9619 · *(134,000
km of roads in the tiger conservation landscapes; 57 % of their area and 43 %
of the breeding area is in the road-effect zone. Decision 20: a road crossing
is true for almost every link.)* *(From the abstract.)*
*(Verified 2026-12-02: the PubMed record (PMID 32494684): the five
authors, the title, Science Advances 6(18), eaaz9619, the DOI; online 29
April 2020; the figures of the note are in the abstract. PubMed shows no
retraction type.)*

<!-- ref: paper -->
Cushman, S.A., Lewis, J.S., & Landguth, E.L. (2013). Evaluating the
intersection of a regional wildlife connectivity network with highways.
*Movement Ecology*, 1(1), 12. https://doi.org/10.1186/2051-3933-1-12 ·
*(Factorial least-cost paths for American black bear in Montana and Idaho;
the places where the predicted corridors cross major highways are found and
ranked by intensity; the predictions agree with recorded highway crossings.
Decision 20: path × highway as a method; `shared`.)* *(From the abstract.)*
*(Verified 2026-12-02: the PubMed record (PMID 25709825): the three
authors, the title, Movement Ecology 1(1), 12, the DOI; online 22 November
2013. PubMed shows no retraction type. The issue is added.)*

<!-- ref: software -->
McRae, B.H. (2012). *Pinchpoint Mapper Connectivity Analysis Software*. The
Nature Conservancy, Seattle, WA. Available at:
www.circuitscape.org/linkagemapper · *(The tool that maps pinch points with
current flow from circuit theory inside least-cost corridors. Decision 20:
meaning of the term.)* *(Verified 2026-12-02: two citations of the software
in other documents (a data record of The Nature Conservancy in Oregon,
which gives the title as "Pinch-point Mapper", and the WHCWG
climate-gradient addendum of 2014, "McRae 2012a"): the author, the year,
the title, the publisher and the web address (not opened). The user guide
and the version were not read.)*

<!-- ref: paper -->
Pariwakam, M., Joshi, A., Navgire, S., & Vaidyanathan, S. (2018). *A Policy
Framework for Connectivity Conservation and Smart Green Linear Infrastructure
Development in the Central Indian and Eastern Ghats Tiger Landscape*
(Volume 1). Wildlife Conservation Trust, Mumbai.
https://www.wildlifeconservationtrust.org/wp-content/uploads/2018/11/Vol-1-Policy-Framework-CI-and-EG-Landscape-Low-Res-.pdf
· *(A count of proposed linear infrastructure projects against mapped tiger
corridors: 399 pass through corridors; 345 of them stated no need for a
wildlife clearance. Decision 20: the project count as a planning unit.)*
*(Figures from news reports — Down To Earth; The Better India — not from the
report. Grey literature.)* *(Verified 2026-12-02: the cover and the title
page of the PDF at the link (a search snippet): the four authors, the
title, Volume 1, WCT, Mumbai. The year is from the address of the file
(2018/11); the text that was read shows no year. The author list is
complete now.)*

<!-- ref: paper -->
Washington Wildlife Habitat Connectivity Working Group (WHCWG). (2013).
*Columbia Plateau Ecoregion Connectivity Analysis Addendum: Habitat
Connectivity Centrality, Pinch-Points, and Barriers/Restoration Analyses*.
Chapter 1, Addendum overview (prepared by Schuett-Hames, J., Robb, L., &
McRae, B.H.). Washington Departments of Fish and Wildlife and
Transportation, Olympia, WA.
https://waconnected.org/wp-content/uploads/2013/04/PHASE-II_CHAPTER-1_April_18_Final-for-Posting.pdf
· *(Pinch points — also bottlenecks or choke points — are areas where animal
movement is funnelled inside a linkage; mapped with current flow. Decision
20: meaning of the term.)* *(Verified 2026-12-02: the front matter of the
addendum (April 2013; the full-document citation) and the first page of
Chapter 1 (its title and its three authors), both PDFs on waconnected.org
(search snippets). The entry gave the running header as the title; the
full title and the authors of the chapter are added. The publisher line
was not seen in the 2013 snippets; the 2014 addendum of the same group
gives the same two departments.)*

*See also:* Dutta, T., et al. (2016), under "Tiger movement and landscape
resistance" — from the abstract: pinch points are sections of the linkages
where tiger movement is restricted due to unfavourable habitat, transportation
networks, human habitation, or a combination of factors.

## Week-12 pinch points — literature check (2026-10-10)

*Context for the baseline pinch points of task 12.9 (`tbl_03b_pinch_points.csv`).
Not used for any value, rule or label. Almost all sources are news reports
(grey literature). All notes are from web pages and extracts read on
2026-10-10; no source was read in full, and "summary only" marks a page
where the article text was not available. Verify each entry before it is
cited in a write-up.*

**Scope, fixed before the search:**

- **A.** The 3 tier-1 pinch points (2 groups by district).
- **B.** The tier-2 pinch points, grouped by bridge link (13 links).
- **C.** The districts with 5 or more tier-3 pinch points (6 districts; the
  limit of 5 was set before the search).
- **D.** The other direction: road conflicts on tiger corridors that the
  sources of A to C name, compared with the table.

**Level of the match.** The road layer has no road name or number
(Decision 20, n1), so a pinch point cannot be matched to a named road. A
match here is: the same link or reserve, and the same district when the
source names one. "In the reserve" means that the pinch point holds a
footprint cell of that reserve (`in_reserve_unit_ids`). No 1 km position was
used in a search.

| Group | Pinch points in `tbl_03b` | Source | Note |
|---|---|---|---|
| **A. Tier 1** | | | |
| Sonitpur, Assam | 2 (Manas–Orang, Nameri–Orang, Orang–Dampa; trunk and secondary) | The Telegraph (2010) | The widening of the Balipara–Bhalukpong road in Sonitpur puts at risk the Sonitpur elephant reserve and the buffer of Nameri Tiger Reserve. The same district; the road of the pinch points is not known. **No source found** for a road conflict that names tigers on these links. |
| Chikmagalur, Karnataka | 1 (Bhadra–Kali, Bhadra–Nagarhole; primary) | Bhardwaj (2021); Jhala et al. (2015, Week-11 section) | NH-169 is to be widened for 17 km in Chikkamagaluru district, on land of Kudremukh National Park. The source names the lion-tailed macaque and not the tiger. The same district; the road of the pinch point is not known. |
| **B. Tier 2, by bridge link** | | | |
| Sariska–Rajaji (`lit_flag`) | 21 (Alwar; Mewat and Gurgaon; Delhi; Baghpat, Ghaziabad, Meerut, Muzaffarnagar, Saharanpur; Hardwar) | PTI (2024a); Chandra (2019, India Legal); Week-10 section (Sharma et al.) | Sariska end: a Central Empowered Committee report says that traffic on three roads in the reserve seriously affects wildlife. Rajaji end: the Chilla–Motichur corridor in Rajaji is cut by NH 58 and NH 72 (Haridwar–Dehradun section); a 721 m flyover was stalled for about nine years. **No source found** for a Sariska–Rajaji corridor, or for the pinch points in Haryana, Delhi and western Uttar Pradesh: they follow from a bridge link that the literature does not support. |
| Similipal–Sundarbans | 14 (Pashchim Medinipur, South 24 Parganas and 3 other districts) | Week-11 section (Singh et al. 2015) | **No source found** (one search). The Sundarbans population is described as not connected to any mainland population. |
| Valmiki–Dudhwa | 11 (Siddharth Nagar, Bahraich, Maharajganj, Balrampur, Kheri, Shrawasti) | Srivastava (2019) | The Indo-Nepal Border Road: 574 km in Uttar Pradesh, through Pilibhit, Lakhimpur Kheri, Bahraich, Shravasti, Balrampur, Siddharthnagar and Maharajganj, and through Dudhwa, Katarniaghat, Suhelwa and Sohagi Barwa. Forest officials say that it will disturb two corridors that tigers and elephants use to go to Nepal. All six districts of the pinch points are in the list. The road was a proposal in 2019; it is not known if it is in the road layer. |
| Bhadra–Kali | 10 (Uttara Kannada, Shimoga, Udupi, Chikmagalur) | Patil (2020) | A tiger photographed in Bhadra in 2006 was photographed in Kali in 2008 (about 200 km). The source names a planned rail line as the threat; roads are named in general only. Agrees that tigers use the link. **No source found** for a road on it. |
| Orang–Dampa (`lit_flag`) | 9 (Karbi Anglong 2, Golaghat 1, Kolasib 2, Mamit, Sonitpur, Tamenglong, West Kameng) | Karmakar (2026, Deccan Herald) | NH-715 at Kaziranga, in Nagaon, Karbi Anglong and Golaghat districts: animals go between Kaziranga and the Karbi Anglong hills; an elevated wildlife corridor of about 35 km is planned; a study counted 6,036 animals of 53 species killed by vehicles in 2016 and 2017. The 3 pinch points in Golaghat and Karbi Anglong are trunk-road sites, and the Golaghat site is in the Kaziranga footprint: this agrees with NH-715 (not verified). The link Orang–Dampa has no source (Week-11 section). No search for the pinch points in Mizoram and Manipur. |
| Kali–Sahyadri | 8 (Sindhudurg, Kolhapur, Ratnagiri, Goa) | Variyar (2023); Patil (2020); Deccan Herald (2021, summary only) | The Sahyadri–Konkan corridor is the one way from Kali to Sahyadri; it is less than 1 km wide in places; linear infrastructure is named in general. A tiger seen in Sahyadri in 2018 was photographed in Kali in 2020. The expansion of NH 4, a rail line and a power line in Goa are said to affect Kali Tiger Reserve. Agrees with the link; no district is named. |
| Bhadra–Nagarhole | 7 (Kodagu 4, Dakshina Kannada 2, Chikmagalur 1) | Kulkarni (2023, Deccan Herald) | The article reports tenders to widen the Shiradi Ghat road to four lanes and a tender for the 26 km Maranahalli–Addahole stretch, and does not join the two. It names no reserve and no tiger; it names Dakshina Kannada only as the constituency of an MP, not as the place of the road (corrected 2026-12-02, batch 4 of task 21.5). **No source found** for a road conflict that names tigers on this link. |
| Dudhwa–Corbett | 7 (Nainital 3, Udham Singh Nagar 3, Kheri 1) | WWF-India (2014) | The Kosi river corridor, in Nainital and Almora districts, joins Corbett with the Ramnagar Forest Division. The Ramnagar–Ranikhet highway (NH 121) is along the river; resorts and infrastructure along it are the threat. The same district (Nainital); the road of the pinch points is not known. |
| Anamalai–Mudumalai (and the parallel link Anamalai–Sathyamangalam) | 6 (Coimbatore, Palakkad, The Nilgiris) | — | **No source read.** One search gave reports on elephant deaths on the rail line at Walayar; they were not read. |
| Anamalai–Srivilliputhur-Megamalai (`lit_flag`) | 2 (Idukki, Theni) | Week-11 section (Johnsingh et al. 2009) | **No source found** (one search). The link is not supported as a route in use. |
| Biligiri Ranganatha Temple–Sathyamangalam | 1 (Erode; trunk; in Sathyamangalam) | James (2022, LiveLaw) | The Madras High Court directed that the night traffic ban on the national highway between Bannari and Karapallam, in Sathyamangalam Tiger Reserve (Erode district), be applied from 10 February 2022. The same district, the same reserve and a trunk road: this agrees with that highway (not verified). |
| Corbett–Rajaji | 1 (Garhwal; trunk) | Jain (2019, LiveLaw) | The Supreme Court stopped the construction of the Laldhang–Chillarkhal road (11.5 km) on 21 June 2019. NTCA: the road is in Rajaji Tiger Reserve and crosses a corridor between Rajaji and Corbett. The source names no district. |
| Periyar–Kalakad-Mundanthurai (`lit_flag`) | 1 (Kollam; trunk) | CEPF (2013–2015); Week-11 section | A project to restore connection across the road and the railway in the Shencottah gap, between the Periyar and Agasthyamalai areas. Agrees: a road and a railway are a described barrier on this link. The source names no district. |
| **C. Tier 3, districts with 5 or more** | | | |
| Sagar, Madhya Pradesh | 8 (Panna–Ratapani, Ratapani–Madhav, Panna–Madhav) | NBM&CW (2025); The Aarch News (2025) | NH-45 (Bhopal–Jabalpur) has 25 animal underpasses on 11.96 km in Veerangana Durgavati Tiger Reserve. The sources name no district, and that reserve is not an end of these links. Context only; not a match. |
| Guntur (7) and Krishna (6), Andhra Pradesh | 13 (Nagarjunsagar-Srisailam–Indravati, Kawal–Amrabad) | PTI (2024b) | **No source found** for these two districts. The one road source is for a corridor south of Nagarjunsagar-Srisailam (to Sri Venkateswara National Park), not for these links. The Week-11 section has no source for a link north of the reserve. |
| Garhchiroli, Maharashtra | 6 (five link sets of Tadoba-Andhari, Indravati, Nawegaon-Nagzira, Kawal and others) | Pandey (2019) | The Chandrapur–Mul–Gadchiroli road (128 km) is upgraded to four lanes and is named as a threat to the corridors of Tadoba. The source does not say where on the road. Context at district level. |
| Chhindwara, Madhya Pradesh | 5 (Pench–Veerangana Durgavati, Satpura–Pench (MH)) | Times of India (2015) | Pench–Satpura is one of the corridors with the highest modelled tiger movement in Dutta et al. Agrees with the link. The source names no road on it. |
| Rajnandgaon, Chhattisgarh | 5 (Udanti-Sitanadi and Kanha links to Nawegaon-Nagzira and Achanakmar) | Times of India (2015) | Kanha–Navegaon and Kanha–Nagzira are among the corridors with the highest modelled movement; the four-laning of NH 6 and NH 7 is said to cut the corridors. Agrees with the Kanha–Nawegaon-Nagzira link. The source names no district. |
| **D. Named road conflicts, compared with the table** | | | |
| NH-44 (was NH 7), Pench | Seoni: 2 tier-3 (Kanha–Pench, Tadoba-Andhari–Pench (MH)); one is a trunk-road site in the Pench footprint. Nagpur: none | Saxena & Habib (2022, through Mongabay India) | Nine crossing structures on NH-44 in the Maharashtra part of Pench Tiger Reserve were monitored for two years; 21 mammal species used them, tigers among them. In Nagpur district the paths have road crossings on three links (`tbl_14_road_crossings.csv`), and none is a pinch point: one edge uses each, and no edge there is a bridge. **A documented crossing place with structures is not a pinch point by the rule.** |
| NH 766 (was NH 212) and NH 67, Bandipur | None in Chamarajanagar, Mysore or Wayanad | Menon (2019) | About 19.7 km of NH 766 is in the centre of Bandipur Tiger Reserve; a night traffic ban (9 pm to 6 am) was in force for about ten years in 2019. Bandipur, Nagarhole, Mudumalai and Sathyamangalam are one node, and no path is modelled inside a node. **A road inside a node cannot be in the result.** |
| NH 6 (now NH 53), Nagzira–Navegaon | Bhandara 2 and Gondiya 2, tier 3 (Pench and Pench (MH) to Nawegaon-Nagzira) | Times of India (2015) | Nagzira–Pench is one of the corridors with the highest modelled movement: agrees with the links. The Nagzira–Navegaon part is inside one reserve unit (Nawegaon-Nagzira), so it cannot be in the result. |
| NH-363, Kawal–Tadoba | Adilabad: 1 tier-3 (Indravati–Kawal, Kawal–Amrabad). Chandrapur: 2 tier-3 on Tadoba-Andhari–Kawal | KP IAS Academy (2025) | Two eco-bridges are on NH-363 at Goleti and Goyagaon (Kumram Bheem Asifabad district; in the 2011 layer this is Adilabad), on tiger routes from Tadoba to Kawal. A weak source (an exam-preparation page). Agrees with the link; the road of the pinch points is not known. |

**What the check shows (descriptive):**

- **A source for a road conflict in the same district or reserve:** 10 of
  the 21 groups of A to C (Sonitpur, Chikmagalur, Sariska–Rajaji at its two
  ends, Valmiki–Dudhwa, Orang–Dampa at Kaziranga, Kali–Sahyadri,
  Dudhwa–Corbett, Biligiri Ranganatha Temple–Sathyamangalam, Corbett–Rajaji,
  Periyar–Kalakad-Mundanthurai). In two of them the source does not name
  the tiger (Chikmagalur) or is from 2010 (Sonitpur).
- **A source for the link only, or context only:** 5 groups (Bhadra–Kali,
  Chhindwara, Rajnandgaon, Garhchiroli, Sagar).
- **No source found or read:** 6 groups (Similipal–Sundarbans,
  Bhadra–Nagarhole, Anamalai–Mudumalai, Anamalai–Srivilliputhur-Megamalai,
  Guntur, Krishna).
- **No source matches a pinch point to a named road.** The three sites
  where district, reserve footprint and road class agree with a named
  highway (Golaghat, Erode, Seoni) are "not verified".
- **Two limits of the rule, from part D:** a road inside a node is not in
  the result (Bandipur); a documented crossing place can be a crossing that
  is not a pinch point (NH-44, Nagpur district).

<!-- ref: news -->
Bhardwaj, M. (2021, August 5). NH-169 highway widening will destroy the
lion-tailed macaque habitat inside Kudremukh NP. *Green Minute*.
https://greenminute.in/2021/08/05/nh-169-highway-widening-will-destroy-the-lion-tailed-macaque-habitat-inside-kudremukh-np/
· *(17 km of NH-169, km 654 to 671, in Chikkamagaluru district; about 10.42
ha of Kudremukh National Park. No mention of tigers. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the author (Meera
Bhardwaj) and the date (5 August 2021) are on the page, and the figures of
the note (km 654 to 671; 10.42 ha); no mention of tigers.)*

<!-- ref: paper -->
Critical Ecosystem Partnership Fund (CEPF). (2013–2015). *Overcoming
Barriers: Restoring Ecological Connectivity Across Linear Intrusions in the
Shencottah Gap* (grant page; grantee: Foundation for Ecological Research,
Advocacy and Learning).
https://www.cepf.net/grants/grantee-projects/overcoming-barriers-restoring-ecological-connectivity-across-linear
· *(Aim: connection between the Periyar and Agasthyamalai areas across road
and railway. No highway number, no district, no species on the page. The
project report was not read.)*
*(Verified 2026-12-02: the page opens; the title, the grantee and the
dates (May 2013 to December 2015) are on the page; it gives the aim of the
note and no highway number, district or species.)*

<!-- ref: news -->
Deccan Herald. (2021, January 7). Goa projects to hit Kali Tiger Reserve:
study.
https://www.deccanherald.com/india/goa-projects-to-hit-kali-tiger-reserve-study-936420.html
· *(Summary only: rail track doubling, the expansion of NH 4 and a power
line. The study and its authors were not on the page. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the byline (DHNS) and
the date (7 January 2021) are on the page; the subtitle names the three
projects of the note. The body text and the study were not on the page.)*

<!-- ref: news -->
Kulkarni, C. (2023, January 8). Greens worried over tunnel plan in Shiradi
Ghat. *Deccan Herald*.
https://www.deccanherald.com/amp/story/india/greens-worried-over-tunnel-plan-in-shiradi-ghat-1179105.html
· *(Tenders to widen the road to four lanes, and a tender for the 26 km
Maranahalli–Addahole stretch; the article does not join the two. No reserve
and no tiger named; Dakshina Kannada is named only as the constituency of
an MP, not as the place of the road. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the author
(Chiranjeevi Kulkarni) and the date (8 January 2023) are on the page. Corrected: the note said
that no district is named and that the 26 km stretch is widened to four
lanes.)*

<!-- ref: news -->
Karmakar, S. (2026, January 18). Kaziranga corridor to ensure safe wildlife
movement in national park, enhance connectivity. *Deccan Herald*.
https://www.deccanherald.com/amp/story/india%2Fassam%2Fkaziranga-corridor-to-ensure-safe-wildlife-movement-in-national-park-enhance-connectivity-3866166
· *(NH-715; an elevated wildlife corridor of 34.5 km or 35 km — the article
gives the two figures; Nagaon, Karbi Anglong and Golaghat; a Gauhati
University study: 6,036 animals of 53 species killed by vehicles in 2016 and
2017. Grey literature; the study was not read.)* *(Verified 2026-12-02: the
page opens; the headline, the author (Sumir Karmakar) and the date (18
January 2026) are on the page, and the statements of the note. The author
is added.)*

<!-- ref: news -->
Chandra, A. (2019, January 27). Uttarakhand elephant corridor: tuskers'
troubles. *India Legal*.
https://indialegallive.com/environment/uttarakhand-elephant-corridor-tuskers-troubles/
· *(Chilla–Motichur corridor in Rajaji Tiger Reserve; NH 58 and NH 72,
Haridwar–Dehradun section; a 721 m flyover, stalled for about nine years.
Grey literature.)* *(Verified 2026-12-02: the page opens; the headline, the
author (Atul Chandra) and the date (27 January 2019) are on the page, and
the statements of the note. The title was taken from the URL before; it is
now from the page. The author is added.)*

<!-- ref: news -->
KP IAS Academy. (2025, December 3). Eco-Bridges to Come Up in Asifabad to
Prevent Wildlife Casualties.
https://kpiasacademy.com/eco-bridges-to-come-up-in-asifabad-to-prevent-wildlife-casualties/
· *(Two eco-bridges on NH-363 at Goleti and Goyagaon; three more planned on
a rail line. An exam-preparation page: a weak source; the page names
Telangana Today as its source, which was not read.)*
*(Verified 2026-12-02: the page opens; the headline, the byline ("admin")
and the date (3 December 2025) are on the page, and the statements of the
note: Goleti and Goyagaon on NH-363, tiger routes from Tadoba towards Kawal,
three bridges proposed on the Rebena–Sirpur (T) railway line.)*

<!-- ref: news -->
Jain, A. (2019, June 21). SC Stays U'khand Govt's 'Illegal' Road
Construction Work Inside Rajaji Tiger Reserve. *LiveLaw*.
https://www.livelaw.in/amp/top-stories/sc-stays-illegal-road-construction-rajaji-tiger-reserve-145824
· *(Laldhang–Chillarkhal road, 11.5 km; the order of the court is of the
day of the article ("on Friday", 21 June 2019); NTCA: the road crosses a
corridor between Rajaji and Corbett.)* *(Verified 2026-12-02: the page
opens; the headline, the author (Akanksha Jain) and the date (21 June 2019)
are on the page, and the statements of the note. The author and the day are
added.)*

<!-- ref: news -->
James, S. (2022, February 8). Madras High Court Directs Implementation Of
'Night Travel Ban' In Sathyamangalam Tiger Reserve To Prevent Roadkills.
*LiveLaw*.
https://www.livelaw.in/amp/news-updates/madras-high-court-ban-on-plying-vehicles-in-sathyamangalam-tiger-reserve-at-night-191414
· *(National highway between Bannari and Karapallam; notification of the
Erode District Collector of 7 January 2019; in force from 10 February 2022;
6 pm to 6 am for commercial vehicles, 9 pm to 6 am for others. The petitioner
claims about 155 animal deaths — not verified. Highway number not on the
page.)* *(Verified 2026-12-02: the page opens; the headline, the author
(Sebin James) and the date (8 February 2022) are on the page, and the
statements of the note. The author and the day are added.)*

<!-- ref: news -->
Menon, A. (2019, November 8). Bandipur: Much ado about a highway. *Mongabay
India*.
https://india.mongabay.com/2019/11/bandipur-much-ado-about-a-highway/
· *(NH 766, before NH 212; NH 67 from Gundlupet to Ooty; about 19.7 km in
the centre of the reserve; night ban 9 pm to 6 am; a 2004–2007 study: 89
mammals killed, with one tiger. Grey literature.)*
*(Verified 2026-12-02, in part: a page fetch of Mongabay India goes to a
redirect loop (https to http). Two search snippets of the page give the
title, NH 766 (was NH 212), NH 67 from Gundlupet to Ooty and the 19.7 km
in the core of the reserve. The author's name is from a reprint of the same
text and photographs (The Bastion, Arathi Menon). The day, the night-ban
hours and the figures of the 2004–2007 study were not seen again.)*

<!-- ref: news -->
NBM&CW. (2025, December 16). NHAI Implements India's First Red Marking Safety
Zone on Highway Through Tiger Reserve.
https://www.nbmcw.com/news/nhai-implements-indias-first-red-marking-safety-zone-on-highway-through-tiger-reserve.html
· *(25 animal underpasses on 11.96 km in Veerangana Durgavati Tiger Reserve.
Trade press.)*
*(Verified 2026-12-02: the page opens; the headline and the date (16
December 2025) are on the page, and the 25 underpasses on 11.96 km in
Veerangana Durgavati Tiger Reserve; no author, no highway number and no
district are on the page. The highway number is from The Aarch News.)*

<!-- ref: news -->
Pandey, K. (2019, February 14). Tadoba reserve: Tourism is good news, but
infra projects bad. *Down To Earth*.
https://www.downtoearth.org.in/wildlife-biodiversity/tadoba-reserve-tourism-is-good-news-but-infra-projects-bad-63238
· *(Chandrapur–Mul–Gadchiroli road, 128 km, and Nagpur–Umred–Nagbhid–
Bramhapuri road, 137 km, to four lanes. No highway numbers. Grey
literature.)*
*(Verified 2026-12-02: the page opens; the headline, the author (Kiran
Pandey) and the date (14 February 2019) are on the page, and the two roads
of the note; no highway numbers.)*

<!-- ref: news -->
Patil, N. (2020, July 30). The two tigers that make the case for India to
protect its wildlife corridors. *The Wire Science*.
https://science.thewire.in/environment/karnataka-tiger-dispersal-wildlife-corridors-western-ghats-hubballi-ankola-railway-line-fragment/
· *(Tiger T-31: Sahyadri 2018 to Kali 2020, about 215 km. Tiger BDT-130:
Bhadra 2006 to Kali 2008, about 200 km. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the author (Narendra
Patil) and the date (30 July 2020) are on the page, and the two tigers of
the note.
The title is added; the entry had a description in brackets.)*

<!-- ref: news -->
PTI. (2024a, August 5). Unchecked traffic seriously affecting wildlife in
Sariska Tiger Reserve: Report. *ThePrint*.
https://theprint.in/india/unchecked-traffic-seriously-affecting-wildlife-in-sariska-tiger-reserve-report/2208486/
· *(Report of the Central Empowered Committee to the Supreme Court, 22 July
2024: three roads to a temple in the reserve; a ban on private vehicles is
recommended. No road numbers. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the agency (PTI;
ThePrint names Gaurav Saini) and the date (5 August 2024) are on the page,
and the statements of the note (the report of 22 July; the three roads to
the Pandupole temple; a ban on private vehicles).)*

<!-- ref: news -->
PTI. (2024b, March 28). Centre gives green signal to road project in Andhra
Pradesh tiger corridor. *The Week*.
https://www.theweek.in/wire-updates/national/2024/03/28/des21-env-tiger-corridor.html
· *(A road of about 5 km in the Nagarjunasagar–Sri Venkateswara National Park
corridor; three tunnels and seven viaducts. No district. Grey literature.)*
*(Verified 2026-12-02: the page opens; the headline, the agency (PTI) and
the date (28 March 2024) are on the page, and the statements of the note;
no district.)*

<!-- ref: paper -->
Saxena, A., & Habib, B. (2022). Crossing structure use in a tiger landscape,
and implications for multi-species mitigation. *Transportation Research Part
D: Transport and Environment*, 109, 103380.
https://doi.org/10.1016/j.trd.2022.103380 · *(Read through Mongabay India,
2022-07:
https://india.mongabay.com/2022/07/monitoring-crossing-structures-in-tiger-reserves-offers-insights-into-species-movement-behaviour/
— nine structures on NH-44, two years, 21 mammal species. The paper was not
read.)*
*(2026-12-02, not verified then: the title and the volume were not seen on
a record. The DOI exists (the handle record of doi.org) and resolves to a
page of Elsevier with an identifier of Transportation Research Part D
(S1361-9209); the article number 103380 is part of the DOI. The two authors
and the study (nine structures on NH-44, two years, 21 mammal species) are
in the Mongabay India report. The rc1 run (Crossref) will give the title and
the volume.)*
*(Verified 2026-12-03 (rc1): the Crossref record gives the title, the two
authors, Transportation Research Part D: Transport and Environment, volume
109 (August 2022), article 103380. The paper was not read.)*

<!-- ref: news -->
Srivastava, K. (2019, May 7). Indo-Nepal border road rides roughshod on Uttar
Pradesh wildlife habitat. *Mongabay India*.
https://india.mongabay.com/2019/05/indo-nepal-border-road-rides-roughshod-on-uttar-pradesh-wildlife-habitat/
· *(1,715 km in total; 574 km in Uttar Pradesh, 302 km of that on forest
land; seven districts; two corridors in the Dudhwa range to Shuklaphanta and
Bardia in Nepal. Grey literature.)*
*(Verified 2026-12-02: search snippets of the page and of the list of
Mongabay India: the title, the author (Kanchan Srivastava), the date (7 May
2019), 1,715 km, 574 km in Uttar Pradesh with 302 km on forest land, and
the seven districts. A page fetch goes to a redirect loop.)*

<!-- ref: news -->
The Aarch News. (2025, December 13). Madhya Pradesh Unveils Red-Chequered
Highway to Enhance Connectivity and Protect Wildlife.
https://theaarchnews.com/infrastructure-news/madhya-pradesh-red-chequered-highway/
· *(The Hiran–Sindoor section of NH-45, Bhopal–Jabalpur. Trade press.)*
*(Verified 2026-12-02: the page opens; the headline, the byline (TheAPN)
and the date (13 December 2025) are on the page, and the 11.96 km
Hiran–Sindoor section of NH 45, Bhopal–Jabalpur.)*

<!-- ref: news -->
The Telegraph (North East). (2010, August 21). Road work threat to wildlife.
Through India Environment Portal:
https://indiaenvironmentportal.org.in/news-clippings/road-work-threat-to-wildlife
· *(Balipara–Bhalukpong road, Sonitpur. No species named. Grey literature;
16 years old.)*
*(Verified 2026-12-02: the clipping page opens; the headline, the source
and the date (21/08/2010) are on the page; no author; the road, the
elephant reserve and the buffer of Nameri are named, and no species.)*

<!-- ref: dup -->
Times of India (Nagpur). (2015, November 1). NH6, NH7 cut tiger corridors with
highest movement: Study. Through India Environment Portal:
https://www.indiaenvironmentportal.org.in/news-clippings/nh6-nh7-cut-tiger-corridors-with-highest-movement-study
· *(News report of Dutta et al. — see Dutta, T., et al. (2016) under "Tiger
movement and landscape resistance": 16 protected areas, 35 linkages;
Kanha–Pench, Pench–Satpura, Kanha–Navegaon, Kanha–Nagzira, Nagzira–Navegaon
and Nagzira–Pench with the highest movement. Check the claims in the
paper.)*
*(Verified 2026-12-01 in batch 2, under "Week-10 path extremes": the same
clipping; the site lists it one time (rg1).)*

<!-- ref: dup -->
Variyar, P. (2023, August 20). Piecing together a threatened corridor and
fates of large carnivores. Wildlife Conservation Trust.
https://www.wildlifeconservationtrust.org/piecing-together-a-threatened-corridor-and-fates-of-large-carnivores/
· *(The Sahyadri–Konkan corridor; no district and no road named. Grey
literature.)* *(Verified 2026-12-02: the same work as the entry of batch 3
under "Week-11 network". Corrected: the entry gave "n.d." and "no date on
the page"; the page gives 20 August 2023. The address is now the canonical
address of the page (was .../?p=9067).)*

<!-- ref: paper -->
WWF-India. (2014). *Monitoring of tiger and associated species — Kosi river
corridor, Uttarakhand, India*. Through India Environment Portal:
https://indiaenvironmentportal.org.in/reports-and-documents/monitoring-of-tiger-and-associated-species-kosi-river-corridor-uttarakhand-india
· *(From the portal summary: Nainital and Almora districts; Ramnagar–Ranikhet
highway, NH 121. The report was not read.)*
*(Verified 2026-12-02: the portal page opens; the title, WWF India and the
date (31/05/2014) are on the page, and the districts and NH 121 of the
note.)*

## Occurrence cleaning (Decision 21)

*All entries in this section were read from abstracts, web pages, a source
file and search extracts on 2026-10-11, except where an entry gives another
date. No paper was read in full.*

<!-- ref: paper -->
Barber, R.A., Ball, S.G., Morris, R.K.A., & Gilbert, F. (2022). Target-group
backgrounds prove effective at correcting sampling bias in Maxent models.
*Diversity and Distributions*, 28(1), 128–141.
https://doi.org/10.1111/ddi.13442 · *(Hoverfly records from Great Britain
(1983–2002) and virtual species with known distributions; four methods of
bias correction compared. A target-group background was the best method to
copy the sampling effort, but it sometimes corrected too much; the authors
tell users to check that a model is ecologically plausible. Decision 5.)*
*(From the repository page and the abstract, read 2026-10-17. Added
2026-10-17: Decision 5 cited it and this file had no entry.)*
*(Verified 2026-12-02: the record and the article PDF in the repository of
the University of Nottingham: the four authors, the title, Diversity and
Distributions 28(1), 128–141, the DOI; online 19 November 2021.)*

<!-- ref: paper -->
Gábor, L., Jetz, W., Lu, M., Rocchini, D., Cord, A., Malavasi, M.,
Zarzo-Arias, A., Barták, V., & Moudrý, V. (2022). Positional errors in
species distribution modelling are not overcome by the coarser grains of
analysis. *Methods in Ecology and Evolution*, 13(10), 2289–2302.
https://doi.org/10.1111/2041-210X.13956 · data:
https://doi.org/10.5061/dryad.79cnp5hx3 · *(Virtual species; 49
combinations of position error and grain. Model performance fell with more
position error and with a coarser grain; a coarser grain did not make up for
the error. Decision 21: the 1,000 m limit; the caution for a coarse-grain
model.)* *(From the abstract. Volume, issue, pages and the article DOI
verified 2026-10-17 from a university repository record.)*
*(Verified 2026-12-02: the records of three university repositories and
the first page of the article PDF (University of Bologna): the nine
authors, the title, Methods in Ecology and Evolution 13(10), 2289–2302, the
DOI; the Dryad page of the data opens.)*

<!-- ref: data -->
GBIF.org. *Bengal Tiger (Panthera tigris) Sighting based on Photographs from
Facebook in India*. Occurrence dataset, key
`ff8a7785-27c8-4162-907e-658e28a09ba1` (Nature Mates-Nature Club; CC0).
https://api.gbif.org/v1/dataset/ff8a7785-27c8-4162-907e-658e28a09ba1 ·
*(The largest tiger dataset of the download (2,306 records), and most of the
clean set: 20 of 45 records in the 1 km set, 273 of 300 in the 5 km set
(corrected 2026-10-17: said 253). The
entry does not say how a position was given to a photograph. Decision 21,
pending Week-14 item.)* *(Registry entry, read 2026-10-11 and 2026-10-17.)*
*(Verified 2026-12-02: the GBIF registry API: the title, the type
(occurrence), the licence (CC0 1.0) and the contacts (Nature Mates-Nature
Club). The publisher name is not in the record (a key only). The
description does not say how a position was given to a photograph.)*

<!-- ref: data -->
GBIF.org. *Mammal occurrence in rainforest fragments of the Valparai Plateau
and Anamalai Tiger Reserve, Western Ghats, India (2005-06)*. Occurrence
dataset, key `3732112e-848c-4fcc-b62d-e5acb9d12099` (CC BY 4.0).
https://api.gbif.org/v1/dataset/3732112e-848c-4fcc-b62d-e5acb9d12099 ·
*(The position is the approximate midpoint of a line transect, or comes
from the name of a place, with a coordinate uncertainty in metres. Decision
21, outcome of the dataset check: kept (k1).)* *(Registry entry, read
2026-10-17.)*
*(Verified 2026-12-02: the GBIF registry API: the title, the type
(sampling event), the licence (CC BY 4.0) and the text on positions of the
note.)*

<!-- ref: data -->
GBIF.org. *Camera trap database of Tiger from Rajaji National Park,
Uttarakhand*. Occurrence dataset, key `e61455a4-352d-4c55-83ea-dbca254e3b29`
(CC BY-NC 4.0).
https://api.gbif.org/v1/dataset/e61455a4-352d-4c55-83ea-dbca254e3b29 ·
*(305 tiger records, camera traps; the description says that the positions
of the images were degraded for security, and that exact positions are
available on request. Decision 21, Amendment 2.)* *(Registry entry, read
2026-10-11. The publisher name is not in the entry; the contacts are from
the Wildlife Institute of India.)*
*(Verified 2026-12-02: the GBIF registry API: the title, the type
(occurrence), the licence (CC BY-NC 4.0; added), the contacts (Wildlife
Institute of India), the about 305 records, and the text on degraded
positions of the note.)*

<!-- ref: software -->
GBIF Secretariat. *Date and time interpretation*. GBIF technical
documentation.
https://techdocs.gbif.org/en/data-processing/temporal-interpretation · *(If
the date fields of a record do not agree, GBIF keeps the part of the date on
which they agree and adds the flag `RECORDED_DATE_MISMATCH`; in the examples
of the page the year stays. A date that GBIF cannot process gets
`RECORDED_DATE_INVALID`. Decision 21, Amendment 1: no rule for the date
flags.)* *(Web page, read 2026-10-11 through a summary. The page has no
example of a conflict in the year.)*
*(Verified 2026-12-02: the page opens (title "Date and time
interpretation"); it gives the two flags and the rule of the note; its
examples of a mismatch are for the month, the day and the day of the year,
and none is for the year.)*

<!-- ref: software -->
GBIF Secretariat. *Occurrence download formats*. GBIF technical
documentation. https://techdocs.gbif.org/en/data-use/download-formats ·
*(The field list of the simple format: it has `issue`, `occurrenceStatus`,
`establishmentMeans`, `coordinatePrecision`, `datasetKey`, `order`, `family`
and `speciesKey`; `informationWithheld` and `dataGeneralizations` are in the
Darwin Core Archive format only. Decision 21 point 1.)* *(Web page.)*
*(Verified 2026-12-02: the page opens (title "Occurrence download
formats"); the simple format has the eight fields of the note, and
`informationWithheld` and `dataGeneralizations` are in the Darwin Core
Archive only. The page was read up to about half of its length.)*

<!-- ref: software -->
GBIF Secretariat. *Occurrence issues and flags*. GBIF technical
documentation.
https://techdocs.gbif.org/en/data-use/occurrence-issues-and-flags · *(The
names and meanings of the coordinate flags. Decision 21 step 4. The page
does not say which flags `hasGeospatialIssue` uses.)* *(Web page.)*
*(Verified 2026-12-02: the page opens (title "Occurrence issues and
flags"); it lists the coordinate flags with their meanings; it does not
name `hasGeospatialIssue`.)*

<!-- ref: forum -->
iNaturalist community forum. "Obscured polygons and rgbif?"
https://forum.inaturalist.org/t/obscured-polygons-and-rgbif/47092 ; "Common
birds being newly set to 'obscured' recently"
https://forum.inaturalist.org/t/common-birds-being-newly-set-to-obscured-recently/9753
; "When all sibling taxa have globally obscured taxon geoprivacy…"
https://forum.inaturalist.org/t/when-all-sibling-taxa-have-globally-obscured-taxon-geoprivacy-the-parent-taxon-should-be-automatically-obscured/18305
· *(An obscured observation gets a random point in a cell of a 0.2° grid,
and its public accuracy is the diagonal of the cell — one GBIF example has
29,458 m. The standard is to obscure a taxon with an IUCN status of Near
Threatened or worse; a curator can change it. One post says that all living
*Panthera* species are obscured. Decision 21 point 4.)* *(Forum posts, not
the official help page. The geoprivacy state of the tiger taxon was not
checked on iNaturalist.)*
*(Verified 2026-12-02: the three topics open. "Obscured polygons and
rgbif?" (first post 27 November 2023): a reply by the user pisum gives the
random point in a 0.2° cell, the diagonal as the accuracy and the example
of 29,458 m. "Common birds being newly set to 'obscured' recently" (first
post 27 January 2020): a post of 28 January 2020 by the user bobby23 gives
the rule for Near Threatened or worse; the Curator Guide, quoted in a reply,
lets a curator change it. The third topic (first post 24 November 2020,
bobby23) says that all living *Panthera* species are obscured. Forum posts
of users; rf1 group.)*

<!-- ref: data -->
iNaturalist contributors, iNaturalist. (2026). *iNaturalist Research-grade
Observations*. iNaturalist.org. Occurrence dataset.
https://doi.org/10.15468/ab3s5x · *(GBIF dataset key
`50c9509d-22c7-4a22-a47d-8c48425ef4a7`, read from the GBIF registry on
2026-10-11. Decision 21: `OCC_INAT_DATASET_KEY`.)*
*(Verified 2026-12-02: the GBIF registry API: the title, the DOI and the
citation text of the entry. The licence list in the record is blank.)*

<!-- ref: dup -->
Phillips, S.J. *maxnet: Fitting 'Maxent' Species Distribution Models with
'glmnet'*. R package. Source file `R/maxnet.formula.R`,
https://github.com/mrmaxent/maxnet · *(The default feature classes by the
number of presences: `l` below 10, `lq` below 15, `lqh` below 80, `lqph`
from 80. Decision 21 point 8: the value 80.)* *(Source file of the master
branch, read 2026-10-11.)*
*(Verified 2026-12-02: the source file of the master branch and of version
0.1.4 (the CRAN mirror on GitHub) give the same four default classes. The
note said that the package was not in `renv.lock`; it is now (0.1.4).)*

<!-- ref: paper -->
Phillips, S.J., Dudík, M., Elith, J., Graham, C.H., Lehmann, A., Leathwick,
J., & Ferrier, S. (2009). Sample selection bias and presence-only
distribution models: implications for background and pseudo-absence data.
*Ecological Applications*, 19(1), 181–197.
https://doi.org/10.1890/07-2153.1 · *(A background with the same bias as the
occurrence data; all occurrences of a target group "observed by similar
methods" as that background; 226 species. Decision 5; Decision 21 point
7.)* *(From the abstract.)*
*(Verified 2026-12-02: the PubMed record (PMID 19323182): the seven
authors, the title, Ecological Applications 19(1), 181–197, the DOI; the 226
species and the words of the note are in the abstract. PubMed shows no
retraction type.)*

<!-- ref: paper -->
van Proosdij, A.S.J., Sosef, M.S.M., Wieringa, J.J., & Raes, N. (2016).
Minimum required number of specimen records to develop accurate species
distribution models. *Ecography*, 39(6), 542–552.
https://doi.org/10.1111/ecog.01509 · *(Simulated species. Minimum sample
sizes of 3 (narrow-ranged) and 13 (widespread) in a virtual study area, and
of 14 and 25 in a real African study area. Decision 21 point 8: the value
25.)* *(From the abstract of the data record.)*
*(Verified 2026-12-02: the Dryad record of the data (with the DOI of the
article) and two citation index records: the four authors, the title,
Ecography 39(6), 542–552, the DOI; online 30 May 2015. The four minimum
sizes of the note are in the abstract.)*

<!-- ref: paper -->
Zizka, A., Silvestro, D., Andermann, T., Azevedo, J., Duarte Ritter, C.,
Edler, D., Farooq, H., Herdean, A., Ariza, M., Scharn, R., Svantesson, S.,
Wengström, N., Zizka, V., & Antonelli, A. (2019). CoordinateCleaner:
Standardized cleaning of occurrence records from biological collection
databases. *Methods in Ecology and Evolution*, 10(5), 744–751.
https://doi.org/10.1111/2041-210X.13152 · *(Automated tests for records at a
country or province centroid, at a capital, in the sea, and at an
institution such as a zoo or a museum. Decision 21: the ideas of steps 7 and
8; the package is not used.)* *(From the package manual, version 3.0.1.
Title, authors, volume, issue and pages verified 2026-10-17 from two
university repository records.)*
*(Verified 2026-12-02: the record and the author version (University of
Technology Sydney) and a library record: the fourteen authors, the title,
Methods in Ecology and Evolution 10(5), 744–751, the DOI.)*

## Effort surfaces (Decision 22)

*All entries in this section were read from abstracts, repository records
and documentation pages on 2026-10-17. No paper was read in full. Barber et
al. (2022) and Phillips et al. (2009) are in the section above.*

<!-- ref: software -->
Baddeley, A., Turner, R., and contributors. *spatstat.explore: Exploratory
Data Analysis for the 'spatstat' Family*. R package. Help page
`density.ppp`.
https://www.rdocumentation.org/packages/spatstat.explore/versions/3.5-2/topics/density.ppp
· *(`sigma` is the standard deviation of the kernel; the default edge
correction divides by the kernel mass inside the window (Diggle 1985).
Decision 22 points 5 and 7.)* *(Help page. The support radius of the
quartic kernel (√8 × `sigma`) was checked in a chat R session with
`spatstat.explore` 3.2.5; it is not in the help page.)*
*(Verified 2026-12-02: the help page of version 3.5-2 opens (the page
points to version 3.8-3 as the current one): `sigma` is the standard
deviation of the kernel; the default edge correction divides by the
convolution of the kernel with the window, the method of Diggle (1985).
The page gives no support radius for the quartic kernel.)*

<!-- ref: paper -->
Census of India 2011, as given in: Central Bureau of Health Intelligence
(2018). *National Health Profile 2018*. Ministry of Health and Family
Welfare, Government of India.
https://cbhidghs.mohfw.gov.in/Ebook/National%20Health%20Profile-2018%20(e-Book)/files/assets/basic-html/page-49.html
· *(640,932 villages, including uninhabited villages; 7,933 towns,
including census towns. Decision 22 point 4: the coverage of the
OpenStreetMap settlement layer.)* *(Secondary source; the Census tables
were not read.)*
*(Verified 2026-12-02: the page opens (table 1.1.6, "State/UT wise
distribution of Districts, Sub-Districts, Towns and Villages in India,
2011"); the India row gives the two counts of the note, with Census 2011
as the source.)*

<!-- ref: paper -->
Diggle, P. (1985). A kernel method for smoothing point process data.
*Journal of the Royal Statistical Society, Series C (Applied Statistics)*,
34(2), 138–147. https://doi.org/10.2307/2347366 · *(A kernel estimate of
intensity with a correction for edge effects. Decision 22 point 7.)* *(From
the abstract page.)*
*(Verified 2026-12-02: the RePEc record and a university research portal:
the author, the title, the journal, 34(2), 138–147, June 1985. The DOI
exists (the handle record of doi.org) and resolves to the JSTOR page
2347366.)*

<!-- ref: software -->
Esri. *How Kernel Density works*. ArcGIS Desktop 10.7 documentation.
https://desktop.arcgis.com/en/arcmap/10.7/tools/spatial-analyst-toolbox/how-kernel-density-works.htm
· *(The tool uses the quartic kernel of Silverman (1986, p. 76, equation
4.5); the search radius is where the kernel stops; the output is scaled so
that its integral is the number of points; the page gives no edge
correction. Phase 1 used this tool. Decision 22 points 5 and 7.)* *(Web
page.)*
*(Verified 2026-12-02: the page opens (title "How Kernel Density works");
it cites Silverman (1986, p. 76, equation 4.5) for the quartic kernel and
scales the output so that its integral is the number of points; it does
not name an edge correction.)*

<!-- ref: paper -->
Fourcade, Y., Engler, J.O., Rödder, D., & Secondi, J. (2014). Mapping
species distributions with MAXENT using a geographically biased sample of
presence data: a performance assessment of methods for correcting sampling
bias. *PLoS ONE*, 9(5), e97122.
https://doi.org/10.1371/journal.pone.0097122 · *(Five correction methods,
one virtual and two real species, four types of bias. Systematic sampling
of the records was the most consistent method. Decision 22, reason for
a2.)* *(From the abstract. The names of the other four methods are not in
the abstract and were not verified.)*
*(Verified 2026-12-02: the PubMed record (PMID 24818607): the four
authors, the title, PLoS ONE 9(5), e97122, the DOI; online 12 May 2014. The
abstract gives systematic sampling of the records as the most consistent
method. PubMed shows no retraction type.)*

<!-- ref: paper -->
Kramer-Schadt, S., Niedballa, J., Pilgrim, J.D., Schröder, B., Lindenborn,
J., Reinfelder, V., Stillfried, M., Heckmann, I., Scharf, A.K., Augeri,
D.M., Cheyne, S.M., Hearn, A.J., Ross, J., Macdonald, D.W., Mathai, J.,
Eaton, J., Marshall, A.J., Semiadi, G., Rustam, R., Bernard, H., Alfred,
R., Samejima, H., Duckworth, J.W., Breitenmoser-Wuersten, C., Belant, J.L.,
Hofer, H., & Wilting, A. (2013). The importance of correcting for sampling
bias in MaxEnt species distribution models. *Diversity and Distributions*,
19(11), 1366–1379. https://doi.org/10.1111/ddi.12096 · *(Spatial filtering
and background manipulation compared on two virtual species and 504 Malay
civet records; spatial filtering gave the best results. Decision 22,
reason for a2.)* *(From the repository record and the abstract.)*
*(Verified 2026-12-02: the records of the University of Konstanz, the
Technical University of Munich and the British Library: the title,
Diversity and Distributions 19(11), 1366–1379, the DOI. The names in the
records that were read agree with the author list; no record showed the
full list in one place.)*

<!-- ref: paper -->
Ranc, N., Santini, L., Rondinini, C., Boitani, L., Poitevin, F.,
Angerbjörn, A., & Maiorano, L. (2017). Performance tradeoffs in
target-group bias correction for species distribution models.
*Ecography*, 40(9), 1076–1087. https://doi.org/10.1111/ecog.02414 · *(92 terrestrial mammal
species, Mediterranean basin. A bias correction can replace an
underestimate with an overestimate, mostly where the sampling is low.
Decision 22, reason for a2.)* *(From the repository record.)*
*(Verified 2026-12-02: the records of Sapienza University of Rome and the
first page of the author version (Harvard): the seven authors, the title,
Ecography 40(9), 1076–1087, the DOI. The volume, the issue and the pages
are added.)*

<!-- ref: paper -->
Silverman, B.W. (1986). *Density Estimation for Statistics and Data
Analysis*. Chapman and Hall, London. Monographs on Statistics and Applied
Probability 26. · *(The quartic kernel, p. 76, equation 4.5,
as the Esri page cites it. Decision 22 point 5.)* *(Not read.)*
*(Verified 2026-12-02: library records: the author, the title, Chapman
and Hall, London, 1986, the series and its number 26, ix + 175 pages. The
book was not read; page 76 is as the Esri page cites it.)*

<!-- ref: paper -->
Warton, D.I., Renner, I.W., & Ramp, D. (2013). Model-based control of
observer bias for the analysis of presence-only data in ecology. *PLoS
ONE*, 8(11), e79168. https://doi.org/10.1371/journal.pone.0079168 ·
*(Observer-bias variables, such as access variables, go into the model
with the environmental variables; the prediction is made at one common
level of bias. Decision 22: a candidate use of the settlement surface,
decided in Week 14.)* *(From the repository record. Which bias value is
used at prediction was not verified.)*
*(Verified 2026-12-02: the PubMed record (PMID 24260167): the three
authors, the title, PLoS ONE 8(11), e79168, the DOI; online 18 November
2013. The abstract says that the prediction is made at a common level of
bias; which value was not verified. PubMed shows no retraction type.)*

## Model at a coarser grain (Decision 23)

*All entries in this section were read on 2026-10-18 from repository
records, abstracts, documentation pages, forum posts and one source file.
No paper was read in full. Gábor et al. (2022), Phillips et al. (2009),
Barber et al. (2022) and Ranc et al. (2017) are in the sections above.*

<!-- ref: paper -->
Botella, C., Joly, A., Monestiez, P., Bonnet, P., & Munoz, F. (2020). Bias
in presence-only niche models related to sampling effort and species
niches: Lessons for background point selection. *PLoS ONE*, 15(5),
e0232078. https://doi.org/10.1371/journal.pone.0232078 ·
https://agritrop.cirad.fr/595825 · *(A target-group background is
not affected by an uneven sampling effort, and has no bias if the summed
density of the target-group species is constant. The user must select the
group so that its species are "jointly abundant over the broadest
environmental sub-area". Decision 23, reason for r2.)* *(From the
repository record and the abstract.)*
*(Verified 2026-12-02: the PubMed record (PMID 32433677): the five
authors, the title, PLoS ONE 15(5), e0232078, the DOI (added); online 20
May 2020; the two statements of the note are in the abstract. PubMed shows
no retraction type.)*

<!-- ref: paper -->
Guisan, A., Graham, C.H., Elith, J., Huettmann, F., Dudík, M., Ferrier, S.,
Hijmans, R., Lehmann, A., Li, J., Lohmann, L.G., Loiselle, B., Manion, G.,
Moritz, C., Nakamura, M., Nakazawa, Y., Overton, J.McC., Peterson, A.T.,
Phillips, S.J., Richardson, K., Scachetti-Pereira, R., Schapire, R.E.,
Williams, S.E., Wisz, M.S., & Zimmermann, N.E. (2007). Sensitivity of
predictive species distribution models to change in grain size.
*Diversity and Distributions*, 13(3), 332–340.
https://doi.org/10.1111/j.1472-4642.2007.00342.x ·
https://researchonline.jcu.edu.au/2333/ · *(Presence-only data of 50
species in five regions, 10 methods. A grain 10 times coarser "does not
severely affect predictions"; performance fell in general, and some models
were better. Decision 23, reason for b3.)* *(From the repository record and
the abstract. The two grains of the test are not in the abstract.)*
*(Verified 2026-12-02: the records of James Cook University, the
University of Lausanne and two other universities: the title, Diversity and
Distributions 13(3), 332–340, May 2007, the names of the author list (in
parts), the 50 species, the five regions, the 10 methods and the words of
the note. The DOI (added) exists (the handle record of doi.org) and
resolves to the page of the publisher.)*

<!-- ref: software -->
iNaturalist. *How does iNaturalist protect the locations of sensitive
species?* Help page.
https://help.inaturalist.org/en/support/solutions/articles/151000233080-how-does-inaturalist-protect-the-locations-of-sensitive-species-
· *(An obscured observation gets a random point in a 0.2 × 0.2 degree
rectangle that includes the true location; species that location disclosure
puts at risk are obscured automatically. The page gives no IUCN rule and
does not say whether the grid is fixed. Decision 23 b3.)* *(Web page, read
through a summary.)*
*(Verified 2026-12-02: the page opens (the title of the entry); it gives
the random point in a 0.2 × 0.2 degree rectangle and the automatic
obscuring; no IUCN rule; it does not say whether the grid is fixed.)*

<!-- ref: software -->
iNaturalist. *app/models/observation.rb*. Source code of the iNaturalist web
application. https://github.com/inaturalist/inaturalist (branch `main`,
commit `0e15a4a4bd64b914672be1e4e6492c272a79fa9a`) · *(The constant
`COORDINATE_UNCERTAINTY_CELL_SIZE` is 0.2. `uncertainty_cell_center_latlon`
gives the cell centre as the coordinate minus (the coordinate modulo 0.2)
plus 0.1; `random_neighbor_lat_lon` gives the public point as that centre
plus a random offset of up to 0.1° on each axis;
`uncertainty_cell_diagonal_meters` gives the public accuracy as the diagonal
of the cell. So the public point is in the same fixed cell as the true
point. Decision 23 b3; it confirms the cell rule of Decision 21 point 4.)*
*(Source file of the current branch. The code of earlier years was not
checked.)*
*(Verified 2026-12-02: the file at the commit of the entry: the constant
0.2, the cell centre, the random offset of up to half a cell on each axis
and the diagonal of the cell, as in the note. A comment in the code calls
the result the south-west corner; the code gives the centre. About three
quarters of the file was read.)*

<!-- ref: forum -->
iNaturalist community forum. "Replicating geoprivacy polygons in GIS."
https://forum.inaturalist.org/t/replicating-geoprivacy-polygons-in-gis/36905
· *(A user writes that obscuration uses the 0.2 × 0.2 degree grid rectangle
that contains the true location; in a reply the same user writes "I
believe" before the statement that the public point is a random point
inside it. Decision 23 b3.)* *(Forum posts by users, not staff.)*
*(Verified 2026-12-02: the topic opens (first post 1 November 2022); the
user is jdmore, not marked as staff; the reply of 2 November 2022 gives the
random point as a belief. The note now says this. Forum posts of users;
rf1 group. The source code of the entry above confirms the rule.)*

<!-- ref: software -->
Phillips, S.J. *maxnet: Fitting 'Maxent' Species Distribution Models with
'glmnet'*. Version 0.1.4. Reference manual, CRAN.
https://cran.r-project.org/web/packages/maxnet/refman/maxnet.html ·
*(Usage: `maxnet(p, data, f = maxnet.formula(p, data), regmult = 1, regfun
= maxnet.default.regularization, addsamplestobackground = T, ...)`; with
`T`, each presence sample that is not already in the background is added
to it. Decision 23 points 5 and 6.)* *(Web page.)*
*(Verified 2026-12-02: the page opens (version 0.1.4, the version in
`renv.lock`); the usage line and the text on `addsamplestobackground` are
as in the note. The note said that the locked version was still to be set
(task 14.2); it is 0.1.4.)*

## Model settings (Decision 24)

*All entries in this section were read on 2026-10-25 from repository
records, abstracts, package help pages and source files, or are given as
another source cites them (marked). No paper was read in full. Phillips et
al. (2009) and Warton et al. (2013) are in the sections above.*

<!-- ref: paper -->
Dormann, C.F., Elith, J., Bacher, S., Buchmann, C., Carl, G., Carré, G.,
Marquéz, J.R.G., Gruber, B., Lafourcade, B., Leitão, P.J., Münkemüller, T.,
McClean, C., Osborne, P.E., Reineking, B., Schröder, B., Skidmore, A.K.,
Zurell, D., & Lautenbach, S. (2013). Collinearity: a review of methods to
deal with it and a simulation study evaluating their performance.
*Ecography*, 36(1), 27–46. https://doi.org/10.1111/j.1600-0587.2012.07348.x
· *(Methods made for collinearity did not do better than a GLM with a
threshold-based pre-selection; |r| > 0.7 "was an appropriate indicator for
when collinearity begins to severely distort model estimation". Decision 24
k1.)* *(From the repository record and the abstract.)*
*(Verified 2026-12-02: the records of the University of Southampton,
Macquarie University and the University of Twente: the eighteen authors,
the title, Ecography 36(1), 27–46, the DOI.)*

<!-- ref: software -->
ecospat (R package), version 3.4. Help page `ecospat.boyce`: "Calculate
Boyce Index". https://rdocumentation.org/packages/ecospat/versions/3.4/topics/ecospat.boyce
and https://rdrr.io/pkg/ecospat/man/ecospat.boyce.html · *(Usage
`ecospat.boyce(fit, obs, nclass = 0, window.w = "default", res = 100,
PEplot = TRUE, rm.duplicate = TRUE, method = 'spearman')`; with
`rm.duplicate = TRUE`, "only one of the successive duplicated P/E values
are used to compute the correlation". Task 14.5: implementation point 3 of
Decision 24 keeps the repeated values, so a Boyce value of this project is
not the value of `ecospat.boyce()` at its default. The package is not
used.)* *(Help page, read 2026-10-25 through a summary of the fetch tool.)*
*(Verified 2026-12-02: the help page of version 3.4 opens (the page points
to version 4.1.3 as the current one); the usage line and the text on
`rm.duplicate` are as in the note.)*

<!-- ref: software -->
ENMeval (R package). Help page `aic.maxent`: "Calculate AICc from Maxent
model prediction". https://rdrr.io/cran/ENMeval/man/aic.maxent.html · *(The
raw predictions are scaled so that all cells of the study extent sum to 1;
LL = the sum of the logs of the predictions at the occurrences; K = the
non-zero coefficients, "an estimate of the true degrees of freedom"; no
value if K exceeds n. Decision 24 f3.)* *(Help page.)*
*(Verified 2026-12-02: the page opens; it gives the scaling (when a raster
of the study extent is given), LL, K and the result `NA` when K exceeds n.
The page shows no version number.)*

<!-- ref: software -->
ENMeval (R package), version 0.1.0. Help page `ENMevaluate`.
https://rdocumentation.org/packages/ENMeval/versions/0.1.0/topics/ENMevaluate
· *(The "block" partition: four bins cut by lines of latitude and longitude
with equal numbers of occurrences; OR10 and ORmin; the reference entries of
Radosavljevic & Anderson (2014) and Warren & Seifert (2011). Decision 24 v1
and f3.)* *(Help page, read through a summary.)*
*(Verified 2026-12-02: the help page of version 0.1.0 opens (the page
points to version 2.0.6 as the current one); it gives the "block"
partition, OR10 and ORmin, and the two references with journal, volume and
pages.)*

<!-- ref: paper -->
Hirzel, A.H., Le Lay, G., Helfer, V., Randin, C., & Guisan, A. (2006).
Evaluating the ability of habitat suitability models to predict species
presences. *Ecological Modelling*, 199(2), 142–152.
https://doi.org/10.1016/j.ecolmodel.2006.05.017 · PDF:
https://www.unil.ch/biomapper/Download/Hirzel-EcoMod-2006.pdf · *(The
continuous Boyce index: a predicted-to-expected ratio in a moving window
(width 0.1 recommended); values near 0 mean that the model does not differ
from a chance model; the most accurate presence-only evaluator of the
study. Decision 24 v1 and g2.)* *(Paper, read through a summary.)*
*(Verified 2026-12-02: the first page of the PDF at the link, the record
of the University of Basel and a CiNii record from Crossref data: the five
authors, the title, Ecological Modelling 199, 142–152, 2006, the DOI
(added). The issue is 2 in the Basel and Crossref records and 1 in the
record of the University of Lausanne; the entry gives 2.)*

<!-- ref: software -->
Phillips, S.J. *maxnet*. Source files `R/maxnet.R`, `R/maxnet.formula.R`,
`R/maxnet.default.regularization.R`, `R/predict.maxnet.R`, master branch.
https://github.com/mrmaxent/maxnet · *(`addsamplestobackground = T` adds
each presence row that is not in the background to it; the background rows
get a weight of 100; the object holds `betas`, `alpha`, `entropy`,
`penalty.factor`, the minimum and maximum of each feature and covariate,
`samplemeans` and `levels`, not the data rows; `predict()` clamps by
default; the default feature classes by the number of presences. Decision
24 points 4, 6 and 11.)* *(Source files, read 2026-10-25. The locked version
is set when `maxnet` goes into `renv.lock`.)* *(2026-10-25, task 14.5:
`renv.lock` holds `maxnet` 0.1.4 and `glmnet` 5.0. The source files were
read on the master branch, not at the tag of 0.1.4.)* *(2026-10-31, task
15.3: `R/maxnet.R` and `R/predict.maxnet.R` read at the tag v0.1.4 (commit
`c2b9270`): `varmin` and `varmax` over all data rows (presences, background
and the presences added to it); `predict()` clamps the covariates, then the
features; link = features × coefficients + `alpha`; cloglog = 1 −
exp(−exp(`entropy` + link)). The same as on the master branch. Decision 25
points 1 and 2.)*
*(Verified 2026-12-02: `R/maxnet.R` and `R/maxnet.formula.R` of version
0.1.4 (the CRAN mirror on GitHub): the presence rows that are not in the
background are added to it; `weights <- p+(1-p)*100` (background rows 100,
presence rows 1); the object holds `betas`, `alpha`, `entropy`,
`penalty.factor`, `featuremins` and `featuremaxs`, `varmin` and `varmax`,
`samplemeans` and `levels`. The same as the note.)*

<!-- ref: paper -->
Radosavljevic, A., & Anderson, R.P. (2014). Making better Maxent models of
species distributions: complexity, overfitting and evaluation. *Journal of
Biogeography*, 41(4), 629–643. https://doi.org/10.1111/jbi.12227 · *(Decision 24, reason for f3: the default
regularisation can overfit, and a spatially independent evaluation shows
it.)* *(Not read: the claim is from the title and its use in ENMeval.)*
*(Verified 2026-12-02: a ScienceOpen record and two citation index
records: the two authors, the title, Journal of Biogeography 41(4),
629–643, April 2014 (online 6 December 2013), the DOI. The issue and the
DOI are added.)*

<!-- ref: paper -->
Roberts, D.R., Bahn, V., Ciuti, S., Boyce, M.S., Elith, J.,
Guillera-Arroita, G., Hauenstein, S., Lahoz-Monfort, J.J., Schröder, B.,
Thuiller, W., Warton, D.I., Wintle, B.A., Hartig, F., & Dormann, C.F.
(2017). Cross-validation strategies for data with temporal, spatial,
hierarchical, or phylogenetic structure. *Ecography*, 40(8), 913–929. https://doi.org/10.1111/ecog.02881 ·
https://pred.uni-regensburg.de/id/eprint/1455/ · *(Random cross-validation
of structured data can cause "serious underestimation of predictive
error"; block cross-validation is "nearly universally more appropriate";
blocks can restrict the predictor ranges of the training data. Decision 24
v1.)* *(From the repository record and the abstract.)*
*(Verified 2026-12-02: the first page of the article PDF (University of
Freiburg), the Regensburg record and two library records: the fourteen
authors, the title, Ecography 40(8), 913–929, the DOI (added).)*

<!-- ref: paper -->
Valavi, R., Elith, J., Lahoz-Monfort, J.J., & Guillera-Arroita, G. (2019).
blockCV: An R package for generating spatially or environmentally separated
folds for k-fold cross-validation of species distribution models. *Methods
in Ecology and Evolution*, 10(2), 225–232.
https://doi.org/10.1111/2041-210X.13107 · *(Blocks of a set size are
assigned to the folds at random, systematically or in a checkerboard; a
block size can come from the range of spatial autocorrelation. Decision 24
v1; the package is not used.)* *(From the package manual.)*
*(Verified 2026-12-02: the citation in the vignette of the package, the
record of the University of Melbourne and a British Library record: the
four authors, the title, Methods in Ecology and Evolution 10(2), 225–232,
the DOI.)*

<!-- ref: paper -->
Warren, D.L., & Seifert, S.N. (2011). Ecological niche modeling in Maxent:
the importance of model complexity and the performance of model selection
criteria. *Ecological Applications*, 21(2), 335–342.
https://doi.org/10.1890/10-1171.1 · *(The basis of the AICc
method of ENMeval. Decision 24 f3.)* *(Not read.)*
*(Verified 2026-12-02: the PubMed record (PMID 21563566): the two
authors, the title, Ecological Applications 21(2), 335–342, March 2011, the
DOI. The issue and the DOI are added. PubMed shows no retraction type.)*

## Prediction and publication (Decision 25)

*All entries in this section were read on 2026-10-31 from repository
records, abstracts, a package manual, a tutorial, a manual page, a
user-group thread and extracts that a search tool gave, or are given as
another source cites them (marked). No paper was read in full. Hirzel et
al. (2006) and the `maxnet` source files are in the section "Model settings
(Decision 24)"; the `maxnet` reference manual is in the section "Model at a
coarser grain (Decision 23)".*

<!-- ref: paper -->
Brewer, C.A., & Pickle, L. (2002). Evaluation of methods for classifying
epidemiological data on choropleth maps in series. *Annals of the
Association of American Geographers*, 92(4), 662–681.
https://doi.org/10.1111/1467-8306.00310 ·
https://pure.psu.edu/en/publications/evaluation-of-methods-for-classifying-epidemiological-data-on-cho/
· *(Seven classing methods, 56 subjects, series of mortality maps.
Quantile and minimum-boundary-error classes were "best suited for these
general choropleth map-reading tasks"; natural breaks and a hybrid
equal-interval method gave responses "less than 70 percent as accurate as
for quantiles"; careful optimisation gave "no benefit over the simpler
quantile method". Decision 25 c1 and n5.)* *(From the repository record and
the abstract. The number of classes of the test was not found.)*
*(Verified 2026-12-02: the record of Penn State University and two
citation index records: the two authors, the title, Annals of the
Association of American Geographers 92(4), 662–681, December 2002, the
DOI; seven methods, 56 subjects and the result for quantiles are in the
abstract.)*

<!-- ref: paper -->
Elith, J., Kearney, M., & Phillips, S. (2010). The art of modelling
range-shifting species. *Methods in Ecology and Evolution*, 1(4), 330–342.
https://doi.org/10.1111/j.2041-210X.2010.00036.x · *(The multivariate
environmental similarity surface (MESS): the similarity of a point to a
reference set of points over a set of predictors, as the minimum of the
similarity for each predictor; a negative value marks a point "outside the
range of environments over the reference set, so these are novel
environments". Decision 25 b2.)* *(Not read. The GRASS manual page of `r.mess`
(https://grass.osgeo.org/grass65/manuals/addons/r.mess.html) quotes the
paper for the first part of the definition, the similarity of a point to a
reference set of points over a set of predictors. The minimum over the
predictors and the reading of a negative value (the quoted words above)
are the text of the GRASS page, not a quote of the paper.)*
*(Verified 2026-12-02: the first page of the article PDF (on a course
site), the record of the University of Melbourne and a citation index
record: the three authors, the title, Methods in Ecology and Evolution
1(4), 330–342, the DOI. Corrected: the note gave the reading of a negative
value as words of the paper; they are words of the GRASS page.)*

<!-- ref: paper -->
Gilmartin, P., & Shelton, E. (1990). Choropleth maps on high resolution
CRTs: the effects of number of classes and hue on communication.
*Cartographica*, 26(2), 40–52. https://core.ac.uk/download/149235946.pdf ·
*(Map-reading accuracy by the number of classes and the hue on a screen.
Earlier estimates of the number of grey shades that people can tell apart
"fall generally within the range of 'seven, plus or minus two'". The paper
quotes Evans (1977: 98) on the number of classes: "Generally, it is taken
as seven or eight (Jenks and Knos, 1961); certainly it would rarely exceed
ten or fall below four." Decision 25 n5.)* *(From an extract of the text
that a search tool gave; the paper was not read in full. Evans (1977) was
not read; Lei et al. (2023) cite Evans differently, see below.)*
*(Verified 2026-12-02: the PDF at the link (CORE) opens; its title, the two
authors and the citation line "Cartographica, v. 26(2): 40-52" are on the
first page.)*

<!-- ref: paper -->
Hastie, T., & Fithian, W. (2013). Inference from presence-only data; the
ongoing controversy. *Ecography*, 36(8), 864–867.
https://doi.org/10.1111/j.1600-0587.2013.00321.x · *(From presence-only
data with a background sample, "one cannot learn the overall species
occurrence probability, or prevalence, without making unjustified
simplifying assumptions". Decision 25 c1.)* *(From the abstract and an
extract of the PMC author manuscript, PMC4258395.)*
*(Verified 2026-12-02: the PubMed record (PMID 25492992): the two authors,
the title, Ecography 36(8), 864–867, the DOI; the quoted sentence is in the
abstract. PubMed shows no retraction type.)*

<!-- ref: paper -->
Hirzel, A.H., Le Lay, G., Helfer, V., Randin, C., & Guisan, A. (2007).
*Evaluating presence-only habitat-suitability models.* Poster, ECEM 2007.
https://www.unil.ch/biomapper/Download/Hirzel-PresenceOnlyEvaluation-ECEM-2007.pdf
· *(The habitat-suitability map "is reclassified into four classes (for
instance …)", and the observed-to-expected ratio of the presences is
computed for each class. Decision 25, the rejected option n4.)* *(Poster,
read through an extract of the text; the layout of the poster was not
seen. That the class boundaries come from the P/E curve is from Hirzel et
al. (2006), section "Model settings (Decision 24)".)*
*(Verified 2026-12-02: a search snippet of the PDF at the link: the title
and the five authors. The year and the meeting (ECEM 2007) are from the
name of the file only.)*

<!-- ref: paper -->
Lei, F., Fan, A., MacEachren, A.M., & Maciejewski, R. (2023). GeoLinter: a
linting framework for choropleth maps. arXiv:2310.13707. https://arxiv.org/pdf/2310.13707 ·
Published version: *IEEE Transactions on Visualization and Computer
Graphics*, 30(2), 1592–1607 (2024). https://doi.org/10.1109/TVCG.2023.3322372 · *(For simple
maps, "cartographers generally recommend that the number of classes is
confined between three (3) to seven (7)", citing the textbook of Slocum et
al.; in line with Miller's 7 ± 2; "Evans [20] recommends that five or
fewer classes be used for novice map readers". Decision 25 n5.)* *(From
an extract of the text that a search tool gave. The textbook of Slocum et
al. and Evans (1977) were not read. The two readings of Evans (here and in
Gilmartin & Shelton 1990) do not agree.)*
*(Verified 2026-12-02: the arXiv page: the title, the four authors,
submitted 5 October 2023. The page gives a DOI of a published version,
10.1109/TVCG.2023.3322372; the record of that DOI was not read. The author
list is complete now.)*
*(rc1, 2026-12-03: Crossref gives the published version of the DOI: IEEE
Transactions on Visualization and Computer Graphics, 30(2), 1592–1607
(2024), four authors, the same title. Cite that version on the site.)*
*(2026-12-04, rl2 of task 21.5: the published version is added to the
citation, so that the list of the site gives it.)*

<!-- ref: forum -->
Maxent user group (Google group "Maxent"). A thread on how to read the
cloglog output. https://groups.google.com/g/maxent/c/f8t5VvHtzII ·
*(Users ask how to read cloglog output. One answer: "refer to cloglog or logistic transformations
as an estimate of suitability. If that sounds vague to you, it is vague for
a reason -- because we are assuming some or all assumptions have not been
met to call it a probability of presence." Decision 25 f3, the legend
label.)* *(User-group posts. Not a source to cite on the site.)*
*(Verified 2026-12-02: the thread opens. Its title is "Interpretation of
output" (first post 18 September 2017); the answer is by Jamie M. Kass, 25
May 2019, and gives the advice of the note. rf1 group.)*

<!-- ref: software -->
Phillips, S.J. (2017). *A Brief Tutorial on Maxent.*
https://biodiversityinformatics.amnh.org/open_source/maxent/Maxent_tutorial2017.pdf
· *(The four output formats "are all monotonically related, but they are
scaled differently, and have different interpretations"; cloglog "gives an
estimate between 0 and 1 of probability of presence", and "probability of
presence depends strongly on details of the sampling design"; cloglog
"estimates probability of presence assuming that the sampling design is
such that typical presence localities have an expected abundance of one
individual per quadrat, which results in a probability of presence of about
0.63". Decision 25 a1 and f3.)* *(Tutorial, read through an extract of the
text; the last quote was first read as a Maxent user-group post quotes the
tutorial.)*
*(Verified 2026-12-02: the PDF opens (title "A Brief Tutorial on Maxent",
Steven J. Phillips); the four statements of the note, the one on 0.63
included, are in the text.)*

<!-- ref: paper -->
Phillips, S.J., Anderson, R.P., Dudík, M., Schapire, R.E., & Blair, M.E.
(2017). Opening the black box: an open-source release of Maxent.
*Ecography*, 40(7), 887–893. https://doi.org/10.1111/ecog.03049 · *(The
open-source release uses a cloglog transform "to produce an estimate of
occurrence probability", from the reading of Maxent as an inhomogeneous
Poisson process; the raw output is an estimate of relative abundance.
Decision 25 a1.)* *(From the repository record and the abstract.)*
*(Verified 2026-12-02: the records of Princeton University and of the
NSF public access repository, and the appendix page of Ecography: the five
authors, the title, Ecography 40(7), 887–893, July 2017, the DOI.)*

<!-- ref: paper -->
Phillips, S.J., & Elith, J. (2013). On estimating probability of presence
from use–availability or presence–background data. *Ecology*, 94(6),
1409–1419. https://doi.org/10.1890/12-1520.1 · *(A simulation with seven
species: methods that do not take the prevalence as an extra parameter
"grossly under- or overestimated probability of presence" for six species;
"Presence–background data must be augmented with an additional datum,
e.g., species' prevalence, to reliably estimate absolute (rather than
relative) probability of presence." Decision 25 c1.)* *(From the abstract.)*
*(Verified 2026-12-02: the PubMed record (PMID 23923504): the two
authors, the title, Ecology 94(6), 1409–1419, June 2013, the DOI; the
seven species and the quoted words are in the abstract. PubMed shows no
retraction type.)*

<!-- ref: dup -->
Phillips, S.J. *maxnet*, version 0.1.4. Reference manual: `predict.maxnet`
and the model object. https://stat.ethz.ch/CRAN/web/packages/maxnet/refman/maxnet.html
and https://atsa-es.r-universe.dev/maxnet/maxnet.pdf · *(`predict(object,
newdata, clamp = T, type = c("link", "exponential", "cloglog",
"logistic"))`; with `clamp`, "predictors and features are restricted to the
range seen during model training"; cloglog is `1-exp(-exp(entropy+lp))`;
the object holds `varmin` and `varmax` ("minimum of each predictor, to be
used for clamping") and `featuremins` and `featuremaxs`. Decision 25 a1 and
b2.)* *(Package manual.)*
*(Verified 2026-12-02: the manual page at the first link opens (version
0.1.4): the usage of `predict`, the text on `clamp`, the cloglog formula
and the bounds of the object, as in the note.)*

## Gi\* settings (Decision 26)

*All entries in this section were read on 2026-11-07, from a tool manual
page, a package manual, an open-access paper and a book chapter (extracts
through a fetch tool), a mailing-list thread (through a summary), a
repository record, and the reference list of the PySAL `esda` package
(marked). No paper was read in full. Verify each entry before it is cited
on the site. Phillips et al. (2009) is in the section "Occurrence cleaning
(Decision 21)".*

<!-- ref: paper -->
Anselin, L. (2023). *An Introduction to Spatial Data Science with GeoDa*
(online book, volume 1), §16.5 "Significance and interpretation".
https://lanselin.github.io/introbook_vol1/sigandinterpretation.html ·
*(The false discovery rate is "a slightly less conservative option" than a
Bonferroni bound. With permutations, the smallest pseudo p-value limits the
bounds: "data sets with n > 1000 cannot have a single significant location
using the Bonferroni criterion" (α = 0.01, the largest number of
permutations of GeoDa), and "The same limitation applies to the FRD
criterion" [sic]. "The p-values of the local statistic may be affected by
the presence of global spatial autocorrelation." Decision 26 e1, m1 and
"Limitations".)* *(Extracts through a fetch tool. The print edition was
not checked.)*
*(Verified 2026-12-02: the page opens (§16.5 "Significance and
Interpretation" of the book); the four quoted sentences are on the page.
The limit for n > 1000 is for α = 0.01 and the largest number of
permutations of GeoDa, 99,999.)*

<!-- ref: paper -->
Anselin, L., & Li, X. (2019). Operational local join count statistics for
cluster detection. *Journal of Geographical Systems*, 21(2), 189–210.
https://doi.org/10.1007/s10109-019-00299-x ·
https://pmc.ncbi.nlm.nih.gov/articles/PMC6546301 · *(The local join count
is a "constrained form of the local Gi\*, limited to observations where
xi = 1". Inference by a one-sided conditional permutation, pseudo p =
(v + 1)/(r + 1). The paper gives the exact conditional hypergeometric
probability of a count and says that "the permutation approach is to be
preferred, since it does not require any parametric assumptions";
asymptotic approximations for a local statistic "are not pursued". Decision
26 e1.)* *(Open-access paper; extracts through a fetch tool; the full text
was not read.)*
*(Verified 2026-12-02: the PubMed record (PMID 31171898): the two authors,
the title, Journal of Geographical Systems 21(2), 189–210, the DOI; online
2 May 2019. PubMed shows no retraction type.)*

<!-- ref: paper -->
Benjamini, Y., & Hochberg, Y. (1995). Controlling the false discovery
rate: a practical and powerful approach to multiple testing. *Journal of
the Royal Statistical Society, Series B (Methodological)*, 57(1), 289–300.
https://doi.org/10.1111/j.2517-6161.1995.tb02031.x ·
https://planosphere.stowers.org/pub/197 · *("It calls for controlling the
expected proportion of falsely rejected hypotheses-the false discovery
rate." Decision 26 m1.)* *(From a repository record and the abstract.)*
*(Verified 2026-12-02: the record of Tel Aviv University and two data
repository citations: the two authors, the title, Journal of the Royal
Statistical Society Series B 57(1), 289–300, the DOI. The series, the issue
and the DOI are added. Older citations give 10.2307/2346101 as a JSTOR
DOI; corrected by rc1 (2026-12-03): no DOI agency knows it, so it is not a
DOI.)*

<!-- ref: paper -->
Benjamini, Y., & Yekutieli, D. (2001). The control of the false discovery
rate in multiple testing under dependency. *The Annals of Statistics*,
29(4), 1165–1188. https://doi.org/10.1214/aos/1013699998 ·
http://www.jstor.org/stable/2674075 · *(Cited for the
condition of positive dependence under which the Benjamini–Hochberg
procedure controls the false discovery rate. Decision 26 "Limitations".)*
*(The paper was not read; the statement is in its abstract.)*
*(Verified 2026-12-02: the Project Euclid page and the first page of the
article PDF: the two authors, the title, The Annals of Statistics 29(4),
1165–1188, August 2001, the DOI (added). The abstract says that the
Benjamini–Hochberg procedure controls the false discovery rate under
positive regression dependency on the true null hypotheses.)*

<!-- ref: forum -->
Bivand, R. (2024, 4 July). Re: Seeking guidance for best application of
spdep localG_perm. R-sig-Geo mailing list.
https://stat.ethz.ch/pipermail/r-sig-geo/2024-July/029449.html · *(For a
variable that is not bell-shaped, with conditional permutations, "Pr(z !=
E(Gi)) Sim" is preferred; "In all cases, adjustment for multiple
comparisons is judicious", and FDR adjustment is "a reasonable
compromise"; "All one gets from increasing the number of simulations is
more digits in the p-value." Decision 26 e1 and m1.)*
*(A mailing-list post: not to be cited on the site.)*
*(Verified 2026-12-02: the message at the link is by Roger Bivand, 4 July
2024, and gives the four statements of the note. Corrected: the entry gave
the address 029450 and said that it was the message that starts the
thread; 029450 is a reply of 8 July 2024 by the user who started the thread
that quotes the message of Bivand, and the thread starts at 029447. rf1 group.)*

<!-- ref: paper -->
Caldas de Castro, M., & Singer, B.H. (2006). Controlling the false
discovery rate: a new application to account for multiple and dependent
tests in local statistics of spatial association. *Geographical Analysis*,
38(2), 180–208. https://doi.org/10.1111/j.0016-7363.2006.00682.x ·
*(The false discovery rate for local statistics of spatial association.
Decision 26 m1.)* *(From the PySAL reference list only; the paper was not
read.)*
*(Verified 2026-12-02: the reference list of the PySAL `esda`
documentation (Geographical Analysis 38(2), 180–208, April 2006). The DOI
exists (the handle record of doi.org) and resolves to the page of the
publisher.)*

<!-- ref: paper -->
Clopper, C. J., & Pearson, E. S. (1934). The use of confidence or fiducial
limits illustrated in the case of the binomial. *Biometrika*, 26(4),
404–413. https://doi.org/10.2307/2331986 · *(The help page of
`stats::binom.test()`: "Confidence intervals are obtained by a procedure
first given in Clopper and Pearson (1934). This guarantees that the
confidence level is at least 'conf.level', but in general does not give
the shortest-length confidence intervals." The interval of the permutation
check of STEP 16.3 (q1 of task 16.2).)* *(From the help page of R 4.3.3 in
the chat's workspace and a bibliography record (bibbase); the paper was not
read.)*
*(Verified 2026-12-02: a bibliography record and a citation index record:
the two authors, the title, Biometrika 26(4), 404–413, December 1934, the
DOI.)*

<!-- ref: software -->
Esri. How Hot Spot Analysis (Getis-Ord Gi\*) works. ArcGIS Pro
documentation.
https://pro.arcgis.com/en/pro-app/tool-reference/spatial-statistics/h-how-hot-spot-analysis-getis-ord-gi-spatial-stati.htm
· *("Results aren't reliable with less than 30 features"; "All features
should have at least one neighbor"; "Features should have about eight
neighbors each, especially if the values for the Input Field parameter
value are skewed"; incident data are aggregated before the analysis.
Decision 26 k1.)* *(Tool documentation, through a fetch tool; the
software version of the page was not recorded.)*
*(Verified 2026-12-02: the page opens (the title of the entry); the three
quoted sentences are on the page. The page shows no software version.)*

<!-- ref: paper -->
Getis, A., & Ord, J.K. (1992). The analysis of spatial association by use
of distance statistics. *Geographical Analysis*, 24(3), 189–206.
https://doi.org/10.1111/j.1538-4632.1992.tb00261.x · *(The G statistics,
defined by a distance band. Decision 26 d1.)* *(From the PySAL reference
list only; the paper was not read.)*
*(Verified 2026-12-02: a search snippet of the first page of the paper
(Geographical Analysis, Vol. 24, No. 3, July 1992) and the reference list
of the PySAL `esda` documentation (pages 189–206, the DOI). The DOI exists
(the handle record of doi.org).)*

<!-- ref: paper -->
Ord, J.K., & Getis, A. (1995). Local spatial autocorrelation statistics:
distributional issues and an application. *Geographical Analysis*, 27(4),
286–306. https://doi.org/10.1111/j.1538-4632.1995.tb00912.x · *(The
standard form of G\*_i of Decision 26 point 6. Decision 26 e1.)* *(From the
PySAL reference list only; the paper was not read. The formula of point 6
is the standard form as the chat knows it; it was not checked against the
paper or against a page that was read. Its denominator was checked by
algebra: the standard deviation of a window sum under sampling without
replacement.)*
*(Verified 2026-12-02: a reference work entry of Springer (Geographical
Analysis 27, 286–306) and an abstract record. The DOI exists (the handle
record of doi.org). The issue (4) was not seen on a record.)*

<!-- ref: software -->
*sfdep*, version 0.2.4. Reference manual: `local_gstar`,
`local_gstar_perm`.
https://search.r-project.org/CRAN/refmans/sfdep/html/local_gstar.html ·
*(`local_gstar_perm(x, nb, wt, nsim = 499, alternative = "two.sided",
...)`; `p_folded_sim`: "p-value based on the implementation of Pysal which
always assumes a two-sided test taking the minimum possible p-value".
Decision 26 g2, rejected.)* *(Package manual. The author is not on the
page that was read.)*
*(Verified 2026-12-02: the page opens (version 0.2.4); the usage line and
the text on `p_folded_sim` are as in the note; no author on the page.)*

## Figures (task 16.4)

*Both entries were read on 2026-11-07: the authors' web page of the paper
(through a fetch tool) and the CRAN page of the package. The paper was not
read in full. Verify each entry before it is cited on the site.*

<!-- ref: software -->
Garnier, S., Ross, N., Rudis, B., Sciaini, M., Camargo, A. P., & Scherer,
C. *viridisLite: Colorblind-Friendly Color Maps (Lite Version)*. R package.
https://doi.org/10.32614/CRAN.package.viridisLite · *(The palette of
`fig_04` and `fig_05` (`FIG_STAGE3_PALETTE` = "viridis"). The project uses
version 0.4.2 (`renv.lock`); the CRAN page read on 2026-11-07 gives
version 0.4.3 (2026-02-04) and this author list.)*
*(Verified 2026-12-02: the CRAN index page and reference manual, through
search snippets of CRAN and its mirrors (the CRAN host refuses the fetch
tool): version 0.4.3, published 2026-02-04, is still the current version;
the six authors and the DOI are as above.)*

<!-- ref: paper -->
Machado, G. M., Oliveira, M. M., & Fernandes, L. A. F. (2009). A
physiologically-based model for simulation of color vision deficiency.
*IEEE Transactions on Visualization and Computer Graphics*, 15(6),
1291–1298. https://doi.org/10.1109/TVCG.2009.113 ·
https://www.inf.ufrgs.br/~oliveira/pubs_files/CVD_Simulation/CVD_Simulation.html
· *(Table 1 of the page gives a matrix for each type and severity;
severity 1.0 "represents the highest severity or a case of dichromacy".
The chat used the matrices of severity 1.0 for the three types on the
colours of `fig_06` and the state fill (`FIG_GISTAR_COLOURS`, task 16.4).)*
*(The DOI is not in the page text that was read.)*
*(Verified 2026-12-02: according to PubMed (PMID 19834201), the three
authors, the title, 15(6), 1291–1298, and the DOI, now added. PubMed shows
no retraction type.)*

## SDM-based resistance and circuit theory (Decision 27)

*All entries in this section were read on 2026-11-14, through a search
tool (snippets) or a fetch tool (summaries of the page), from a report
chapter, open-access papers and records, a package manual and tool
documentation. No paper was read in full. Verify each entry before it is
cited on the site. Jhala et al. (2021), Keeley et al. (2016), Qureshi et
al. (2014) (the full report) and Dutta et al. (2016) are in the section
"Tiger movement and landscape resistance (Decision 14)"; Savary et al.
(2022) is in "Path comparison (Decision 18)".*

<!-- ref: paper -->
Carroll, K.A., Hansen, A.J., Inman, R.M., Lawrence, R.L., & Hoegh, A.B.
(2020). Testing landscape resistance layers and modeling connectivity for
wolverines in the western United States. *Global Ecology and
Conservation*, 23, e01125. https://doi.org/10.1016/j.gecco.2020.e01125 ·
https://www.sciencedirect.com/science/article/pii/S2351989419308935 ·
*(Six circuit-theory maps from a resource selection function, with the
negative exponential transform at c = 0.25, 1, 4, 8, 16 and 32; c = 8 had
the best fit to wolverine dispersal on three validation metrics. Decision
27 b2: the value c = 8.)* *(Abstract and extracts through a search tool.
The first author is from a citing paper ("Carroll et al. 2020"); the full
author list, the volume and the article number were not checked.)*
*(Verified 2026-12-02: the five authors, volume 23 and the date (September
2020) from two library records; the DOI from an X-MOL record, now added;
the doi.org handle record sends it to the same ScienceDirect item
(S2351989419308935); c = 8 as the best fit from the DOAJ abstract (through
a fetch tool, a summary). The other five values of c were not seen
again.)*

<!-- ref: paper -->
Chandra, A.K., Raghavan, P., Ruzzo, W.L., Smolensky, R., & Tiwari, P.
(1996). The electrical resistance of a graph captures its commute and cover
times. *Computational Complexity*, 6(4), 312–340.
https://doi.org/10.1007/BF01270385 · *(The link between the
commute time of a random walk and the effective resistance. Decision 27
point 5, check (ii).)* *(Not read; as the help page of
`gdistance::commuteDistance` gives it.)*
*(Verified 2026-12-02: a Crossref record, seen through a search tool: the
title, the five authors, volume 6, pages 312–340, the print date December
1996 and the DOI, now added; the doi.org handle record resolves it. A
library record gives issue 4 (with the year 1997). The paper was not
read.)*

<!-- ref: software -->
Circuitscape.jl documentation: "Options and Flags" and "How Circuitscape
Works". https://docs.circuitscape.org/Circuitscape.jl/latest/options/ ·
https://docs.circuitscape.org/Circuitscape.jl/latest/usage/ · *(Pairwise
mode; a short-circuit region or a focal region is collapsed into one node;
a focal region is "burned in" only for the pairs that include it; the
option `set_focal_node_currents_to_zero` (default `False`) gives the active
focal nodes zero current in the current maps; a GeoTIFF needs ArchGDAL.
Decision 27 point 4 (the focal regions; Z1) and the reason for t1.)*
*(Through a search tool; read 2026-11-14. The version of the "latest" page
was not recorded; a v5.15 page also exists.)*
*(Verified 2026-12-02: both pages open (fetch tool, summaries). "Options
and Flags" is the main heading of the page "Inputs, Outputs and Options";
"How Circuitscape Works" is the main heading of the page "User Guide". The
options page gives the default `False`, the "burned in" rule and the need
for ArchGDAL; the user guide describes pairwise mode. The pages were built
again on 2026-11-21, show no version number and link to "Upgrading to
6.0".)*

<!-- ref: paper -->
Dickson, B.G., Albano, C.M., Anantharaman, R., Beier, P., Fargione, J.,
Graves, T.A., Gray, M.E., Hall, K.R., Lawler, J.J., Leonard, P.B.,
Littlefield, C.E., McClure, M.L., Novembre, J., Schloss, C.A., Schumaker,
N.H., Shah, V.B., & Theobald, D.M. (2019). Circuit-theory applications to
connectivity science and conservation. *Conservation Biology*, 33(2),
239–249. https://doi.org/10.1111/cobi.13230 ·
https://pmc.ncbi.nlm.nih.gov/articles/PMC6727660 · *(A review of 459
studies. Current density and effective resistance as the two most commonly
used metrics; redundancy as the ratio of the least-cost distance to the
effective resistance, with no source cited for the ratio (the review
refers to Koen et al. 2012 and Marrotte & Bowman 2017 for the topic; not
read). Decision 27 point 4.)*
*(Verified 2026-12-02: according to PubMed (PMID 30311266), the 17
authors, the title, the journal, 33(2), 239–249, the DOI and the type
"Review"; PubMed shows no retraction type. The two statements are on page
3 of the copy on circuitscape.org (through a fetch tool, a summary).
Corrected: the entry had no authors, journal or year, and its note gave
the ratio "after McRae et al. 2008"; the review cites no source for it.
The entry was "Review: Circuit-theory applications …" and is now under
the first author.)*

<!-- ref: paper -->
Fouss, F., Pirotte, A., Renders, J.-M., & Saerens, M. (2007). Random-walk
computation of similarities between nodes of a graph with application to
collaborative recommendation. *IEEE Transactions on Knowledge and Data
Engineering*, 19(3), 355–369. https://doi.org/10.1109/TKDE.2007.46 ·
*(The algorithm of
`gdistance::commuteDistance`. Decision 27 point 5, check (ii).)* *(Not
read; as the help page of `gdistance::commuteDistance` gives it.)*
*(Verified 2026-12-02: the dblp record (through a search tool): the four
authors, the title, 19(3), 355–369, and the DOI, now added; the doi.org
handle record resolves it. The paper was not read.)*

<!-- ref: software -->
Kling, M. *circuitscaper: 'Circuitscape' and 'Omniscape' Connectivity
Analysis via 'Julia'*. R package version 0.2.0.
https://doi.org/10.32614/CRAN.package.circuitscaper ·
https://brieger.esalq.usp.br/CRAN/web/packages/circuitscaper/refman/circuitscaper.html
· *(An R interface to Circuitscape.jl and Omniscape.jl; system
requirements Julia (≥ 1.9), Circuitscape.jl and Omniscape.jl; `cs_pairwise()`
takes a raster of focal nodes and a raster of short-circuit regions and
gives a matrix of effective resistances. Decision 27: the reason for t1 (a
tool outside `renv`); not used.)* *(A CRAN mirror page and the rdrr.io page
of `cs_pairwise()`, through a search tool.)*
*(Verified 2026-12-02: the CRAN index page, through a search tool (the
CRAN host refuses the fetch tool): version 0.2.0, published 2026-11-06,
author Matthew Kling, SystemRequirements Julia (>= 1.10), Circuitscape.jl
and Omniscape.jl; the four Circuitscape modes. Corrected: the entry gave
version 0.1.0 (2026-04-09), from a mirror page that was out of date. The
note above is from the pages of 0.1.0 (Julia ≥ 1.9).)*

<!-- ref: paper -->
McClure, M.L., Hansen, A.J., & Inman, R.M. (2016). Connecting models to
movements: testing connectivity model predictions against empirical
migration and dispersal data. *Landscape Ecology*, 31(7), 1419–1432.
https://doi.org/10.1007/s10980-016-0347-0 · *(Cost-distance and circuit
theory against telemetry in the Greater Yellowstone Ecosystem: circuit
theory predicted wolverine dispersal paths better; cost-distance predicted
elk migration paths only a little better than circuit theory. Decision 27
d3.)* *(The abstract, through a library record and the first page of an
author copy.)*
*(Verified 2026-12-02: the first page of the author copy on the site of
the Hansen lab and the record of the WCS library (through a search tool):
the three authors, the title, 31(7), 1419–1432 and the DOI; the abstract
agrees with the note.)*

<!-- ref: paper -->
McRae, B.H., Dickson, B.G., Keitt, T.H., & Shah, V.B. (2008). Using circuit
theory to model connectivity in ecology, evolution, and conservation.
*Ecology*, 89(10), 2712–2724. https://doi.org/10.1890/07-1861.1 · *(The
effective resistance between two nodes is the resistance of one resistor
that conducts the same current per unit voltage (R = V/I); the link of
circuits with random walks. Decision 27 point 4.)* *(The first pages,
through a search tool. The use of the ratio of the least-cost distance to
the effective resistance as a measure of redundancy is taken from
Dickson et al. (2019), which cites no source for it; this paper was not
checked for the ratio.)*
*(Verified 2026-12-02: according to PubMed (PMID 18959309), the four
authors, the title, 89(10), 2712–2724, and the DOI; PubMed shows no
retraction type. Corrected: the note said that the review (now Dickson et
al. 2019) cites this paper for the ratio; it does not.)*

<!-- ref: paper -->
Qureshi, Q., Saini, S., Basu, P., Gopal, R., Raza, R., & Jhala, Y. (2014).
"Materials and Methods". In *Connecting Tiger Populations for Long-term
Conservation* (TR2014-02). NTCA & WII, Dehradun.
https://wii.gov.in/uploads/media/software/tiger-reports/conn_tiger_materials_methods.pdf
· *(Occupancy with the logit link in PRESENCE, from 23 site covariates
(habitat, prey, disturbance), on 9,309 grids of 10 × 10 km; the cost
surface as 1 − Ψ; least-cost paths with PATHMATRIX, buffered by 1.5 km;
Circuitscape (McRae & Shah 2009); the core areas of the tiger reserves as
sources. The chapter does not state the scaling of the cost, the values for
non-forest, the cell size or the Circuitscape mode, and it describes no
validation of the corridors. Decision 27, "Aim" and "Reason".)* *(Through a
fetch tool (a summary); the page numbers were not recorded.)*
*(Verified 2026-12-02: the PDF opens (fetch tool, a summary). The chapter
states each fact of the note (its text extraction gives "Y" for Ψ). It
states none of the five items that the note lists as absent; the
least-cost paths were laid over Google Earth images, with no other check.
The facts are on about pages 10–12; the exact pages were not seen.)*

<!-- ref: paper -->
USDA Forest Service, Treesearch record 60335 (a puma connectivity study).
https://research.fs.usda.gov/download/treesearch/60335.pdf · *(Three
transforms of habitat suitability to resistance: a negative linear one and
the function R = 100 − 99 × ((1 − exp(−c × h)) / (1 − exp(−c))), "provided
by Keeley et al. (2016)", with c = 4 and c = 8. Decision 27 b2: the
form.)* *(A search snippet only; the title, the authors and the year were
not recorded.)*
*(Not verified, 2026-12-02: the record page refuses fetch tools (a robots
rule), and four searches did not find the record. The title, the authors
and the year are still not known. Decision 27 b3 cites this record with
Wright et al. (2021), which gives the same form (verified). Not to be
cited on the site until it is verified.)*

<!-- ref: software -->
van Etten, J. *gdistance: Distances and Routes on Geographical Grids*. R
package version 1.6.5. https://cran.r-project.org/package=gdistance ·
*(`commuteDistance()`: the expected random-walk commute time between
points of a `TransitionLayer`; the manual gives it as the resistance
distance between the nodes times the volume of the graph (the sum of the
conductance weights of all the edges); point coordinates only. Decision 27 point 5, check (ii), and the reason that
`gdistance` is not the engine (t3).)* *(The CRAN reference manual and a
help page, through a search tool. The project uses 1.6.5, as `renv.lock`.)*
*(2026-11-14, task 17.4: the source of version 1.6.4 (GitHub) was read:
`commuteDistance()` multiplies the effective resistance by
`sum(transitionMatrix(x))`, and it grounds the last cell of the grid, so
that cell cannot be a point node. The chat's test used 1.6.4 from GitHub
(CRAN is not open from the chat's workspace).)*
*(Verified 2026-12-02: the CRAN index pages and reference manual, through
search snippets of CRAN and its mirrors: version 1.6.5, published
2025-09-27, is still the current version; authors Jacob van Etten [aut],
Kauê de Sousa [ctb] and Andrew Marx [cre, ctb]; DOI
10.32614/CRAN.package.gdistance. The help text of `commuteDistance()` was
not read again.)*

<!-- ref: paper -->
Wright, P.G.R., Bellamy, C., Hamilton, P.B., Schofield, H., Finch, D., &
Mathews, F. (2021). Characterising the relationship between suitable
habitat and gene flow for *Myotis bechsteinii* and *Eptesicus serotinus*
in Britain. *Landscape Ecology*, 36(12), 3419–3428.
https://doi.org/10.1007/s10980-021-01317-4
· *(The negative exponential transform R = 100 − 99 × (1 − exp(−c × H)) /
(1 − exp(−c)) with c = 1, 2, 4, 8, 16 and 32, after Trainor et al. (2013),
Mateo-Sánchez et al. (2015) and Keeley et al. (2016); the negative linear
transforms fit the genetic data worst for both species. Decision 27 b2.)*
*(Through a fetch tool; the formula text was garbled in the extraction and
is a reconstruction; the volume and the pages were not checked.)*
*(Verified 2026-12-02: the volume and the pages from the record of the
University of Sussex repository (through a search tool), now added; the
formula and the six values of c from the publisher page (through a fetch
tool), so the reconstruction above is correct; "The negative linear
transformations had the poorest fit" (the author copy on the site of the
Vincent Wildlife Trust, with Table 2).)*
*(rc1, 2026-12-03: Crossref gives the issue 12, now added.)*

<!-- ref: paper -->
Yumnam, B., Jhala, Y.V., Qureshi, Q., Maldonado, J.E., Gopal, R., Saini,
S., Srinivas, Y., & Fleischer, R.C. (2014). Prioritizing tiger conservation
through landscape genetics and habitat linkages. *PLoS ONE*, 9(11),
e111207. https://doi.org/10.1371/journal.pone.0111207 · *(Central India:
the cost surface as 1 − Ψ from occupancy on 10 × 10 km grids; non-forest
cells permeable at higher costs (values in Methods S2, not read);
PATHMATRIX and CIRCUITSCAPE; the core areas of the tiger reserves as
sources; the genetic distances (FST) were better explained by the modelled
linkage costs (r > 0.5, p < 0.05) than by straight-line distance. Decision
27, "Reason".)* *(Through a fetch tool (a summary of the first part of the
PMC page) and the repository abstract.)*
*(Verified 2026-12-02: the same paper as the entry in the section "Tiger
ranging and connectivity (Decision 11)", verified on 2026-12-01 from the
record of PubMed Central (the eight authors, the title, 9(11), e111207,
the DOI). The statements of this note were not checked again.)*

## Story site (Decision 28) and the open items of Week 18

*All entries in this section were read on 2026-11-21, through a search
tool (snippets) or a fetch tool (summaries of the page). No entry was read
in full. Verify each entry before it is cited on the site.*

<!-- ref: forum -->
Posit Community forum (2024). "Can I change the Quarto working directory in
one line?"
https://forum.posit.co/t/can-change-the-quarto-working-directory-in-one-line/188311
· *(A user reports that an image path `../image.png` does not work in a
Quarto project. Decision 28 c1, a fact for the fork.)* *(Through a search
tool (a snippet). Users, not staff; the year is not checked. Not to be
cited on the site.)*
*(Verified 2026-12-02: the thread opens (fetch tool, a summary): the first
post is of 18 June 2024 and reports that `../image.png` does not work in a
Quarto project; the page marks no poster as staff. Corrected: the title
lacked the word "I".)*

<!-- ref: software -->
Quarto documentation. "Includes".
https://quarto.org/docs/authoring/includes.html · *(The `include`
shortcode is the same as a copy of the text of the file into the page; it
must be alone on its line, with empty lines around it; an included file
has an underscore prefix, so that `quarto render` ignores it. Decision 28
point 6.)* *(Through a fetch tool (a summary).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary) and states
the three points of the note.)*

<!-- ref: software -->
Quarto documentation. "Publishing — GitHub Pages".
https://quarto.org/docs/publishing/github-pages.html · *(With `freeze:
auto` the code runs only on the local machine; the `_freeze` directory
"should be checked in to version control"; by default `quarto publish`
renders the project again before it publishes it (`render: false` stops
this); a `path` input for a project in a subdirectory. Decision 28 c1 and
d1.)* *(Through a fetch tool (a summary).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary) and states
the four points of the note.)*

<!-- ref: software -->
Quarto documentation. "Variables".
https://quarto.org/docs/authoring/variables.html · *(A `_variables.yml`
file next to `_quarto.yml`; `{{< var email.info >}}` reads a nested key.
The page does not name website projects. Decision 28 n2.)* *(Through a
fetch tool (a summary).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary) and states
the two points of the note; it names only a "Quarto project".)*

<!-- ref: software -->
Quarto documentation. "Website Tools", section "Site Resources".
https://quarto.org/docs/websites/website-tools.html · *(Quarto copies
each file that a page references into the output directory; the option
`resources` for a file that auto-detection does not find. The section
says nothing about a file outside the project directory. Decision 28
c1.)* *(Through a fetch tool (a summary).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary) and states
the two points of the note; its only words on a place are "within the
project directory", in the example of `resources`.)*

<!-- ref: software -->
readr NEWS, version 2.2.0 (2026-02-19).
https://cloud.r-project.org/web/packages/readr/news/news.html ·
https://tidyverse.r-universe.dev/readr/NEWS.txt · *(`read_csv()` and the
other read functions give a deprecation warning when literal data is not
in `I()` (#1611). Task 18.1 (b) and 18.2.)* *(Through a search tool
(snippets).)*
*(Verified 2026-12-02: the NEWS file on r-universe (fetch tool, a
summary): version 2.2.0 of 2026-02-19 and the statement with #1611; a
development version 2.2.0.9000 has no date. The CRAN copy was not opened
(the CRAN host refuses the fetch tool).)*

<!-- ref: software -->
quarto-dev/quarto-actions. "setup" action, README.
https://github.com/quarto-dev/quarto-actions/blob/main/setup/README.md ·
*(With no `version` input, the action installs the latest released
Quarto; the input `version:` under `with:` pins a version. Task 18.6 v1:
`publish.yml` pins 1.10.18.)* *(Through a fetch tool (a summary); read on
2026-11-21.)*
*(Verified 2026-12-02: the README opens (fetch tool, a summary): with no
`version` input the action uses the latest released Quarto; `version:`
under `with:` installs a given version.)*

## Published layers (Decision 29)

*All entries in this section were read on 2026-11-26, through a fetch tool
(a summary of the page) or a search tool (snippets). No entry was read in
full. Verify each entry before it is cited on the site.*

<!-- ref: software -->
RStudio (Posit). leaflet for R, article "projections" ("Working with
projections in Leaflet").
https://rstudio.github.io/leaflet/articles/projections.html · *(Leaflet
"expects all point, line, and shape data to be specified in latitude and
longitude using WGS 84", and shows the data in EPSG:3857. Decision 29,
facts.)* *(Through a fetch tool (a summary). The title of the page is not
recorded.)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary); its title
is "Working with projections in Leaflet", now added; the quoted words and
EPSG:3857 as the default are on the page.)*

<!-- ref: software -->
RStudio (Posit). leaflet for R, article "raster" ("Raster Images").
https://rstudio.github.io/leaflet/articles/raster.html ·
*(`addRasterImage()` projects the raster to EPSG:3857 and encodes each
cell to an RGBA colour, to produce a PNG image; it stops when the PNG is
larger than `maxBytes`, 4 MB by default. Decision 29 Sf1.)* *(Through a
fetch tool (a summary).)*
*(Verified 2026-12-02: the page "Raster Images" opens (fetch tool, a
summary) and states each point of the note, with the error when the PNG
is larger than `maxBytes`.)*

<!-- ref: software -->
htmlwidgets, source file `R/htmlwidgets.R`, version 1.3 (Debian source
mirror).
https://sources.debian.org/src/r-cran-htmlwidgets/1.3%2Bdfsg-1/R/htmlwidgets.R
· *(`widget_data()` "Generates a <script type="application/json"> tag with
the JSON-encoded data". Decision 29, facts.)* *(Through a search tool (a
snippet). An old version; the current source is not checked.)*
*(Verified 2026-12-02: the Debian page now shows only a browser check (no
source text). The current source on GitHub (master,
https://raw.githubusercontent.com/ramnathv/htmlwidgets/master/R/htmlwidgets.R,
fetch tool) has the same comment above `widget_data()`, which writes the
tag with `tags$script(type = "application/json", ...)`.)*

<!-- ref: software -->
htmlwidgets, vignette "HTML Widgets: Advanced Topics" (CRAN).
https://cran.r-project.org/web/packages/htmlwidgets/vignettes/develop_advanced.html
· *(The data of a widget goes to JSON through `htmlwidgets:::toJSON()`, a
wrapper of `jsonlite::toJSON()`; the serializer in the text has `digits =
getOption("shiny.json.digits", 16)` and `use_signif = TRUE`. Decision 29,
facts.)* *(Through a search tool (snippets of CRAN mirrors). The title is
not checked.)*
*(Verified 2026-12-02: the title "HTML Widgets: Advanced Topics" and the
words on `htmlwidgets:::toJSON()` and `jsonlite::toJSON()` are in the
source of the vignette (GitHub, master; fetch tool). The source prints the
serializer only when the vignette is built; the defaults `digits =
getOption("shiny.json.digits", 16)` and `use_signif = TRUE` are in
`toJSON2()` in `R/utils.R` (GitHub, master; fetch tool). The CRAN copy was
not opened (the CRAN host refuses the fetch tool).)*

<!-- ref: software -->
MariaDB documentation. "ST_Simplify".
https://mariadb.com/docs/server/reference/sql-statements/geometry-constructors/miscellaneous-gis-functions/st_simplify
· *(The Douglas–Peucker algorithm returns "a geometry that is similar to g
but uses only a subset of points". Decision 29 P3.)* *(Through a search
tool (a snippet). A database manual, not the GEOS documentation that
`sf::st_simplify()` uses; the property is one of the algorithm.)*
*(Verified 2026-12-02: the page "ST_Simplify" opens (fetch tool, a
summary); it names the Douglas–Peucker algorithm and has the quoted
words.)*

<!-- ref: forum -->
Stack Overflow answer (an offline mirror).
https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/a/34575951 · *(An
example of the element `<script type="application/json"
data-for="htmlwidget-…">` in a file of `saveWidget()`. Decision 29,
facts.)* *(Through a search tool (a snippet). Users, not staff. Not to be
cited on the site.)*
*(Verified 2026-12-02: the mirror page opens (fetch tool, a summary): the
answer shows such an element (`data-for="htmlwidget-2956"`) in a file of
`saveWidget()` with `selfcontained = FALSE`. The question title is not on
the page that was read.)*

## Maps and chart (task 19.2)

*All entries in this section were read on 2026-11-26, through a fetch tool
(a summary of the page) or a search tool (snippets). No entry was read in
full. Verify each entry before it is cited on the site.*

<!-- ref: software -->
leaflet-extras. `leaflet-providers.js` (GitHub, branch master).
https://github.com/leaflet-extras/leaflet-providers/blob/master/leaflet-providers.js
· *(The Esri tile address
`https://server.arcgisonline.com/ArcGIS/rest/services/{variant}/MapServer/tile/{z}/{y}/{x}`;
the credit "Tiles © Esri"; `WorldGrayCanvas` = `Canvas/World_Light_Gray_Base`,
maximum zoom 16, credit "Esri, DeLorme, NAVTEQ"; `WorldTerrain` and
`WorldShadedRelief`, maximum zoom 13. Choices bm1 and zm1 of task 19.2.)*
*(Through a fetch tool (a summary). The master branch, not the version in
the R package `leaflet.providers` of the project.)*
*(Verified 2026-12-02: the file opens (fetch tool, a summary): the
address, the credit and the three variants with their paths, maximum
zooms and credits are as in the note.)*

<!-- ref: software -->
OpenStreetMap Wiki. "Zoom levels".
https://wiki.openstreetmap.org/wiki/Zoom_levels · *(Metres per pixel at
the equator for 256 px tiles, for example 611.496 at zoom 8, 305.748 at
zoom 9 and 152.874 at zoom 10; multiply by the cosine of the latitude.
Choice zm1 of task 19.2.)* *(Through a fetch tool (a summary). A wiki
page.)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary): the three
values and the cosine rule are as in the note.)*

<!-- ref: software -->
CRAN. Package `ggiraph` (index pages of CRAN mirrors; r-universe API).
https://ftp.fau.de/cran/web/packages/ggiraph/index.html ·
https://cran.dcc.uchile.cl/web/packages/ggiraph/index.html ·
https://cran.r-universe.dev/api/packages/ggiraph · *(Version 0.9.6, with
Windows binaries; imports `ggplot2` (≥ 4.0.0), `gdtools`, `htmlwidgets`
(≥ 1.5), `systemfonts` (≥ 1.3.1) and others; `NeedsCompilation: yes`.
Choices ch1 and ts1 of task 19.2.)* *(Through a search tool (snippets).
The minimum version of `gdtools` differs between the mirror page (0.4.4)
and r-universe (0.5.0); not checked.)*
*(2026-11-26, the run of task 19.3: the project machine installed
`ggiraph` 0.9.7 from CRAN, with `gdtools` 0.6.0 and `systemfonts` 1.3.4
(`renv.lock`), not 0.9.6.)*
*(Verified 2026-12-02: the r-universe API (fetch tool): CRAN now has
version 0.9.8 (2026-12-01), `NeedsCompilation: yes`, and it imports
`ggplot2` (≥ 4.0.0), `gdtools` (≥ 0.5.0), `htmlwidgets` (≥ 1.5) and
`systemfonts` (≥ 1.3.1). The value 0.4.4 of the mirror page was not seen
again. The `gdtools` 0.6.0 of the project is above both values.)*

<!-- ref: software -->
r-pkg.org. "Make 'ggplot2' Graphics Interactive" (the README of
`ggiraph`). https://r-pkg.org/pkg/ggiraph · *(`ggiraph` is an htmlwidget
and a `ggplot2` extension; it exports the graphics as SVG documents.
Choice ch1 of task 19.2.)* *(Through a search tool (a snippet).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary): the README
calls `ggiraph` an htmlwidget and a `ggplot2` extension that exports the
graphics as SVG documents. The page now shows version 0.9.8.)*

<!-- ref: paper -->
Sievert, C. (2020). *Interactive web-based data visualization with R,
plotly, and shiny*. Chapman and Hall/CRC. Chapter 10, "Saving and
embedding HTML" (the online book).
https://plotly-book.netlify.app/saving ·
https://www.taylorfrancis.com/chapters/mono/10.1201/9780429447273-12/saving-embedding-html-carson-sievert
· *(A self-contained file of a simple `plotly` chart: 3.495 MB, and 1.068
MB with `partial_bundle()`; with many self-contained widgets in frames the
browser parses the same libraries again. Choices mt1 and ch1 of task
19.2.)* *(Through a search tool (snippets). The year and the edition are
not recorded.)*
*(Verified 2026-12-02: the online chapter opens (fetch tool, a summary):
chapter 10, the two sizes and the repeated parsing of the same libraries
are as in the note. The year (2020), the publisher (Chapman and Hall/CRC)
and the ISBN 9781138331457 are from the publisher page and the CRAN
citation of `plotly` (through a search tool), now added.)*

<!-- ref: software -->
htmlwidgets NEWS (CRAN).
https://cran.r-project.org/web/packages/htmlwidgets/news/news.html ·
*(`saveWidget(selfcontained=TRUE)` uses the `rmarkdown` package to find
and call pandoc. Choices mt1 and rv1 of task 19.2.)* *(Through a search
tool (a snippet). The version of this NEWS item is not recorded.)*
*(Verified 2026-12-02: the NEWS file on GitHub (master; fetch tool): the
item is in version 1.6.0. The development version moves `rmarkdown` to
Suggests; it is needed only for `saveWidget(selfcontained = TRUE)`. The
CRAN copy was not opened (the CRAN host refuses the fetch tool).)*

## Maps of `fig_03`–`fig_08` (task 20.1)

*Read on 2026-11-28. The `leaflet` files were read in full from a clone of
the tag v2.2.3; the other entries through a search tool (snippets). Verify
each entry before it is cited on the site.*

<!-- ref: software -->
Posit (RStudio). `leaflet` for R, version 2.2.3 (GitHub, the tag v2.2.3).
https://github.com/rstudio/leaflet/tree/v2.2.3 · *(`R/layers.R`:
`addCircleMarkers()` calls `invokeMethod()` with `pts$lat` and `pts$lng`
as two plain arguments; `addPolylines()` and `addPolygons()` write the
shapes of `derivePolygons()`. `javascript/src/methods.js`: with
`highlightOptions(bringToFront = TRUE)` a feature comes to the front on
mouse-over, and on mouse-out only `sendToBack` moves it; `addLegend()`
writes each colour as the CSS `background` of an `<i>` element.
`R/mapPane.R`: `addMapPane()` writes the call `createMapPane`. Choices
kp1, pn1 and lg2 of task 20.1.)* *(The files in full, from a clone of the
tag. The project uses `leaflet` 2.2.3.)*
*(Verified 2026-12-02: `javascript/src/methods.js` at the tag v2.2.3
(GitHub, fetch tool, a summary): the code for mouse-over and mouse-out is
as in the note. The `<i>` element with a CSS background is for a legend
of classes; a numeric legend is a gradient on a `<span>`. `R/layers.R` and
`R/mapPane.R` were not read again.)*

<!-- ref: software -->
Leaflet. "Leaflet API reference" (Leaflet 1.9.4).
https://leafletjs.com/reference-1.9.4.html · *(The map option `preferCanvas`:
the paths on a Canvas renderer; by default all paths on an SVG renderer.
No speed figure. Choice rn1 of task 20.1.)* *(Through a search tool (a
snippet). The Leaflet version inside `leaflet` 2.2.3 is not recorded
here.)*
*(Verified 2026-12-02: the page of version 1.9.4 (fetch tool, a summary):
`preferCanvas`, Boolean, default `false`; by default all paths are on an
SVG renderer; no speed figure. Corrected: the address without a version
now shows the reference of the prerelease Leaflet 2.0.0-beta.5, which has
the option `renderer` and not `preferCanvas` in the part that was read;
the address is now the page of version 1.9.4.)*

<!-- ref: forum -->
Posit Community. "Quarto: Adding `include-in-header` for _quarto.yml to
Populate Script on All Website Pages".
https://forum.posit.co/t/quarto-adding-include-in-header-for-quarto-yml-to-populate-script-on-all-website-pages/171755
· *(`include-in-header` in `_quarto.yml`, with `text:`, is merged with the
options of each document of the project. Choice fh1 of task 20.1.)*
*(Through a search tool (a snippet). A forum answer; not to be cited on
the site. The render of task 20.2 checks it.)*
*(Verified 2026-12-02: the thread opens (fetch tool, a summary): first
post of 15 August 2023; a reply says that the option in `_quarto.yml`
should be merged with the options of each document, and the user who
asked confirms that it works. No answer is marked as the solution, and the
page marks no poster as staff.)*

## The checks across the map files and the layout (tasks 20.5–20.6)

*Read on 2026-11-29 through a search tool (snippets). Verify each entry
before it is cited on the site.*

<!-- ref: software -->
GitHub Docs. "GitHub Pages limits".
https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits
· *(A published GitHub Pages site may be no larger than 1 GB; a source
repository has a recommended limit of 1 GB; a soft bandwidth limit of 100
GB per month; a deployment times out after 10 minutes. Choice pz1 of task
20.5: `SITE_QA_MAX_SITE_BYTES`.)* *(Through a search tool (snippets of the
page).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary) and gives
the four limits of the note.)*

<!-- ref: forum -->
Hugo Discourse. "Serve SVGZ images with hugo server" (a thread, January
2023). https://discourse.gohugo.io/t/serve-svgz-images-with-hugo-server-ignore-browser-support-is-not-there-yet-1-2023/42266
· *(The response headers of a GitHub Pages server in the thread show
`content-encoding: gzip` for a text file. The reason that check m of task
20.5 gives a gzip size as an estimate of the download.)* *(Through a
search tool (a snippet). A forum thread; not to be cited on the site. The
chat did not read the headers of the live site of this project.)*
*(Verified 2026-12-02: the thread opens (fetch tool, a summary); title
"Serve SVGZ images with hugo server (IGNORE, browser support is not there
yet 1/2023)", first post of 5 January 2023. The two blocks of GitHub Pages
headers have `content-encoding: gzip`; the files are SVG images
(`image/svg+xml`, a text format).)*

<!-- ref: dup -->
The option `grid: body-width` of Quarto (ly1 of task 20.6): no page read.
Its effect was measured in the chat's render with Quarto 1.10.18.
*(Verified 2026-12-02: the Quarto page "Page Layout" (in the section
"Process choices of Week 21") gives the option `grid` with `body-width`
under `format: html:`, default 800px.)*

## Process choices of Week 21 (task 21.1)

*Read on 2026-12-01 through a search tool (snippets). Verify each entry
before it is cited on the site.*

<!-- ref: software -->
Quarto documentation. "Page Layout", section "Grid Customization".
https://quarto.org/docs/output-formats/page-layout.html · *(The default
widths of the grid: `sidebar-width` 250px, `body-width` 800px,
`margin-width` 250px. Choice tc1 of task 21.1, not chosen.)* *(Through a
search tool (a snippet).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary): the table
of default widths gives the three values of the note, and `gutter-width`
1.5em.)*

<!-- ref: software -->
Quarto documentation. "HTML Options".
https://quarto.org/docs/reference/formats/html · *(`page-layout` (article,
full or custom) and `grid` are options of the HTML format of a document.
Choice tc1 of task 21.1, not chosen.)* *(Through a search tool (a
snippet).)*
*(Verified 2026-12-02: the page "HTML Options" opens (fetch tool, a
summary): `page-layout` with the values `article`, `full` and `custom`,
and `grid`, "Properties of the grid system".)*

<!-- ref: software -->
W3C. "Understanding SC 1.4.8: Visual Presentation (Level AAA)", WCAG 2.2.
https://www.w3.org/WAI/WCAG22/Understanding/visual-presentation · *(For
the visual presentation of blocks of text, a mechanism is available so
that the width is no more than 80 characters or glyphs (40 if CJK).
Technique C20, https://www.w3.org/WAI/WCAG21/Techniques/css/C20, does not
ask for a limit of the line length in the default view; it asks for
relative widths, so that a reader can get lines of 80 characters or
fewer. Choice tc2 of task 21.1.)* *(Through a search tool (snippets).)*
*(Verified 2026-12-02: the page opens (fetch tool, a summary); its full
title is "Understanding Success Criterion 1.4.8: Visual Presentation", and
the heading gives Level AAA. The page of technique C20 (fetch tool) says
that it does not require a limit of the line width by CSS.)*

## Tiger movement and landscape resistance (Decision 14)

<!-- ref: paper -->
Dutta, S., & Krishnamurthy, R. (2024). Multiphasic movement and step-selection
patterns of dispersed tigers in the central Indian landscape. *PLOS ONE*,
19(10), e0309517. https://doi.org/10.1371/journal.pone.0309517 · *(Five
dispersers with VHF/GPS collars: avoided the human-dominated landscape,
stayed mostly in forest, moved faster through non-forest. Decision 14: tree
cover, cropland, built-up.)*
*(Verified 2026-12-03: according to PubMed (PMID 39441854), the two
authors, the title, 19(10), e0309517, and the DOI; the abstract gives five
dispersers with VHF/GPS collars (the note said GPS), the avoidance of the
human-dominated landscape, the use of forest and the faster movement in
non-forest areas. PubMed shows no retraction type.)*

<!-- ref: paper -->
Dutta, T., Sharma, S., McRae, B.H., Roy, P.S., & DeFries, R. (2016). Connecting
the dots: mapping habitat connectivity for tigers in central India. *Regional
Environmental Change*, 16(Suppl. 1), 53–67.
https://doi.org/10.1007/s10113-015-0877-z · *(Connectivity between 16 central-
Indian PAs from land cover, human population density and transport networks.
Context for Stage 2; not used for a specific value.)*
*(Verified 2026-12-03: the publisher page (fetch tool, a summary): the
five authors in this order, the title, volume 16, Supplement 1, pages
53–67, the 16 protected areas and the three data sources; online in
October 2015 (a library record). Corrected: the entry gave the issue 1;
it is Supplement 1.)*

<!-- ref: paper -->
Jhala, Y., Gopal, R., Mathur, V., Ghosh, P., Negi, H.S., Narain, S., Yadav,
S.P., Malik, A., Garawad, R., & Qureshi, Q. (2021). Recovery of tigers in
India: critical introspection and potential lessons. *People and Nature*,
3(2), 281–293. https://doi.org/10.1002/pan3.10177 · *(National method:
resistance = 1 − Ψ, corridors by circuit theory. Decision 14: why class
values now, and the post-Stage-3 check.)* *(2026-11-14, Decision 27: the
author list, the volume, the issue and the pages from two library records.
Section 4.1, read through a fetch tool: the habitat resistance to tiger
movement was estimated as 1 − Ψ; Ψ came from replicate ground surveys,
modelled with habitat, prey and human-footprint covariates; the corridors
between the tiger reserves were modelled by circuit theory in Circuitscape
(the paper cites McRae et al. 2013). The paper itself gives no grain and no
scaling.)*
*(Verified 2026-12-03: the ten authors, 3(2), 281–293 and the DOI from a
library record and the DOAJ record (through a search tool); the note of
2026-11-14 is not changed.)*

<!-- ref: paper -->
Keeley, A.T.H., Beier, P., & Gagnon, J.W. (2016). Estimating landscape resistance
from habitat suitability: effects of data source and nonlinearities.
*Landscape Ecology*, 31(9), 2151–2162. https://doi.org/10.1007/s10980-016-0387-5
· *(Recommends a negative exponential transform for long-distance movers.
Decision 14: scale; the transform for the post-Stage-3 check.)* *(2026-11-14,
Decision 27 b2: the abstract only. The function R = 100 − 99 × (1 −
exp(−c × h)) / (1 − exp(−c)), with h from 0 to 1, is the form that citing
studies give for this paper (see "SDM-based resistance and circuit theory
(Decision 27)"). The c values that the paper tested, and the one that it
found best, were not read.)*
*(Verified 2026-12-03: the three authors, 31(9), 2151–2162 and the DOI
from two publication records (through a search tool); the abstract says
that a negative exponential function described the relation best for
desert bighorn sheep. The c values of the paper are still not read.)*

<!-- ref: paper -->
Krishnamurthy, R., Cushman, S.A., Sarkar, M.S., Malviya, M., Naveen, M.,
Johnson, J.A., & Sen, S. (2016). Multi-scale prediction of landscape resistance
for tiger dispersal in central India. *Landscape Ecology*, 31(6), 1355–1368.
https://doi.org/10.1007/s10980-016-0363-0 · *(Six GPS dispersal paths: forest on
rugged ridges preferred at broad scale; agriculture–village matrix avoided at
fine scale. Decision 14: tree cover, cropland.)*
*(Verified 2026-12-03: the publisher page (fetch tool, a summary): the
seven authors in this order, 31(6), 1355–1368; six dispersal paths;
forest on rugged ridges at the broad scale and the avoidance of the
agriculture–village matrix at the fine scale.)*

<!-- ref: paper -->
Qureshi, Q., Saini, S., Basu, P., Gopal, R., Raza, R., & Jhala, Y. (2014).
*Connecting Tiger Populations for Long-term Conservation* (TR2014-02). National
Tiger Conservation Authority & Wildlife Institute of India, Dehradun. · *(The
national corridor delineation; source of the NTCA corridor polygons' method.
Decision 14: the post-Stage-3 check.)*
*(Verified 2026-12-03: the citation in the preface of the report (WII
site, through a search tool) gives the six authors, the year, the title,
NTCA & WII, Dehradun, and TR2014-02. The method of the NTCA corridor
polygons was not checked here.)*

<!-- ref: paper -->
Thatte, P., Joshi, A., Vaidyanathan, S., Landguth, E., & Ramakrishnan, U. (2018).
Maintaining tiger connectivity and minimizing extinction into the next century:
insights from landscape genetics and spatially-explicit simulations.
*Biological Conservation*, 218, 181–191.
https://doi.org/10.1016/j.biocon.2017.12.022 · *(Genetics-inferred resistance:
dense settlements and high-traffic roads highest; degraded forest and
plantations negligible; agriculture–village matrix low. Decision 14: shrubland,
cropland, built-up, the gHM multiplier.)*
*(Verified 2026-12-03: the five authors, 218, 181–191 and the DOI from
two library records; the three statements of the note are in section 4.1
of the paper (a copy on conservewildcats.org, fetch tool). Section 3.2
adds that roads with low and moderate traffic offer negligible
resistance.)*

## Roads (Decision 15)

<!-- ref: paper -->
Habib, B., Saxena, A., Jhala, Y.V., & Rajvanshi, A. (2020). *Monitoring of
animal underpasses on National Highway 44 (earlier 7) passing through Pench
Tiger Reserve, Maharashtra, India* (Technical Report No.
2020/09). Wildlife Institute of India, Dehradun (funded by the National
Tiger Conservation Authority). https://ntca.gov.in/assets/uploads/Reports/WII/NH%207%20Underpass%20Monitoring%20Report%202020.pdf
· *(Nine crossing structures on a 16.1 km section of NH-44 monitored by camera
trap. Decision 15: crossing structures as a limitation.)* *(Author list after
the third name not verified — complete from the report.)*
*(Verified 2026-12-03: the report (fetch tool, a summary): its citation
line gives four authors (the fourth, Rajvanshi, A., now added) and
Technical Report No. 2020/09; the report names no publisher, it gives the
contacts of WII, and NTCA funded the project; nine structures (four minor
bridges and five underpasses) on 16.1 km of NH-44, with camera traps. The
WII repository record gives 18 species of wild animals for March–December
2019.)*

<!-- ref: news -->
Kedlaya, G. (2022, July 25). Monitoring crossing structures in tiger
reserves offers insights into species movement, behaviour. *Mongabay-India*.
https://india.mongabay.com/2022/07/monitoring-crossing-structures-in-tiger-reserves-offers-insights-into-species-movement-behaviour/
· *(News report: 21 mammal species incl. tigers used the NH-44 structures; an
RTI record of 26 tiger deaths on roads and railways, Jan 2010–Jan 2021.
Grey literature; context only.)*
*(Verified 2026-12-03: the AMP page of the article opens (fetch tool, a
summary): byline Gana Kedlaya (the page metadata names Aditi Tandon), 25
July 2022; 21 mammal species, tigers among them; the RTI record of 26
tiger deaths in road and rail accidents, January 2010 to January 2021. The
author and the day are added, and the entry starts with the author, as the
other news items.)*

<!-- ref: software -->
OpenStreetMap Wiki. *India/Tags/Highway* and *Talk:Tagging Roads in India*.
https://wiki.openstreetmap.org/wiki/India/Tags/Highway ·
https://wiki.openstreetmap.org/wiki/Talk:Tagging_Roads_in_India · *(National
highways tagged `trunk`; Indian road classification not uniform across
authorities. Decision 15: OSM class as an approximate traffic proxy.)*
*(Verified 2026-12-03: both pages open (fetch tool, summaries). The first
gives `highway=trunk` for National Highways (and `highway=primary` for
State Highways); the talk page says that India has no strict, uniform
road classification, because many authorities maintain the roads.)*

<!-- ref: paper -->
Saxena, A., & Habib, B. (2022). Safe passage or hunting ground? A test of the
prey-trap hypothesis at wildlife crossing structures on NH 44, Pench Tiger
Reserve, Maharashtra, India. *Diversity*, 14(5), 312.
https://doi.org/10.3390/d14050312 · *(Crossing-structure use by predators and
prey on NH-44. Decision 15: crossing structures as a limitation.)*
*(Verified 2026-12-03: the publisher page and the DOAJ record (fetch and
search tools): the two authors, the title, 14(5), 312 and the DOI; nine
crossing structures; the abstract finds that the structures do not act as
prey traps now.)*

## Policy (Decision 11)

<!-- ref: paper -->
Ministry of Environment and Forests. (2002). *Wildlife Conservation Strategy
2002*. Government of India, New Delhi.
https://moef.gov.in/uploads/2018/03/WILDLIFE%20CONSERVATION%20STRATEGY%202002.pdf
· *(Recommends that lands within 10 km of the boundaries of National Parks
and Sanctuaries are notified as eco-fragile zones.)*
*(Verified 2026-12-03: the copy on the site of the Ministry (through a
search tool) and Lok Sabha answers of 2002 and 2008: the Indian Board for
Wildlife adopted the strategy on 21 January 2002; point 9 asks that lands
within 10 km of the boundaries of National Parks and Sanctuaries are
notified as eco-fragile zones under the Environment (Protection) Act. The
note now uses the word of the text ("eco-fragile"); the address is
added.)*

<!-- ref: paper -->
Ministry of Environment and Forests (Wildlife Division). (2011, February 9).
*Guidelines for Declaration of Eco-Sensitive Zones around National Parks and
Wildlife Sanctuaries*. Government of India, New Delhi. Office
Memorandum F. No. 1-9/2007 WL-I (pt).
https://indiaenvironmentportal.org.in/reports-and-documents/guidelines-for-declaration-of-eco-senstive-zones-around-national-parks-and-wildlife-sanctuaries
· *(ESZ width "could go
up to 10 kms" as a general principle; connectivity areas are included. Decision
11: buffer width.)*
*(Verified 2026-12-03: an affidavit to the National Green Tribunal quotes
clauses 3 and 4 of the guidelines of 9 February 2011 (F. No. 1-9/2007
WL-I (pt)): as a general principle the width could go up to 10 km, and
corridors and connectivity areas beyond 10 km are to be included; news
reports of February 2011 and a Lok Sabha answer agree. The guidelines
were not read from a Ministry page. The reference number and the address
of a copy are added.)*

## Forest and environment

<!-- ref: paper -->
Forest Survey of India. (2022). *India State of Forest Report 2021*, Chapter 4:
"Assessment of Forest Cover in Tiger Reserves and Lion Conservation Areas in
India". Ministry of Environment, Forest and Climate Change, Government of India.
*(Verified 2026-12-03: the list of the 13 chapters of the report (a
library page of PARI, through a search tool): Chapter 4 is "Assessment of
Forest Cover in Tiger Reserves and Lion Conservation Areas in India"; the
chapter title is added. A press release of the Ministry (January 2022)
names the assessment of forest cover in tiger reserves. The chapter was
read for the area cross-check (`methodology.md`, 52 reserves); it was not
read again.)*

<!-- ref: data -->
Zanaga, D., et al. (2022). *ESA WorldCover 10 m 2021 v200*.
https://doi.org/10.5281/zenodo.7254221
*(Verified 2026-12-03: the Zenodo record (fetch tool, a summary; the DOI
resolves to it): title "ESA WorldCover 10 m 2021 v200", 16 creators with
Zanaga, D. first, 28 October 2022, version v200, CC BY 4.0.)*

<!-- ref: paper -->
Theobald, D.M., Oakleaf, J.R., Moncrieff, G., Voigt, M., Kiesecker, J., &
Kennedy, C.M. (2025). Global extent and change in human modification of
terrestrial ecosystems from 1990 to 2022. *Scientific Data*, 12, 606.
https://doi.org/10.1038/s41597-025-04892-2 · Data: 2022 static all-threats
layer, https://doi.org/10.5281/zenodo.14502573 · *(Its transportation class
includes roads and railways. Decision 15: double counting with the road
barrier; railways covered through gHM.)*
*(Verified 2026-12-03: according to PubMed (PMID 40210896), the six
authors, the title, 12(1), 606, and the DOI; PubMed shows no retraction
type. The full text (PubMed Central) gives the threat "Roads & railways"
(4.1) in the transportation class, from OSM road and railway features. A
correction (PubMed Central, PMC12332184) replaces Fig. 2, which was a
duplicate of Fig. 3; it concerns only that figure. The data record:
"Global human modification datasets of terrestrial ecosystems for 2022"
(Zenodo, v1, 16 December 2024, CC BY 4.0), with the 2022 all-threats
layer at 300 m.)*
*(rc1, 2026-12-03: Crossref lists the correction as
10.1038/s41597-025-05710-5.)*

<!-- ref: data -->
NASA SRTM. (2013). *Shuttle Radar Topography Mission (SRTM) Global*.
Distributed by OpenTopography.
https://doi.org/10.5069/G9445JDF
*(Verified 2026-12-03: the DOI resolves to the OpenTopography page
(fetch tool, a summary): title "Shuttle Radar Topography Mission (SRTM)
Global", 1 April 2013, credited to NASA SRTM and distributed by
OpenTopography; the title is made exact. The pipeline does not use this
layer: `data-sources.md` records that Phase 1 used SRTM tiles and that
AWS Terrain Tiles replaced them.)*

<!-- ref: data -->
AWS Open Data / Tilezen. *Terrain Tiles* (Mapzen synthesis DEM). Amazon Web
Services Open Data Registry. https://registry.opendata.aws/terrain-tiles/
*(Verified 2026-12-03: the registry page opens (fetch tool, a summary):
title "Terrain Tiles", a global set of bare-earth heights on S3, managed
by Mapzen (a Linux Foundation project); the sources and the licence terms
are on the attribution page of `tilezen/joerd` (linked, not read).)*

## Spatial data

<!-- ref: data -->
BirdLife International. *World Database of Key Biodiversity Areas*.
http://www.keybiodiversityareas.org/
*(Verified 2026-12-03: the KBA site opens (fetch tool); its terms of use
(version 3.0, July 2026) say that BirdLife International owns the rights
to the site and to the WDKBA; a page of IPBES says that BirdLife manages
the database for the KBA Partnership. The layer was assessed for the
reserve areas (`methodology.md`, the area check) and not selected
(`data-sources.md`).)*

<!-- ref: data -->
GBIF.org (2026, September 7). *GBIF Occurrence Download: Panthera tigris in
India*.
https://doi.org/10.15468/dl.npxmxx
*(Verified 2026-12-03: the DOI resolves to GBIF download
0006284-260903145123482; the GBIF API (fetch tool, counts and filters
only): created 2026-09-07, 4,952 records from 30 datasets, CC BY-NC 4.0,
simple CSV; filters: the taxon key of the tiger, with coordinates, no
geospatial issue, a bounding box. The query has no country and no year
filter, so "in India" is the area of the box. The date is added.)*

<!-- ref: data -->
GBIF.org (2026, September 7). *GBIF Occurrence Download: Mammalia
target-group background, India, 2006–2022*. https://doi.org/10.15468/dl.2d523e
*(Verified 2026-12-03: the DOI resolves to GBIF download
0006291-260903145123482; the GBIF API (fetch tool, counts and filters
only): created 2026-09-07, 51,732 records from 57 datasets, CC BY-NC 4.0;
filters: class Mammalia, with coordinates, no geospatial issue, years
2006–2022, a bounding box, tiger excluded. No country filter. The date is
added.)*

<!-- ref: data -->
OpenStreetMap contributors. *OpenStreetMap Data* (ODbL). Geofabrik:
https://download.geofabrik.de/asia/india.html
*(Verified 2026-12-03: the Geofabrik page (fetch tool) offers the India
extract and six zone extracts; the copyright page of OpenStreetMap gives
the ODbL and asks for a credit to OpenStreetMap and a note of the
licence, with a link to that page.)*

<!-- ref: data -->
Natural Earth. *1:10m Cultural and Physical Vectors*.
https://www.naturalearthdata.com/
*(Verified 2026-12-03: the site (fetch tool) offers the 1:10m cultural
and physical vectors and calls Natural Earth a public domain map dataset;
the terms of use page was not read.)*

<!-- ref: data -->
DataMeet India Community. (n.d.). *India District Boundaries* (Census 2011
districts; CC BY 4.0).
https://github.com/datameet/maps
*(Verified 2026-12-03: the README of the repository (fetch tool, a
summary): CC BY 4.0 for all data unless stated, and the credit "by
DataMeet India community (CC BY 4.0)" with links; the district layer takes
its names and extent from the Administrative Atlas of India (Census of
India). Corrected: the entry gave 2011 as the year of publication; 2011 is
the census year (the project's record), so the year is now "n.d.".)*

## Methods (R)

<!-- ref: paper -->
Pebesma, E. (2018). Simple Features for R: Standardized Support for Spatial
Vector Data. *The R Journal*, 10(1), 439–446.
https://doi.org/10.32614/RJ-2018-009
*(Verified 2026-12-03: the journal page and the citation file of `sf`
(through a search tool): the title, 10(1), 439–446 and the DOI.
Corrected: the entry gave the title as "Simple Features for R: sf"; the
DOI is added.)*

<!-- ref: software -->
Hijmans, R.J. *terra: Spatial Data Analysis*. R package version
1.9-27 (`renv.lock`). · *(`focal()` with
`na.policy = "only"` is the Decision-11 gap-fill method. `costDist()` is
Decision-17 validation check (b).)*
*(Verified 2026-12-03: the r-universe API (fetch tool): title "Spatial
Data Analysis", Hijmans, R.J. as author and maintainer with four other
authors, CRAN version 1.9-60 (2026-11-20), `costDist()` exported; the
`focal()` page of the terra site: `na.policy = "only"` computes only for
cells that are NA. The version of the project is added.)*

<!-- ref: paper -->
Csardi, G., & Nepusz, T. (2006). The igraph software package for complex
network research. *InterJournal, Complex Systems*, 1695. · *(Dijkstra search
in the Decision-17 path engine; Week-11 network metrics.)*
*(Verified 2026-12-03: the citation file of `igraph` (CRAN mirrors,
through a search tool) gives this citation; the package now also asks for
two more references (the package itself and Antonov et al. 2023).)*

<!-- ref: software -->
Lewis, J. (2025). *leastcostpath: Modelling Pathways and Movement Potential
Within a Landscape*. R package version 2.0.13.
https://CRAN.R-project.org/package=leastcostpath · *(Not used in the pipeline.
Decision 17: origin handling of `create_lcp`; Decision 18: endpoint handling
of `PDI_validation`.)*
*(Verified 2026-12-03: the CRAN index page (mirrors, through a search
tool): version 2.0.13, published 2025-06-09, author Joseph Lewis; DOI
10.32614/CRAN.package.leastcostpath. The package is not in `renv.lock`,
as the note says.)*

<!-- ref: paper -->
van Etten, J. (2017). R package gdistance: distances and routes on
geographical grids. *Journal of Statistical Software*, 76(13), 1–21.
https://doi.org/10.18637/jss.v076.i13 · *(Validation reference only —
Decision-17 check (c).)*
*(Verified 2026-12-03: the citation file of `gdistance` and the vignette
(through a search tool): the title, 76(13), 1–21; the doi.org handle
record resolves the DOI to the JSS page.)*

<!-- ref: paper -->
Phillips, S.J., Anderson, R.P., & Schapire, R.E. (2006). Maximum entropy
modeling of species geographic distributions. *Ecological Modelling*, 190(3–4),
231–259. https://doi.org/10.1016/j.ecolmodel.2005.03.026
*(Verified 2026-12-03: two library records (through a search tool): the
three authors, the title, 190(3–4), 231–259 and the DOI, now added. No
Decision in `methodology.md` cites this paper.)*

<!-- ref: software -->
Gilardi, A., & Lovelace, R. *osmextract: Download and Import Open Street Map
Data Extracts*. R package version 0.6.0 (`renv.lock`). https://docs.ropensci.org/osmextract/
*(Verified 2026-12-03: the package site (fetch tool): the title and the
two authors (Gilardi, A., maintainer; Lovelace, R.); the site now shows
version 0.7.0. The version of the project is added.)*

<!-- ref: software -->
Hollister, J.W. *elevatr: Access Elevation Data from Various APIs*. R package
version 0.99.1 (`renv.lock`). https://github.com/USEPA/elevatr
*(Verified 2026-12-03: the r-universe API (fetch tool): version 0.99.1
(2025-09-10), the version of the project; author and maintainer Jeffrey
Hollister, with five contributors and a reviewer; URL
https://github.com/usepa/elevatr/.)*