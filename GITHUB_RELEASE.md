# GitHub Release download and reconstruction

Download all packet parts with:

gh release download closure-gate-2026-07-28 --repo patternscientist/neighborly-boxes-n28-closure-gate --pattern "neighborly_boxes_closure_gate_packet.zip.part*" --dir .\download

Reconstruct the archive with:

.\scripts\Join-ClosureGatePacket.ps1 -PartsDirectory .\download -OutputPath .\neighborly_boxes_closure_gate_packet.zip

Expected SHA-256:

88f5295a1a1936ab4ef9a2b9e73c19ed385a8b1ada75f3530b51352b5862ad48
