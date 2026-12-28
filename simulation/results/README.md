# Full FEA results

SOLIDWORKS Simulation result file of the `Pressure_proof` study (269 MB unzipped). GitHub limits files to 100 MB, so the zip is split into two parts.

1. Download `fea_results_Pressure_proof.zip.part1`, `fea_results_Pressure_proof.zip.part2` and `join_parts.bat` into one folder.
2. Run `join_parts.bat`, or on Linux or macOS: `cat fea_results_Pressure_proof.zip.part* > fea_results_Pressure_proof.zip`
3. Unzip, and put the `.CWR` file in the same folder as `cad/expansion_tank_assembly.SLDASM`.
4. Open the assembly in SOLIDWORKS 2026 with the Simulation add-in turned on, and open the `Pressure_proof` study.

SHA-256 of the joined zip: `62ed3564de7b6b91ba10fb11a270f1960ae00257255b51286be4ed6236dff175`
