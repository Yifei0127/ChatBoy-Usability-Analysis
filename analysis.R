# Run from the project directory with base R.
tasks <- read.csv("tasks.csv")
sessions <- read.csv("sessions.csv")
ratings <- read.csv("ratings.csv")
n <- sum(sessions$sessions)
counts <- as.matrix(ratings[paste0("n", 1:5)])
gaps <- tasks$attempts - tasks$independent
stopifnot(identical(tasks$step, 1:6), all(tasks$attempts == n),
          all(rowSums(counts) == n), all(counts >= 0),
          all(gaps >= 0), all(tasks$independent >= 0),
          sum(gaps) == sum(sessions$prompted_tasks * sessions$sessions))
rates <- c(Task = sum(tasks$independent)/sum(tasks$attempts),
           Session = sum(sessions$sessions[sessions$prompted_tasks == 0])/n)
print(round(100*rates, 1))
print(data.frame(item=ratings$item, mean_score=round(drop(counts %*% (1:5))/n, 2)))
pdf("independence.pdf", width=9, height=5)
par(mar=c(4, 13, 4, 2))
i <- rev(seq_len(nrow(tasks)))
y <- barplot(tasks$independent[i], names.arg=tasks$task[i], horiz=TRUE,
             las=1, col=ifelse(gaps[i]>0, "#AC512D", "#19665C"), border=NA,
             xlim=c(0, n+1), axes=FALSE, xlab="Readers completing each step without a hint",
             main="ChatBoy V15  /  Where did readers need help?")
text(tasks$independent[i]+0.45, y, paste0(tasks$independent[i], "/", n))
mtext("Six remote sessions. Orange marks steps where someone needed a hint.", side=3, cex=.85)
dev.off()
