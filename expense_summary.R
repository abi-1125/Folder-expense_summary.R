expenses <- data.frame(
  Category = c("Food", "Travel", "Books", "Food", "Travel"),
  Amount = c(250, 120, 600, 180, 150),
  stringsAsFactors = FALSE
)

cat_totals <- aggregate(Amount ~ Category, data = expenses, FUN = sum)
names(cat_totals)[2] <- "Total_Spent"

cat("Grand Total:", sum(expenses$Amount), "\n\n")
print(cat_totals)
