import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 908..911
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_908 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_908 = true := by
  decide +kernel

theorem certs112_909 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_909 = true := by
  decide +kernel

theorem certs112_910 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_910 = true := by
  decide +kernel

theorem certs112_911 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_911 = true := by
  decide +kernel

end Collatz
