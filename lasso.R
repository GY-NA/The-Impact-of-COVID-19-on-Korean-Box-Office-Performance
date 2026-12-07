##lasso
x<-data.matrix(MDataAll6[ ,c(2:65,67:89)])
y<-MDataAll6[ ,66]

fit <- glmnet(x,y,family = "gaussian", alpha = 1)
set.seed(1)
cv <- cv.glmnet(x,y,family = "gaussian", alpha = 1, nfolds = 4)                   
plot(fit, xvar = "norm") #lambda에 따른 회귀계수의 크기 변화를 볼 수 있는 코드
plot(cv) #lambda에 따른 회귀계수의 오차 변화를 볼 수 있는 코드

#dev.off()
lasso.fit <- glmnet(x,y,family = "gaussian", alpha = 1, lambda = cv$lambda.1se)
#lasso.fit <- glmnet(x,y,family = "gaussian", alpha = 1, lambda = cv$lambda.min)
coef(lasso.fit)
lasso.pred <- predict(lasso.fit, s=cv$lambda.1se, type = "coefficients")

###
lasso.fit <- glmnet(x,y,family = "gaussian", alpha = 1, lambda = cv$lambda.min)
coef(lasso.fit)
