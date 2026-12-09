import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 952..955
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_952 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_952 = true := by
  decide +kernel

theorem certs112_953 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_953 = true := by
  decide +kernel

theorem certs112_954 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_954 = true := by
  decide +kernel

theorem certs112_955 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_955 = true := by
  decide +kernel

end Collatz
