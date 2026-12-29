##RegionR
library("regioneR")

filelist <- c("Nochange_peak_fdr_0.6.bed")

cell_file <- read.table("TF.list",header = F)
cell_file <- as.data.frame(cell_file)
result_tab <- data.frame()
for (i in 1:length(filelist)) {
  data_file <- read.table(filelist[i],header = F)
  query_regions <- toGRanges(data_file)
  for (t in 1:nrow(cell_file)) {
    cell_name <- paste(cell_file[t,],".bed",sep = "")
    cell_type <- read.table(cell_name,header = F)
    target_regions <- toGRanges(cell_type[,1:3])
    set.seed(123)
    result <- permTest(
      A = query_regions,
      B = target_regions,
      ntimes = 500,
      genome = "hg38",
      evaluate.function = numOverlaps,
      randomize.function = randomizeRegions,
      mask = getGenomeAndMask("hg38"))
    result_tmp <- c(t,result$numOverlaps$zscore,result$numOverlaps$pval,result$numOverlaps$observed)
    result_tab <- rbind(result_tab,result_tmp)
  }
}

colnames(result_tab) <- c("TF","zscore","P","O")
write.table(result_tab,
file = "permutation_test_result_TF_stable_0.6.txt",col.names = T,row.names = F,quote = F,sep = "\t")




