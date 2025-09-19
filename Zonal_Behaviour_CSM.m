%% Latitudinal Average Plot
matPlot(matPlot==-0.05)=NaN; t=tiledlayout(1,7); nexttile(1,[1,1])
addpath F:\Colorpmaps\
cols=mplHexCode({'indianred','cornflowerblue','darkkhaki'});
cols=mplHexCode({'tomato','dodgerblue','darkkhaki'});

load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\SMAP_36km_Grid_System.mat
y=Y(1,:);

for i=1:3
    clear d
    d(:,:)=matPlot(:,:,i);  d(d==0)=NaN;   d(d>=0.6)=NaN;
    clear LatCritSD LatCritAvg
    LatCritAvg=mean(d,1,'omitnan');
    LatCritSD=std(d,1,'omitnan');
    addpath F:\Matlab_Ext_Funs\Area_Bound_Plot\
    [hl,hb]=boundedline(LatCritAvg',y',LatCritSD','alpha','nan', 'gap','orientation', 'horiz');
    hb.FaceColor=cols{i};
    hl.Color=cols{i};
    hl.LineWidth=1.35;
    hold on

    vecSave(:,i,1)=LatCritAvg; vecSave(:,i,2)=LatCritSD;
end

xTik(1:2:7)=string(0:0.2:0.6); xTik(2:2:6)=repmat("",3,1);
addpath E:\1_Critical_SM\Codes\; [~,y_tik]=xyTick_Creation(xLim,yLim,xDiff,5);
y_tik(2:2:end)="";
set(gca,'GridLineStyle','--','YLim',yLim,'XLim',[0 0.6],'YTick',-50:5:50, ...
    'XTick',0:0.1:0.6,'TickDir','in','FontSize',14,'YTickLabel',y_tik, ...
    'XTickLabel',xTik,'XTickLabelRotation',0,'TickDir','out','YTickLabelRotation',0)
xlabel('\theta_c_r_i_t (m^3 m^-^3)','FontSize',14,'FontWeight','normal')
text(0.07,47.5,'(d)','FontSize',16,'FontWeight','normal','HorizontalAlignment','center')
xline(0.6,'k'); yline(yLim(2),'k'); 
grid on

text(0.35,47,'\theta_c_r_i_t^E^R^A^5','Color',cols{1},'FontSize',14,'FontWeight','bold')
text(0.35,42,'\theta_c_r_i_t^G^L^D^A^S','Color',cols{2},'FontSize',14,'FontWeight','bold')
text(0.35,37,'\theta_c_r_i_t^M^E^R^R^A^2','Color',cols{3},'FontSize',14,'FontWeight','bold')



