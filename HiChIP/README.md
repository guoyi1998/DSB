# FitHiChIP Loop Calling for APH and DMSO Conditions

## Overview

This directory documents the execution of **FitHiChIP** for genome-wide identification of statistically significant *cis* chromatin interactions in APH-treated and DMSO-matched control HiChIP datasets. FitHiChIP is the dedicated loop-calling software developed by Bhattacharyya et al. (2019); all statistical loop calling, FDR control, and adjacent-loop filtering described below are performed by FitHiChIP itself. No custom loop caller is substituted.

## Provenance of the Configuration Files

The two configuration files in this directory:

- `configfile_BiasCorrection_CoverageBias_APH`
- `configfile_BiasCorrection_CoverageBias_DMSO`

are **condition-specific copies derived from the official `configfile_BiasCorrection_CoverageBias` configuration template distributed with the FitHiChIP software** ([FitHiChIP repository](https://github.com/ay-lab/FitHiChIP)). They retain the FitHiChIP `Key=Value` syntax and the coverage-bias correction scheme defined by the software. The `_APH` and `_DMSO` suffixes denote the APH-treated condition and the DMSO vehicle-control condition, respectively; dataset-specific paths and parameters are supplied in each file according to the FitHiChIP configuration specification.

## Quick Start

The general FitHiChIP command syntax is:

```bash
FitHiChIP_HiCPro.sh -C xxx
```

where `xxx` is the path to a FitHiChIP configuration file.
