import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 416..419
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_416 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_416 = true := by
  decide +kernel

theorem certs114_417 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_417 = true := by
  decide +kernel

theorem certs114_418 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_418 = true := by
  decide +kernel

theorem certs114_419 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_419 = true := by
  decide +kernel

end Collatz
