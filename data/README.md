# Data

This project uses the public METR-LA dataset introduced with DCRNN.

## Files Included Here

- `adj_METR-LA.pkl`: adjacency matrix for the 207 traffic sensors. This encodes graph connectivity between sensors and is used by the graph neural network models.

## Required Raw Speed File

The main speed matrix, `METR-LA.h5`, is not currently present in this local project folder. It is a public dataset file and should be downloaded before running the notebook.

The notebook includes a download cell that retrieves:

- `METR-LA.h5`: traffic speed readings with shape `(34272, 207)`
- `adj_mx.pkl`: original DCRNN adjacency file
- `graph_sensor_locations.csv`: sensor latitude/longitude metadata

Original source:

- DCRNN repository: https://github.com/liyaguang/DCRNN

## GitHub Note

If you want the full raw dataset inside the GitHub repo, use Git LFS for large binary files such as `.h5`, `.pkl`, `.mp4`, `.pptx`, and `.html`. Otherwise, keep the notebook download step and document the source, which is usually cleaner for a recruiter-facing ML repository.
