#!/bin/bash
# Same miner arguments as the old Salad start command; the worker name is the first
# 8 characters of the Salad machine id, so the tracker matches cards exactly as before.
# Not exec: SRBMiner must not be PID 1 (it exits at once when it is), so bash stays as
# the parent, like the old "bash -c" start command.
cd /opt/srbminer
./SRBMiner-MULTI --disable-cpu --algorithm pearlhash \
  --pool prl.kryptex.network:8048 --tls true \
  --wallet "$WALLET/$(echo "${SALAD_MACHINE_ID:-salad2}" | cut -c1-8)"
