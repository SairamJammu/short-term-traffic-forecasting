# Portfolio Entry: Short-Term Traffic Forecasting with Graph Neural Networks

## Project Title

Short-Term Traffic Forecasting with Graph Neural Networks

## One-Line Summary

Built a spatiotemporal deep learning pipeline to forecast Los Angeles highway traffic speeds using METR-LA sensor data, temporal baselines, and Graph WaveNet variants.

## Portfolio Description

This project forecasts short-term highway traffic speeds across 207 Los Angeles METR-LA loop-detector sensors at 15, 30, and 60 minute horizons. I built a complete machine learning workflow including time-series preprocessing, missing-value handling, chronological train/validation/test splitting, model training, evaluation, and visualization.

The project compares temporal-only models such as LSTM, GRU, and TCN against graph-based deep learning models that use the road sensor network. The strongest results came from Graph WaveNet variants, showing that traffic forecasting improves when the model learns how congestion propagates through connected roads rather than treating every sensor independently.

## Recruiter-Friendly Highlights

- Processed METR-LA traffic speed data from 207 sensors with 5-minute readings over nearly four months.
- Built sliding-window sequences using 60 minutes of historical traffic to predict the next 60 minutes.
- Implemented and compared Historical Average, LSTM, GRU, TCN, and Graph WaveNet models.
- Added weather and road metadata experiments through context-enhanced Graph WaveNet ablations.
- Produced benchmark tables, sensor maps, road distribution plots, horizon comparisons, and an interactive traffic animation.
- Improved over temporal-only baselines by using graph neural networks to model spatial road-network dependencies.

## Results Snapshot

| Model | MAE@60 | RMSE@60 | MAPE@60 |
| --- | ---: | ---: | ---: |
| LSTM | 4.47 | 7.89 | 12.67% |
| GRU | 4.47 | 7.82 | 12.38% |
| TCN | 4.51 | 7.71 | 12.55% |
| Graph WaveNet baseline | 3.54 | - | 10.19% |
| GWN + Weather + Road | 3.53 | 7.28 | 10.06% |
| GWN + GCN Road Injection | 3.53 | 7.30 | 9.88% |

## Tech Stack

Python, PyTorch, pandas, NumPy, scikit-learn, Matplotlib, Seaborn, Plotly, HDF5, graph neural networks, time-series forecasting, spatiotemporal deep learning.

## Suggested Portfolio Card

**Short-Term Traffic Forecasting with Graph Neural Networks**  
Forecasted Los Angeles highway speeds across 207 METR-LA sensors using LSTM, GRU, TCN, and Graph WaveNet models. Graph-based models reduced 60-minute forecast error by learning road-network dependencies, with the best Graph WaveNet variant reaching 3.53 MAE and 9.88% MAPE at the 60-minute horizon.

**Tags:** Python, PyTorch, Graph Neural Networks, Time-Series Forecasting, Deep Learning, Traffic Analytics

## Suggested GitHub Repo Description

Spatiotemporal traffic forecasting on METR-LA using LSTM, GRU, TCN, and Graph WaveNet variants with weather and road-network context.

## Suggested LinkedIn / Portfolio Blurb

I built a short-term traffic forecasting project using the METR-LA Los Angeles highway sensor dataset. The system predicts 15, 30, and 60 minute traffic speeds from 207 loop detectors using temporal deep learning baselines and Graph WaveNet-style spatiotemporal graph neural networks. The key result was that graph-based models outperformed temporal-only models by learning how congestion moves through connected roads.
