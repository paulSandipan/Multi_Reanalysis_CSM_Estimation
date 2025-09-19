clear; clc
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Sahel_Data_Base.mat

locs=[1214 1287 1325]; cols={'#F08080','#6495ED','#969696','#40E0D0','#737373'};
dt=datetime(2015,4,1):datetime(2024,3,31); clear dtTik;
dtTik=[]; for j=2015:2023; dtTik(end+1)=find(dt==datetime(j,12,31)); end
clf; t=tiledlayout(5,8); t.TileSpacing='tight'; t.Padding='compact'; tlLoc=1:8:17;

xLoc=[ datetime(2016,5,15) datetime(2016,5,15) datetime(2016,5,15) datetime(2016,5,15)
       datetime(2016,5,15) datetime(2016,5,8)  datetime(2016,5,15) datetime(2016,4,14)
       datetime(2016,5,15) datetime(2016,5,15) datetime(2016,5,15) datetime(2016,5,15)];
yLoc=[ 0.19 0.15 0.19 0.43
       0.14 0.09 0.14 0.085
       0.09 0.09 0.09 0.43]-0.005;
figNum={'(a)','(b)','(c)'};

for i=1:length(locs)
    xy=round(abs(sahelXY(locs(i),:)),2); gamma=round(sahelData(locs(i),1),2); 
    sm=sahelSM(locs(i),:); sm(sm==0 | sm>0.55)=NaN; thres=sahelData(locs(i),3);
    tau=round(sahelData(locs(i),2),2); nt=round(length(find(isnan(sm)==0))*tau,0);
    elrPlot=sm; elrPlot(sm<thres)=NaN;  wlrPlot=sm; wlrPlot(sm>=thres)=NaN;  

    % Timeseries plotting
    nexttile(tlLoc(i),[1 2]); hold on
    idxStart=find(dt==datetime(2016,3,27)); idxEnd=find(dt==datetime(2016,5,15));
    dtVec=dt(idxStart:idxEnd); smVec=sm(idxStart:idxEnd); 
    addpath F:\Projects\24_TWP_Regime_Prop_Relation\Processing_Codes\
    smFull = InterTimeSeriesSMv2 (smVec);  smFullSmooth=movmean(smFull,3);

    area([dtVec(1) dtVec(end)+day(1)],[0.45 0.45],'FaceColor',cols{2},'EdgeColor','none','FaceAlpha',0.14)
    area([dtVec(1) dtVec(end)+day(1)],[thres thres],'FaceColor','w','EdgeColor','none','FaceAlpha',1)
    area([dtVec(1) dtVec(end)+day(1)],[thres thres],'FaceColor',cols{1},'EdgeColor','none','FaceAlpha',0.14,'BaseValue',0.05)

    lw=2; indTras=[];
    for k=1:length(smFullSmooth)-1
        if smFullSmooth(k)<thres && smFullSmooth(k+1)<thres; lc=cols{1};
        elseif smFullSmooth(k)>=thres && smFullSmooth(k+1)>=thres; lc=cols{2};
        else; lc=cols{3};  indTras(end+1:end+2)=[k k+1];
        end
        plot(dtVec(k:k+1),smFullSmooth(k:k+1),'LineWidth',lw,'Color',lc)
    end
    msz=40; mfa=1; indTras(1:4)=[];
    indWLR=find(smFullSmooth<thres); scatter(dtVec(indWLR),smFullSmooth(indWLR),msz, ...
        'Marker','o','MarkerFaceColor',cols{1},'MarkerFaceAlpha',mfa,'MarkerEdgeColor','none')
    indELR=find(smFullSmooth>=thres); scatter(dtVec(indELR),smFullSmooth(indELR),msz, ...
        'Marker','o','MarkerFaceColor',cols{2},'MarkerFaceAlpha',mfa,'MarkerEdgeColor','none')
    scatter(dtVec(indTras),smFullSmooth(indTras),msz,'Marker','o','MarkerFaceColor',cols{3}, ...
       'MarkerFaceAlpha',mfa,'MarkerEdgeColor','none')

    set(gca,'YLim',[0.05 0.45],'XTick',[dtVec(4):8:dtVec(end)],'XLim',[dtVec(2) dtVec(end)+day(1)], ...
        'YTick',0:0.1:0.5, 'FontSize',10,'TickDir','out','Box','off','Color',ones(1,3)*0.975)
    yline(thres,'LineWidth',1.5,'Color','#525252','LineStyle','--'); 
    yline([0.45 0.05]); xline([dtVec(2) dtVec(end)+day(1)]); 
    ylabel('Soil Moisture (m^3m^{-3})','FontSize',11); 
    
    n=length(find(isnan(smFullSmooth)==0)); 
    regInfo1=[length(indWLR) length(indELR) length(indTras)];
    regInfo2=round([length(indWLR) length(indELR) length(indTras)]/n,2);

    text(xLoc(1,i),yLoc(1,i),['$ \gamma_{WLR}=',num2str(regInfo2(1)),'$'],'FontSize',12,'Color',cols{1},'HorizontalAlignment','right','Interpreter','latex')
    text(xLoc(2,i),yLoc(2,i),['$ \gamma_{ELR}=',num2str(regInfo2(2)),'$'],'FontSize',12,'Color',cols{2},'HorizontalAlignment','right','Interpreter','latex')
    text(xLoc(3,i),yLoc(3,i),['$ \tau=',num2str(regInfo2(3)),'$'],'FontSize',12,'Color',cols{5},'HorizontalAlignment','right','Interpreter','latex')
    text(xLoc(i,4),yLoc(i,4),['$ \rm{LON:',num2str(xy(1)), '^oW, \; LAT:',num2str(xy(2)),'^oN} $'],'FontSize',8,'Color','k','HorizontalAlignment','right','Interpreter','latex')
    text(datetime(2016,3,29),0.41,figNum{i},'FontSize',13,'Color','k','HorizontalAlignment','left')
    text(datetime(2016,5,18),thres,'$ \theta_{crit} $','Color','#737373','HorizontalAlignment','center','Interpreter','latex','FontSize',12); 
    text(datetime(2016,5,13),-0.00005,'2016','FontSize',10)

    if i==1 
    text(datetime(2016,3,29),0.16,'Water-Limited Regime (WLR)','Color',cols{1},'HorizontalAlignment','left','FontSize',10)
    text(datetime(2016,3,29),0.12,'Energy-Limited Regime (ELR)','Color',cols{2},'HorizontalAlignment','left','FontSize',10)
    text(datetime(2016,3,29),0.08,'Regime Shifting','Color',cols{5},'HorizontalAlignment','left','FontSize',10)
    end

