# Moment Tensor Potentials for Modeling Molecular Liquids and Electrolytes

# Supplementary Data: MLIPs for EC, EMC, and LiPF₆ Solutions

This repository contains supplementary data, trained machine learning interatomic potentials (MLIPs), and training sets for the paper:  
**Active learning and explicit electrostatics enable accurate modeling of electrolytes**.

## Directory Structure

### 1. Pure EC and EMC
Training sets generated during active learning (AL).
- `./pure_ec_and_emc/ec/`: Training sets for pure ethylene carbonate (EC).
- `./pure_ec_and_emc/emc/`: Training sets for pure ethyl methyl carbonate (EMC).

> **Note:** For both EC and EMC, three MLIPs were trained via AL. An initial MLIP was trained, and its resulting dataset was used to initialize the AL process for the other two. All models started from randomly initialized parameters.

### 2. EC/EMC Mixtures
#### Potentials and Training Sets
- `./ecemc_mixtures/<MLIP_name>/active_learning/`: Potentials and training sets generated during AL for level-16 and level-20 MTPs.  
  *(One level-16 and one level-20 MTP are provided in both MLIP-2 and MLIP-4 formats to ensure compatibility for speed comparisons with the MTP-QRd and MTP-EDQRd models.)*
- `./ecemc_mixtures/<MLIP_name>/trans_rot_vib_forces_calculation/`: Potentials for calculating translational, rotational, and vibrational forces, all trained on the same dataset collected by a level-20 MTP.

*Valid `<MLIP_name>` values:* `mtp`, `mtp-qrd`, `mtp-edqrd`.

> **Note:** All MLIPs were trained via AL. An initial MTP of each level was trained, and its resulting dataset was used to initialize the AL process for the other MTP models of the same level. The actively collected dataset for one of the level-20 MTPs was used to initialize the AL process for the MTP-QRd and MTP-EDQRd potentials. All models started from randomly initialized parameters.

#### VASP inputs
- `./ecemc_mixtures/vasp_inputs/`: VASP INCAR and KPOINTS files used training set calculations.

#### Density Calculations
- `./ecemc_mixtures/density_calculations/`: Input structures and example LAMMPS scripts for MTP, MTP-QRd, and MTP-EDQRd models.

#### Validation Sets
- `./ecemc_mixtures/validation_sets/`: Validation sets used for comparing translational, rotational, and vibrational forces, and for comparing stresses.

### 3. LiPF₆ Solutions
#### Potentials and Training Sets
- `./lipf6_solutions/<MLIP_name>/active_learning/`: Trained potentials and training sets.  
  *(For MTP-QRd, both point-charge and Gaussian-charge models, as well as actively collected training sets, are provided.)*

#### VASP inputs
- `./lipf6_solutions/vasp_inputs/`: VASP INCAR and KPOINTS files used training set calculations.

#### MD Simulations
- `./lipf6_solutions/rdf_calculations/`: Input structures and example LAMMPS scripts for radial distribution function (RDF) calculations (MTP-EDQRd model).
- `./lipf6_solutions/ionic_conductivity_calculations/`: Input structures and example LAMMPS scripts for single-replica ionic conductivity calculations (MTP-EDQRd model).

#### Validation Sets
- `./lipf6_solutions/validation_sets/`: Validation sets used for assessing force accuracy.

### 4. Processing Examples

#### 4.1 Ionic conductivity
- `./scripts/conductivity/conductivity_ACF_example.ipynb`: minimal example that converts the existing Li/P current autocorrelation into a cumulative Green–Kubo ionic conductivity curve.
- `./scripts/conductivity/mtpedqrd/3ec7emc_T280/`: example input data used by the `conductivity_ACF_example.ipynb`.

#### 4.2 Radial distribution functions (RDFs)
- `./scripts/RDFs/validate_rdfs.ipynb`: minimal notebook that computes Li–O RDFs from the simulation trajectories in `MD_trajectories/` and compares them with the AIMD and ReaxFF references. The trajecotires were subsampled to reduce the file size.

#### 4.3 Ion-pair analysis
- `./scripts/ion_pair_analysis/solvation_analysis.ipynb`: minimal example that classifies Li environments from example simulation trajectory as CIP, SSIP, AGG, or Network and reports their ratios.

---

## ⚠️ Important Usage Notes
1. **Species Order:** Different MLIPs may require different atomic species orders. **Always verify the species order** in your input structures before submitting simulations.
2. **Adapting Scripts:** To run calculations with a specific MLIP, ensure the LAMMPS input file is modified as demonstrated in `./ecemc_mixtures/density_calculations/`.
