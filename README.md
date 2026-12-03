# Mallorca climbs: measured road figures

Length, elevation gain and gradients of Mallorca's best-known road cycling climbs, measured along the road from the
Spanish National Geographic Institute's 5 m terrain model (IGN MDT05), with a gradient profile for each climb sampled
every 25 m.

Published by [Mallorca Cycling Lab](https://mallorcacyclinglab.com/en/climbs). The live files on the site are the source
of truth; this repository mirrors them weekly and keeps a versioned, citable copy.

## Verified climbs (7)

| Climb | Length (km) | Gain (m) | Avg % | Max % (100 m) | Max % (500 m) | Profile |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| [Puig Major (Sóller → Monnàber Tunnel)](https://mallorcacyclinglab.com/en/climbs/puig-major) | 14.7 | 837 | 5.6 | 9.7 | 8 | [csv](data/profiles/puig-major.csv) |
| [Sa Calobra](https://mallorcacyclinglab.com/en/climbs/sa-calobra) | 9.9 | 658 | 6.6 | 10.4 | 9.4 | [csv](data/profiles/sa-calobra.csv) |
| [Coll de Femenia](https://mallorcacyclinglab.com/en/climbs/coll-de-femenia) | 7.7 | 429 | 5.5 | 11.2 | 7.6 | [csv](data/profiles/coll-de-femenia.csv) |
| [Coll de sa Batalla](https://mallorcacyclinglab.com/en/climbs/coll-de-sa-batalla) | 7.8 | 387 | 4.8 | 9.6 | 6.6 | [csv](data/profiles/coll-de-sa-batalla.csv) |
| [Coll d'Honor](https://mallorcacyclinglab.com/en/climbs/coll-d-honor) | 6.1 | 340 | 5.6 | 9.3 | 7.6 | [csv](data/profiles/coll-d-honor.csv) |
| [Puig de Randa](https://mallorcacyclinglab.com/en/climbs/randa) | 4.8 | 254 | 5.1 | 8.5 | 7.5 | [csv](data/profiles/randa.csv) |
| [Coll de sa Creueta](https://mallorcacyclinglab.com/en/climbs/coll-de-sa-creueta) | 3.1 | 194 | 6.4 | 8.9 | 7.5 | [csv](data/profiles/coll-de-sa-creueta.csv) |

13 more climbs are listed as `under_review` with empty figures, because their start or summit point
is not yet confirmed against published climb databases: Andratx → Estellencs (MA-10 coast road), Caimari → Lluc, Cap de Cala Figuera, Cap de Formentor, Cap des Pinar, Coll de Sóller, Coll des Cards Colers, Galilea (from Puigpunyent), Comuna de Lluc (Massanella road), Mortitx, Pollença → Lluc (Femenia + sa Batalla), Coll de sa Gramola, Sant Salvador.

## Files

| File | Contents |
| --- | --- |
| `data/climbs.csv` | One row per climb: status, start and summit coordinates and elevations, length, gain, average and maximum gradients, steepest 500 m section, page URL. |
| `data/climbs.json` | The same rows plus dataset metadata (method, attribution, licence, measurement date). |
| `data/profiles/<slug>.csv` | Gradient profile: `distance_km`, `elevation_m`, `gradient_pct` every 25 m (gradient averaged over the 100 m centred on the sample). |

Live URLs: `https://mallorcacyclinglab.com/data/climbs.csv`, `https://mallorcacyclinglab.com/data/climbs.json`,
`https://mallorcacyclinglab.com/data/climb-profiles/<slug>.csv` (CORS enabled).

## Method

Road geometry routed with BRouter (fastbike) from the foot of the climb to the top; elevation sampled every 25 m from the IGN MDT05 5 m terrain model, 3-point smoothing, tunnels and bridges interpolated between their ends; climbing counted with a 2 m hysteresis; max gradients are the steepest 100 m and 500 m windows. Start and summit points and the published sources each climb was checked against are listed on its page.

Figures differ from Strava segments and crowd-sourced climb databases, which use other start and end points and GPS
or coarser elevation data. Each climb page on the site lists the sources it was checked against.

## Licence and attribution

Data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Credit **Mallorca Cycling Lab** with a link to
<https://mallorcacyclinglab.com/en/climbs>.

Sources: elevation from MDT05, © Instituto Geográfico Nacional (CC BY 4.0, scne.es); road geometry routed with BRouter
(brouter.de) on © OpenStreetMap contributors data (ODbL). No road geometry is redistributed here.

## Citation

See [`CITATION.cff`](CITATION.cff), or use GitHub's "Cite this repository" button.

> Mallorca Cycling Lab (2026). *Mallorca climbs: measured road figures and 25 m gradient profiles* (Version 1.0.0) [Data set]. https://mallorcacyclinglab.com/en/climbs

Corrections are welcome as GitHub issues.