end

nexttile(3,[3 1]); hold on;
x1=0.1; x2=0.18; y1=0.91; y2=0.53; lw=2; ls='-';
plot([x2 x2],[y1 y2],'Color','k','LineWidth',lw,'LineStyle',ls); 
plot([x1 x2],[y1 y1],'Color','k','LineWidth',lw,'LineStyle',ls); 
plot([x1 x2],[y2 y2],'Color','k','LineWidth',lw,'LineStyle',ls); 

x1=0.1; x2=0.175; y1=0.06; y2=0.45;
plot([x2 x2],[y1 y2],'Color','k','LineWidth',lw,'LineStyle',ls); 
plot([x1 x2],[y1 y1],'Color','k','LineWidth',lw,'LineStyle',ls); 
plot([x1 x2],[y2 y2],'Color','k','LineWidth',lw,'LineStyle',ls); 

text(0.28,0.72,{['Different Persistences but'], ['Similar Shifting Potential']},'FontSize',12 ...
            ,'FontWeight','bold','HorizontalAlignment','center','Rotation',90); 
text(0.28,0.255,{['Similar Persistences but'], ['Different Shifting Potential']},'FontSize',12, ...
    'FontWeight','bold','HorizontalAlignment','center','Rotation',90);

set(gca,'XLim',[0 1],'YLim',[0 1],'XColor','none','YColor','none','Color','none')