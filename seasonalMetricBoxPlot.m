function ax = seasonalMetricBoxPlot(inVec,tlLoc,yLim,yDiff,yTikStrt,yLab, ...
    labBandLim,xLabYcord,tlt,fCols)

boxData = inVec;

% Plotting
ax=nexttile(tlLoc);
for k=1:3
    kData=NaN(size(boxData));   kData(:,k:3:end)=boxData(:,k:3:end);
    boxchart(kData,'BoxFaceColor',fCols{k},'MarkerStyle','none', ...
        'WhiskerLineColor',fCols{k},'WhiskerLineStyle','--', ...
        'BoxEdgeColor',ones(1,3)*0.05,'BoxMedianLineColor',fCols{k}, ...
        'LineWidth',1,'notch','off')
    hold on
end

xTikLab={'ANN','DJF','MAM','JJA','SON'};
xLnStrt=3.5;    xLoc=2:3:15;    xLnIntv=3;  

% Plot asthetics settings
set(gca,'TickDir','out','TickLength',[0.01 0.01],'FontSize',14,'XTickLabel','','YLim',yLim,'YTick',yTikStrt:yDiff:yLim(2),'XTick','')
ylabel(yLab,'FontSize',15,'FontWeight','normal')
area(labBandLim(1,:),labBandLim(2,:),yTikStrt,'FaceColor','#f0f0f0','EdgeColor','none')
xline([labBandLim(1,2), xLnStrt:xLnIntv:labBandLim(1,2)]); 
yline([yLim(2) yTikStrt yLim(1)]); 
for i=1:length(xLoc)
text(xLoc(i),xLabYcord,xTikLab{i},'FontSize',14,'FontWeight','normal','HorizontalAlignment','center')
end
title(tlt,'FontSize',16,'FontWeight','normal')

end



