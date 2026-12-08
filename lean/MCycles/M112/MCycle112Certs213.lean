import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 848..851
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_848 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_848 = true := by
  decide +kernel

theorem certs112_849 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_849 = true := by
  decide +kernel

theorem certs112_850 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_850 = true := by
  decide +kernel

theorem certs112_851 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_851 = true := by
  decide +kernel

end Collatz
