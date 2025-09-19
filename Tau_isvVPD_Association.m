%% Tau - sigma(VPD) & sigma (dTs) relation
clear; clc
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Intra_Seasonal_Variability_VPD_dT.mat','isvVar')
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Frequency_Regime_Transtioning.mat','tau')

txt1={['Low \tau, High \sigma^2_{VPD} or \sigma^2_{dTs}'],...
    ['Weak Land Control, Stable Interaction'],['Predictable & Persistent Regime']};
txt2={['Moderate \tau, High \sigma^2_{VPD} or \sigma^2_{dTs}'],...
    ['Substantial Land Contol'], ['Dynamic Interaction']};
txt3={['High \tau, Low \sigma^2_{VPD} or \sigma^2_{dTs}'],...
    ['Atmosphere-controlled']};
cols={'#268cdd','#f57729','#49db40','#c05cfb'};

t=tiledlayout(2,3); xBands=0.027:0.024:0.4; dx=0.005; yLim=[12 4]; yDiff=[3 1]; tlLoc=[1 4];

for i=1:2
    nexttile(tlLoc(i)); hold on;  scatter(tau,isvVar(:,i),'.','MarkerEdgeColor','#d9d9d9')
    m1=prctile(tau,20); plot([m1 m1],[0 yLim(1)],'LineStyle','--','LineWidth',1,'Color','#ff7f00'); 
    m2=prctile(tau,80); plot([m2 m2],[0 yLim(1)],'LineStyle','--','LineWidth',1,'Color','#ff7f00');
    if i==2
        text(m1-0.005,3.72,'Drier \leftarrow', 'FontSize',12,'Color',cols{4},'HorizontalAlignment','right','FontWeight','b'); 
        text(m1+(m2-m1)/2,3.72,'Transitional', 'FontSize',12,'Color','#3baa32','HorizontalAlignment','center','FontWeight','b');
        text(m2+0.005,3.72,'\rightarrow Wetter', 'FontSize',12,'Color',cols{1},'FontWeight','b','HorizontalAlignment','left');
        text(m1+(m2-m1)/2,3.42,'Climatic Setup', 'FontSize',12,'Color','k','HorizontalAlignment','center','FontWeight','b');
    end
    m=prctile(isvVar(:,i),50); plot([0 0.4],[m m],'LineStyle','--','LineWidth',1,'Color','#ff7f00'); 
    for j=1:length(xBands)-1
        idx=find(tau>=xBands(j) & tau<=xBands(j+1)); stat=prctile(isvVar(idx,i),[10 25 50 75 90]);
        xMid=(xBands(j)+xBands(j+1))/2;
        plot([xMid xMid],stat([1,5]),'Color','k','LineWidth',1.5,'LineStyle','--')
        x = [xMid-dx xMid+dx xMid+dx xMid-dx]; y = [stat(2) stat(2) stat(4) stat(4)]; p=patch(x,y,'w'); 
        p.LineWidth=1.5; p.EdgeColor='b'; p.EdgeAlpha=0.8; p.FaceColor='#deebf7'; 
        scatter(xMid,stat(3),90,'filled','_','MarkerEdgeColor','r','LineWidth',1.5)
        scatter([xMid xMid],stat([1 5]),90,'filled','MarkerEdgeColor','k','LineWidth',1.5,'Marker','_')
        med(j,:,i)=stat(2:4);
    end
    if i==1; ylabel('Intra-seasonal \sigma^2_{VPD} (kPa^2)'); text(-0.062,12,'(a)','FontSize',18);
    else; ylabel('Intra-seasonal \sigma^2_{dTs} (K^2)'); text(-0.054,3.95,'(b)','FontSize',18); end
    set(gca,'FontSize',14,'XLim',[0 0.4],'XTick',0:0.1:0.4,'YLim',[0 yLim(i)],'YTick',0:yDiff(i):yLim(i),'TickDir','out')
    yline(yLim(i),'Alpha',1);  xline(0.4,'Alpha',1); pbaspect([1.5 1 1])
    xlabel('Regime Shifting Potential (\tau)')
    if i==1
        text(0.1815,10.73,txt1,"FontSize",10); text(0.1815,8.15,txt2,"FontSize",10); 
        text(0.1815,5.95,txt3,"FontSize",10)
        plot([0.18 0.395],[9 9]+0.45,'LineStyle',':','Color','k','LineWidth',0.3)
        plot([0.18 0.395],[9 9]-2.03,'LineStyle',':','Color','k','LineWidth',0.3)
    end

end
ylabel(t,'Responsiveness to Land Feedback','FontSize',15)

axes('Position',[0.23 0.312 0.068 0.12]); yLoc=0.49; txt={'Lower','Middle','Upper'};
for i=1:3; scatter(med(:,i,1),med(:,i,2),30,'MarkerEdgeColor',cols{i},'LineWidth',1); hold on; 
    text(2.75,yLoc,txt{i},'FontSize',10,'Color',cols{i}); yLoc=yLoc-0.18;
end
set(gca,'XLim',[0.2 4],'YLim',[0 1.3],'TickDir','out','FontSize',11); yline(1.3,'Alpha',1);  xline(4,'Alpha',1); 
xlabel('Q (\sigma^2_{VPD})'); ylabel('Q (\sigma^2_{dTs})');

