
% PLots the gause courve of the 

close all
fig figure 
x=-.3:1/100:.5
f=exp(-80*(x-0.1).^2)

plot(x,f)
xline(0.3)
xline(0)
yline(0)
ylim([-.2,1.2])
saveas(fig,'Figure_raw.pdf')