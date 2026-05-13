#---------------------------------------------------------
# Program Name : conversion_sas2r.R
# Study        : 
# Purpose      : Create ADAM codes
# Author       : Vijay Pratap
# Created Date : 14 May 2026
# Input        : sas7bdat
# Output       : RData
#---------------------------------------------------------

message("installing packages")

packages <- c("haven")
for(pkg in packages) {
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

message("create sdtm & adam directory")
folders <- c("r_sdtm_datasets", "r_adam_datasets")
for(folder in folders){
  dir.create(folder)
}

all_files <- list()
folders <- c("sas_sdtm_datasets", "sas_adam_datasets")
for(folder in folders){
  all_files[[folder]] <- list.files(folder)
}

all_files["sas_sdtm_datasets"]
all_files["sas_adam_datasets"]

for(ds in all_files["sas_sdtm_datasets"]){
  file_name <- strsplit(ds, "\\.")[[1]][1]
  file_name <- read_sas(paste0(folders["sas_sdtm_datasets"],file_name,".sas7bdat"))
}



for (ds in all_files[["sas_sdtm_datasets"]]) {
  file_name <- tools::file_path_sans_ext(ds)
  data <- read_sas(file.path("sas_sdtm_datasets", ds))
  save(data, file = file.path("r_sdtm_datasets", paste0(file_name, ".RData")))
}


for (ds in all_files[["sas_adam_datasets"]]) {
  file_name <- tools::file_path_sans_ext(ds)
  data <- read_sas(file.path("sas_adam_datasets", ds))
  save(data, file = file.path("r_adam_datasets", paste0(file_name, ".RData")))
}
