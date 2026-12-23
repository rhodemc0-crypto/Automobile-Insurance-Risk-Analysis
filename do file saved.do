clear
cd "\Users\morga\OneDrive\Desktop\Lee Bowron Linear Regression\"
capture log close
log using "Lee Bowron Linear Regression", append
*there was more code before this to combine datasets, but I forgot to save my do file, so just used merged dataset.
use "all info"
gen ln_claim = ln(ClaimAmount+1)
gen regulargas=0
replace regulargas=1 if VehGas ==  "Regular"

poisson ClaimNb DrivAge VehAge VehPower Density BonusMalus regulargas, exposure(Exposure)
reg ln_claim DrivAge VehAge Density Exposure BonusMalus regulargas VehPower if ClaimAmount > 0


