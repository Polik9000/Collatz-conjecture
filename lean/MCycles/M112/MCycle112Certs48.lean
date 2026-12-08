import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 188..191
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_188 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_188 = true := by
  decide +kernel

theorem certs112_189 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_189 = true := by
  decide +kernel

theorem certs112_190 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_190 = true := by
  decide +kernel

theorem certs112_191 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_191 = true := by
  decide +kernel

end Collatz
