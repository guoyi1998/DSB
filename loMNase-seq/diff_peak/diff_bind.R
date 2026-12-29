library("DiffBind")

dbObj <- dba(sampleSheet="sample_sheet.csv")
#dbObj <- dba(sampleSheet="sample_sheet.csv", dir=system.file("extra", package="DiffBind"))
dbObj <- dba.count(dbObj,bUseSummarizeOverlaps=TRUE,bParallel = TRUE)
dbObj_nor <- dba.normalize(dbObj)

#Each unique combination of attribute values will be assigned a color.
dba.plotPCA(dbObj_nor,attributes=DBA_TREATMENT,label=DBA_ID)


p <- dba.plotPCA(dbObj_nor,
            attributes = DBA_TREATMENT,
            label      = DBA_ID,
            vColors    = c('#c2212b','#264992'))

pdf("PCA.pdf", width = 5.2, height = 3.4)
print(p)
dev.off()

diff <- dba.contrast(dbObj_nor,categories=DBA_CONDITION,minMembers = 2)
diff <- dba.analyze(diff, method=DBA_DESEQ2)
#  summary of results
dba.show(diff, bContrasts=T)
# write csv file of all bound regions
report_all <- dba.report(
  diff,
  contrast = 1,
  method = DBA_DESEQ2,
  th = 1,
  fold = 0,
  bNormalized = TRUE,
  bCalled = TRUE,
  bCounts = TRUE,
  precision = 0,
  DataType = DBA_DATA_GRANGES
)

out <- as.data.frame(report_all)

##adjust
out$Fold <- -out$Fold

write.table(out,file="All_peak_lfd.txt", sep="\t",quote=F, row.names=F, col.names=T)
