import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 968..971
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_968 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_968 = true := by
  decide +kernel

theorem certs112_969 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_969 = true := by
  decide +kernel

theorem certs112_970 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_970 = true := by
  decide +kernel

theorem certs112_971 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_971 = true := by
  decide +kernel

end Collatz
