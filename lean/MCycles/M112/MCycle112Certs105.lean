import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 416..419
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_416 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_416 = true := by
  decide +kernel

theorem certs112_417 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_417 = true := by
  decide +kernel

theorem certs112_418 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_418 = true := by
  decide +kernel

theorem certs112_419 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_419 = true := by
  decide +kernel

end Collatz
