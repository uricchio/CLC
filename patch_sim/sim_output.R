library(ggplot2)
library(cowplot)

# compare Taylor expansions for Pa and Pl (adult and larval phenotypes) at equilibrium

read.csv("~/projects/lifeCycTherm/patch_sim/simData/CompPA.csv",header=F)->compPA
read.csv("~/projects/lifeCycTherm/patch_sim/simData/CompPL.csv",header=F)->compPL

plA<-ggplot(data=compPA,aes(V1,V2))+theme_classic()+geom_line(col='red',size=1)+
  xlab(expression(italic(rho)))+ylab(expression(italic(bar(P["A,1"]))))+theme(text = element_text(size = 20),axis.text = element_text(size=12))
plA<-plA + geom_line(data=compPA,aes(V1,V3),col='red',lty=2)
plA

plB<-ggplot(data=compPL,aes(V1,V2))+theme_classic()+geom_line(col='blue',size=1)+
  xlab(expression(italic(rho)))+ylab(expression(italic(bar(P["L,1"]))))+theme(text = element_text(size = 20),axis.text = element_text(size=12))
plB<-plB + geom_line(data=compPL,aes(V1,V3),col='blue',lty=2)
plB

compApproxFull<-plot_grid(plA,plB,labels=c("A","B"))

ggsave("~/projects/lifeCycTherm/figures/compApproxFull.pdf",compApproxFull,height=3,width=8)

# compare model results to simulations

read.csv("~/projects/lifeCycTherm/patch_sim/simData/CompSim.csv",header=F)->compSim

get_data<-function(rho) {
    if (rho == 0) {
      read.csv(paste("~/projects/lifeCycTherm/patch_sim/simData/sim_log.0.0.txt",sep=''))->data
    } else {
      read.csv(paste("~/projects/lifeCycTherm/patch_sim/simData/sim_log.",rho,".txt",sep=''))->data
    }
    plot(data$p1larvalVar,type='o',ylim=c(-0.5,6))
    lines(data$p2larvalVar,type='o',col='red')
    meanp1<-mean(data$p1larvalMean[data$cycle > 11000])
    meanp2<-mean(data$p2larvalMean[data$cycle > 11000])
    
    return(c(meanp1,meanp2))
}

mean_p1<-c()
mean_p2<-c()

for (rho in seq(-9,9,1)) {
  means<-get_data(rho/10)
  mean_p1<-c(mean_p1, means[1])
  mean_p2<-c(mean_p2, means[2])
}

means<-data.frame(pL=c(mean_p1,mean_p2),model = c(rep("population 1",19),rep("population 2",19)), rho=rep(seq(-0.9,0.9,0.1),2))

plA<-ggplot(data=compSim,aes(V1,V2))+theme_classic()+geom_line(col='gray25',size=1,lty=2)+
  xlab(expression(italic(rho)))+ylab(expression(italic(bar(P["L"]))))+theme(text = element_text(size = 20),axis.text = element_text(size=12))
plA<-plA + geom_line(data=compSim,aes(V1,V3),col='red',size=1,lty=2)
plA<-plA + geom_smooth(data=means,aes(rho,pL,color=model),method='lm')+scale_color_manual(values=c("gray25","red"))
plA<-plA + geom_point(data=means,aes(rho,pL,color=model),alpha=0.5,size=2)+scale_color_manual(values=c("gray25","red"))+labs(color="population")
plA

ggsave("~/projects/lifeCycTherm/figures/compSimModel.pdf", plA, height =3, width=8)

# FST

read.csv("~/projects/lifeCycTherm/patch_sim/simData/sim_log.0.99.txt")->testModel
