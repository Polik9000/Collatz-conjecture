import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 384..387
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_384 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_384 = true := by
  decide +kernel

theorem certs112_385 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_385 = true := by
  decide +kernel

theorem certs112_386 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_386 = true := by
  decide +kernel

theorem certs112_387 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_387 = true := by
  decide +kernel

end Collatz
