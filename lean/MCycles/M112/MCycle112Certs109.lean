import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 432..435
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_432 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_432 = true := by
  decide +kernel

theorem certs112_433 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_433 = true := by
  decide +kernel

theorem certs112_434 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_434 = true := by
  decide +kernel

theorem certs112_435 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_435 = true := by
  decide +kernel

end Collatz
