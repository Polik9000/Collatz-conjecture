import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 320..323
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_320 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_320 = true := by
  decide +kernel

theorem certs113_321 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_321 = true := by
  decide +kernel

theorem certs113_322 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_322 = true := by
  decide +kernel

theorem certs113_323 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_323 = true := by
  decide +kernel

end Collatz
