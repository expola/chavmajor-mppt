# ChavMajor — Majority-Voting MPPT for Photovoltaic Systems

MATLAB simulation code for **ChavMajor**, a maximum power point tracking
(MPPT) strategy in which three classical controllers vote on the switching
command of a Boost converter connected to a photovoltaic (PV) array:

- **Perturb & Observe (P&O)** — `matlab/MPPT_PO.m`
- **Incremental Conductance (IncCond)** — `matlab/MPPT_IncCond.m`
- **Fuzzy logic control** — `matlab/MPPT_Fuzzy.m` with the Mamdani fuzzy
  inference system in `matlab/FLC.fis`

Each controller produces its own switch signal (`S_PO`, `S_IncCond`,
`S_Fuzzy`). The combined command in `matlab/CombMPPT.m` turns the Boost
switch on when at least two of the three controllers agree, so a single
controller's wrong decision does not drive the converter. The PV array
model (`matlab/PV.m`) and the Boost converter model (`matlab/Boost.m`) are
integrated with a fixed-step Euler scheme in the shared MATLAB workspace.

## Origin

This code comes from undergraduate research (PIBIC) carried out at the
Federal University of Pará (UFPA), Tucuruí campus, in the Brazilian Amazon.
The majority-voting MPPT approach was presented at the **XXII CEEL**
(Congresso de Estudantes de Engenharia Elétrica) and is related to a journal
article available at DOI
[10.54021/seesv6n2-022](https://doi.org/10.54021/seesv6n2-022).

## Repository layout

| Path | Contents |
| --- | --- |
| `matlab/CombMPPT.m` | Majority-voting combination of the three MPPT controllers |
| `matlab/MPPT_PO.m` | Perturb & Observe controller |
| `matlab/MPPT_IncCond.m` | Incremental Conductance controller |
| `matlab/MPPT_Fuzzy.m` | Fuzzy-logic controller |
| `matlab/FLC.fis` | Fuzzy inference system (2 inputs, 1 output, 16 rules) |
| `matlab/PV.m` | Photovoltaic array model |
| `matlab/Boost.m` | Boost converter model |
| `matlab/Graficos.m` | Plots of panel power, input current/voltage and output voltage |
| `matlab/Run_Percent.m` | Simulation progress indicator |
| `matlab/Tabela_Avaliacao.m` | Results table: mean power, MPPT efficiency, error, oscillation and convergence time per irradiance interval |
| `tools/conferir_picos.py` | Independent Python check of the PV model's peak-power points |

## Running the simulation

Requirements: MATLAB with the Fuzzy Logic Toolbox (for `readfis`/`evalfis`).

The scripts are workspace-sharing research scripts, not functions: the main
program initializes the PV and converter parameters, loads `FLC.fis`, and
then steps the PV model, the three controllers, the voting logic and the
Boost converter in a fixed-step loop, storing results in the `out` matrix
that `Graficos.m` and `Tabela_Avaliacao.m` consume.

> **Status:** this is research code being prepared for public release. The
> entry-point and parameter scripts (`Main_Prog.m`, `Dados_Iniciais.m`,
> `Vars_PV.m`) and a few auxiliary controllers (`MPPT_ConstVolt.m`,
> `MPPT_Hist_Indep.m`, `MPPT_MAHC.m`, `MPPT_PI.m`,
> `MPPT_Ramp_Comparation.m`, `Polin_Ga_VP_Max.m`, `VP_IP_Ref.m`) still need
> to be restored from the original archive before the simulation runs
> end to end. Expect rough edges, Portuguese comments and variable names,
> and no test suite.

## Resumo (PT-BR)

Código MATLAB de simulação do **ChavMajor**: três controladores MPPT
clássicos — Perturba e Observa (P&O), Condutância Incremental e lógica
fuzzy — votam por maioria no comando de chaveamento de um conversor Boost
ligado a um arranjo fotovoltaico. O trabalho nasceu em pesquisa PIBIC na
UFPA, Campus de Tucuruí, foi apresentado no XXII CEEL e tem artigo
relacionado com DOI 10.54021/seesv6n2-022. É código de pesquisa, ainda em
preparação para publicação completa.

## License

MIT — see [LICENSE](LICENSE).
