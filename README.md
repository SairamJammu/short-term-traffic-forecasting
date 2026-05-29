# Short-Term Traffic Forecasting with Graph Neural Networks

Machine Learning and Deep Learning final project, Spring 2026, Kent State University.

Team: Sairam Jammu, Brent Stanfield, M. Lalitha Akshaya.

This project forecasts highway traffic speeds across the METR-LA sensor network using temporal deep learning baselines and Graph WaveNet-style spatiotemporal graph neural networks. The core question is simple: does modeling the road network improve 15, 30, and 60 minute traffic forecasts compared with models that only see each sensor's time history?

## Project Snapshot

| Item | Details |
| --- | --- |
| Dataset | METR-LA traffic speed dataset |
| Location | Los Angeles County highway network |
| Sensors | 207 inductive loop detectors |
| Time range | March 1, 2012 to June 27, 2012 |
| Frequency | 5-minute speed readings |
| Task | Use 60 minutes of history to predict the next 60 minutes |
| Main metric | MAE, RMSE, and MAPE at 15, 30, and 60 minute horizons |
| Best direction found | Graph WaveNet with context-aware road/weather feature injection |

## Why This Project Matters

Short-term traffic forecasting helps transportation systems anticipate congestion, reroute drivers, and support incident response. A normal LSTM, GRU, or TCN can learn local time patterns, but traffic does not happen independently at each sensor. Congestion propagates through connected roads. This project compares temporal-only models against graph-based models that explicitly use the road sensor network.

## What This Project Includes

- Built a complete METR-LA preprocessing pipeline: missing-value handling, chronological train/validation/test split, z-score normalization using training statistics only, and sliding-window sequence generation.
- Implemented temporal baselines: Historical Average, LSTM, GRU, and TCN.
- Implemented a Graph WaveNet baseline using graph convolution, dilated temporal convolutions, and learned adaptive adjacency.
- Designed ablation variants that add weather features, road metadata, multi-stream encoders, weather-conditioned gating, and GCN-level road feature injection.
- Produced final comparison charts, sensor visualizations, road distribution plots, and an interactive traffic animation.

## Model Results

Final reported METR-LA 60-minute benchmark:

| Model | Uses Road Graph? | External Context | MAE@60 | RMSE@60 | MAPE@60 |
| --- | --- | --- | ---: | ---: | ---: |
| Historical Average | No | No | 6.99 | 13.89 | 17.54% |
| LSTM | No | No | 4.47 | 7.89 | 12.67% |
| GRU | No | No | 4.47 | 7.82 | 12.38% |
| TCN | No | No | 4.51 | 7.71 | 12.55% |
| DCRNN, published | Yes | No | 3.60 | 7.60 | 10.50% |
| Graph WaveNet, published | Yes | No | 3.53 | 7.37 | 10.01% |
| Graph WaveNet baseline, ours | Yes | No | 3.54 | - | 10.19% |
| GWN + Weather + Road, ours | Yes | Weather + road | 3.53 | 7.28 | 10.06% |
| GWN + GCN Road Injection, ours | Yes | Weather + road | 3.53 | 7.30 | 9.88% |

The main takeaway: temporal-only models plateau around 4.4 to 4.6 mph MAE at the 60-minute horizon, while graph-based models reduce that error by modeling spatial traffic propagation.

## Key Findings

1. Road-network structure matters. Graph WaveNet improves over the best temporal-only baseline by learning spatial dependencies between sensors.
2. Context features need the right architecture. Simply concatenating weather and road metadata is weaker than injecting static road metadata at the graph convolution level.
3. The METR-LA network is heavily freeway-biased, so road-type metadata provides only modest gains. The best improvements came from graph structure plus carefully placed contextual features.

## Repository Structure

```text
.
|-- README.md
|-- requirements.txt
|-- data/
|   |-- README.md
|   `-- adj_METR-LA.pkl
|-- demos/
|   |-- metr_la_synced.html
|   `-- metr_la_synced_copy.html
|-- docs/
|   |-- Final_Project_Part1_Report.pdf
|   |-- Short_term_traffic_forecasting_final_project.pptx
|   |-- Short_term_traffic_forecasting_notebook_colab.pdf
|   `-- TRAFFI_1.PPT
|-- media/
|   `-- demo_recording_2026-04-27.mp4
|-- notebooks/
|   `-- short_term_traffic_forecasting_final_project.ipynb
|-- results/
|   |-- metrics_summary.csv
|   `-- figures/
`-- private/
```

`private/` is intentionally ignored from Git because it contains personal files that should not be published with the project.

## How To Run

1. Create an environment with Python 3.10 or newer.
2. Install dependencies:

```bash
pip install -r requirements.txt
```

3. Download the METR-LA speed file using the instructions in [data/README.md](data/README.md).
4. Open [notebooks/short_term_traffic_forecasting_final_project.ipynb](notebooks/short_term_traffic_forecasting_final_project.ipynb).
5. Run the notebook from top to bottom. The notebook downloads public dataset files when needed and reproduces preprocessing, model training, evaluation, and plots.

## Visual Results

![Full benchmark comparison](results/figures/fig_full_benchmark_comparison.png)

![Forecast horizon comparison](results/figures/fig_horizon_comparison.png)

![Sensor map](results/figures/fig_sensor_map.png)

## Main References

- Li et al., "Diffusion Convolutional Recurrent Neural Network: Data-Driven Traffic Forecasting", ICLR 2018.
- Yu et al., "Spatio-Temporal Graph Convolutional Networks: A Deep Learning Framework for Traffic Forecasting", IJCAI 2018.
- Wu et al., "Graph WaveNet for Deep Spatial-Temporal Graph Modeling", IJCAI 2019.
- Zheng et al., "GMAN: A Graph Multi-Attention Network for Traffic Prediction", AAAI 2020.
