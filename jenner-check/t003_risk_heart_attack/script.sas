data risk;
  length Gender $1 Age_Group $8 Heart_Attack $3;
  input Gender Age_Group Chol Heart_Attack;
  Age_Group = tranwrd(Age_Group, '_', ' ');
  datalines;
M 1:<_60 251 Yes
F 1:<_60 243 No
F 1:<_60 172 No
F 1:<_60 173 No
F 1:<_60 207 No
F 2:60+ 162 No
F 1:<_60 224 No
F 2:60+ 196 Yes
F 2:60+ 174 No
F 1:<_60 202 No
M 2:60+ 269 Yes
M 2:60+ 226 Yes
F 1:<_60 170 No
M 2:60+ 264 Yes
F 1:<_60 257 Yes
M 1:<_60 275 Yes
F 2:60+ 237 No
M 2:60+ 167 No
M 2:60+ 166 Yes
M 2:60+ 222 No
M 1:<_60 268 Yes
F 2:60+ 165 Yes
M 1:<_60 213 Yes
M 1:<_60 192 No
M 1:<_60 260 No
M 2:60+ 241 Yes
M 1:<_60 188 Yes
F 1:<_60 209 Yes
F 2:60+ 222 Yes
M 2:60+ 231 No
F 2:60+ 250 Yes
M 1:<_60 273 Yes
F 1:<_60 167 No
M 1:<_60 178 Yes
F 1:<_60 150 No
F 2:60+ 156 Yes
F 2:60+ 188 No
M 2:60+ 271 Yes
M 2:60+ 272 Yes
F 1:<_60 176 No
M 2:60+ 191 Yes
F 2:60+ 187 No
F 2:60+ 173 No
M 2:60+ 192 Yes
F 2:60+ 207 No
F 1:<_60 252 No
F 1:<_60 276 Yes
F 1:<_60 221 No
F 2:60+ 264 No
M 2:60+ 170 Yes
F 2:60+ 200 Yes
M 1:<_60 272 No
M 1:<_60 180 No
F 2:60+ 195 No
M 1:<_60 251 Yes
F 1:<_60 193 No
F 1:<_60 269 No
F 2:60+ 239 Yes
F 1:<_60 153 No
F 1:<_60 261 No
;
run;

title "Using a Combination of Categorical and Continuous Variables"; proc logistic data=risk;
class Age_Group (ref='1:< 60')
Gender (ref='F') / param=ref;
model Heart_Attack (event='Yes') = Gender Age_Group Chol ;
units Chol=10; run;
