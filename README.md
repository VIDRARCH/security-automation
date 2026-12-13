# Windows security assessment

**VIDRARCH / Security Systems Engineer** · [Engineering portfolio](https://vidrarch.github.io/lab.html)

Review Microsoft Defender, Windows Firewall and operating system drive protection. The optional PowerShell collector outputs only six control states.

## Run locally

Use Python 3.11 or newer from this folder. No packages, network access or credentials are required.

```sh
python -m unittest -v
python review.py sample.json
```

Open `report.html` locally. Rename the previous report before rerunning. The program refuses to overwrite a file. Compare the ordered sample outcomes with **Clear, Clear, Clear, Review, Clear, Unknown**.

## Data and interpretation

On an authorized Windows PC use Windows PowerShell with the relevant modules available.

```powershell
.\Collect.ps1 | Out-File -Encoding utf8 "$env:TEMP\vidrarch-state.json"
python review.py "$env:TEMP\vidrarch-state.json"
```

Unavailable providers and missing fields remain Unknown. A disabled control requires context, especially when another endpoint provider is active. Drive protection does not measure encryption percentage or prove key escrow. This is a local snapshot without tenant queries or policy enforcement.

[Defender](https://learn.microsoft.com/powershell/module/defender/get-mpcomputerstatus) · [Firewall](https://learn.microsoft.com/powershell/module/netsecurity/get-netfirewallprofile) · [BitLocker](https://learn.microsoft.com/powershell/module/bitlocker/get-bitlockervolume)

Use [sample.json](sample.json) as the input contract. Keep the same field names and types. A malformed record can stop the batch. Keep real inputs outside this checkout. Reports can contain input labels.

```mermaid
flowchart LR
  A[Local JSON] --> B[Validate records]
  B --> C[Apply review rules]
  C --> D[Escaped HTML report]
  D --> E[Human review]
```

## Verification

[Tests](test_review.py) cover expected outcomes, malformed input, escaped HTML and a rule boundary. See [review.py](review.py) for the complete decision logic. These examples make no changes to security settings.
