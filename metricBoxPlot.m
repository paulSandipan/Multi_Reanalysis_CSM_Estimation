function ax = metricBoxPlot(inVec,tlLoc,yLim,yDiff,yTikStrt,yLab, ...
    labBandLim,xLabYcord,tlt,fCols)

% Process confounding variable data
confVar = confoundingDataClassify;

boxData1 = DependentVarBoxDataProcess (confVar(:,3),inVec);
boxData2 = DependentVarBoxDataProcess (confVar(:,1),inVec);
boxData3 = DependentVarBoxDataProcess (confVar(:,2),inVec);
boxData=[boxData1 boxData2 boxData3];

% Plotting
ax=nexttile(tlLoc,[1 7]);
for k=1:3
    kData=NaN(size(boxData));   kData(:,k:3:end)=boxData(:,k:3:end);
    boxchart(kData,'BoxFaceColor',fCols{k},'MarkerStyle','none', ...
        'WhiskerLineColor',fCols{k},'WhiskerLineStyle','--', ...
        'BoxEdgeColor',ones(1,3)*0.05,'BoxMedianLineColor',fCols{k}, ...
        'LineWidth',1,'notch','off')
    hold on
end

xTikLab={'HA','A','SA','DSH','SH','H','EBF','DBF','MF','OSH','SAV','GRA','CRO','TROP','DRY','STROP','TEMP','CONT'};
xLnStrt=3.5;    xLoc=2:3:54;    xLnIntv=3;  

% Plot asthetics settings
set(gca,'TickDir','out','TickLength',[0.005 0.005],'FontSize',14,'XTickLabel','','YLim',yLim,'YTick',yTikStrt:yDiff:yLim(2),'XTick','')
ylabel(yLab,'FontSize',14,'FontWeight','normal')
area(labBandLim(1,:),labBandLim(2,:),yTikStrt,'FaceColor','#f0f0f0','EdgeColor','none')
xline([labBandLim(1,2), xLnStrt:3:labBandLim(1,2)]); 
yline([yLim(2) yTikStrt yLim(1)]); 
for i=1:length(xLoc)
text(xLoc(i),xLabYcord,xTikLab{i},'FontSize',14,'FontWeight','normal','HorizontalAlignment','center')
end
title(tlt,'FontSize',18,'FontWeight','normal')

end



