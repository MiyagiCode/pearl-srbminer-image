# pearl-srbminer-image

A container image that starts mining Pearl (pearlhash) with SRBMiner-MULTI 3.9.6 as soon as it
starts. The miner and its packages are installed at build time instead of on every start.

- Base: `nvidia/cuda:12.8.0-runtime-ubuntu22.04`
- Miner: SRBMiner-MULTI 3.9.6 from its official GitHub release, checked against its MD5
- Pool: `prl.kryptex.network:8048` over TLS
- Required environment variable: `WALLET` (the payout address)
- Worker name: the first 8 characters of `SALAD_MACHINE_ID`

GitHub Actions builds the image and publishes it to `ghcr.io/miyagicode/pearl-srbminer`.
