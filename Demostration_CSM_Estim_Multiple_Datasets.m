clear; clc; clf

load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Sahel_Data_Base.mat sahelCSM
loc_id=4061; thres=sahelCSM(loc_id,:); prod={'ERA5','GLDAS','MERRA2'};
[ddTime, ddVals, params] = drydownDataPrepare(loc_id); 
t=tiledlayout(4,8); t.TileSpacing='compact'; t.Padding='compact';  nexttile(1,[2 2]); hold on;
cols={'#228B22','#6495ED','#CD5C5C',}; yLoc=[1.4 15 1.4]; xLoc=[0.31 0.32 0.17];

xi = [0.0 0.5 0.5 0.0]; yi = [20 20 24 24]; zi = [0 1 1 0];
pt=patch(xi,yi,zi); pt.FaceAlpha=0.45;  pt.EdgeColor='none';
addpath F:\Colorpmaps\ColorBrewer_v2\cbrewer2\; 
cMap1=(cbrewer2('BrBG'));  cMap2=(cbrewer2('RdBu')); cMap=flip([flip(cMap2(132:end-5,:)); flip(cMap1(5:124,:))]); colormap(cMap)

for i=1:3
    x=ddVals(:,1); y=ddVals(:,i+1); y(y>19)=NaN;
    scatter(x, y, 40,'MarkerEdgeColor',cols{i},'LineWidth',1,'MarkerEdgeAlpha',0.6)
end

for i=1:3
    x=ddVals(:,1); y=ddVals(:,i+1); y(y>19)=NaN;
    pELR=median(y(x>=thres(i)),'omitmissing'); pWLR=median(y(x<=prctile(x,1)),'omitmissing'); 
    if i==1; pWLR=pWLR+2.4; pELR=pELR-0.1; end; if i==2; pWLR=pWLR-0.8; end
    plot([thres(i) prctile(x,99.5)],[pELR pELR],'LineWidth',2,'Color',cols{i},'LineStyle','-')
    plot([prctile(x,1) thres(i)],[pWLR pELR],'LineWidth',2,'Color',cols{i},'LineStyle','-')
    plot([thres(i) thres(i)],[0 pELR],'LineWidth',2,'Color',cols{i},'LineStyle','--')
    bc='none';
    text(xLoc(i),yLoc(i)-0.45,['$ (', num2str(round(thres(i),2)),'\; \rm{m^3m^{-3}}) $'], ...
        'Interpreter','latex','FontSize',13,'HorizontalAlignment','center','Color',cols{i},'BackgroundColor',bc);
    text(xLoc(i),yLoc(i)+0.7,['$ \theta_{crit}^{',prod{i},'} $'], ...
        'Interpreter','latex','FontSize',13,'HorizontalAlignment','center','Color',cols{i},'BackgroundColor',bc);
end

set(gca,'FontSize',14,'TickDir','out','Box','off','XLim',[0.05 0.44],'YLim',[0 24],'Color',ones(1,3)*0.98, ...
    'TickLength',[0.02 0.02],'XTick',0:0.1:0.4,'YTick',0:5:20)
xline(0.44); yline([24 20])

xlabel('Soil Moisture (m^3 m^{-3})','FontSize',15); 
ylabel('Diurnal Soil Temperature Range (K)','FontSize',15);

text(0.115,22,{['Water-Limited'],['Regime']},'HorizontalAlignment','center','FontSize',14,'FontWeight','bold','Color','w')
text(0.37,22,{['Energy-Limited'],['Regime']},'HorizontalAlignment','center','FontSize',14,'FontWeight','bold','Color','w')

text(0.24,18.5,{['Progression of'],['Drydown']},'FontSize',12,'FontWeight','bold','Color',ones(1,3)*0.3,'HorizontalAlignment','center')
annotation('arrow',[.2 .12]-0.011,[.890 .89]-0.023,'LineWidth',1,'Color',ones(1,3)*0.3)
    
