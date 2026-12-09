import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 980..983
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_980 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_980 = true := by
  decide +kernel

theorem certs113_981 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_981 = true := by
  decide +kernel

theorem certs113_982 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_982 = true := by
  decide +kernel

theorem certs113_983 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_983 = true := by
  decide +kernel

end Collatz
