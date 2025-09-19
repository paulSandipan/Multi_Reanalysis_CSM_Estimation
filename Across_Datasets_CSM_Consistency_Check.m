%% CSM Scatter Phases
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Estimated_Multimethod_CSM_Global_Scale.mat','csm')
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Selected_Models_Global_Scale.mat','modSel')
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Flags.mat
flag(flag==0)=NaN;
csm=csm.*flag;    csm(csm<0.03)=NaN;
clearvars -except t csm
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\MultiMethod_Pi_Gamma_Estimates_Global_Scale.mat', 'gammaAnn','piAnn')
lab={'\theta_c_r_i_t^ ^E^R^A^5 (m^3 m^-^3)', '\theta_c_r_i_t^ ^G^L^D^A^S (m^3 m^-^3)','\theta_c_r_i_t^ ^M^E^R^R^A^2 (m^3 m^-^3)'};
dataIdx=[1 2;1 3;2 3]; tlIdx=1:2:6;
clf; tiledlayout(2,4); labTxt={'(f)','(g)','(h)'}; 
for i=1:3
    ax=nexttile(i);
    x=csm(:,dataIdx(i,1));     x(x==0)=NaN;
    y=csm(:,dataIdx(i,2));     y(y==0)=NaN;
    idx=isnan(x) | isnan(y);        x(idx)=[];     y(idx)=[];   
    addpath F:\Projects\2_Perfm_Analysis_Rain_Data\B_Codes\FACS\
    sp=dscatterV2(x,y); 

    [r,p]=corrcoef(x,y,'Rows','complete');    roh=round(r(1,2),2);
    if p(1,2)<0.05; check=' (significant in \alpha = 0.05)';
    else; check='';end

    ols=fitlm(x,y); m=ols.Coefficients.Estimate(2); c=ols.Coefficients.Estimate(1);
    yHat=m*(0:0.01:0.6)+c;

    hold on
    plot(0:0.01:0.6,yHat,'r','LineWidth',1,'LineStyle','--')
    plot([0 0.6],[0 0.6],'--','Color','#737373','LineWidth',1.2)

    n=length(x);

    if i==1; txt={['R^2 = ',num2str(roh),check],['\theta^G^L^D^A^S_c_r_i_t = ',num2str(round(m,2)),' \times \theta^E^R^A^5_c_r_i_t + ',num2str(round(c,2)),' , n = ',num2str(n)]};
    elseif i==2;txt={['R^2 = ',num2str(roh),check],['\theta^M^E^R^R^A^2_c_r_i_t = ',num2str(round(m,2)),' \times \theta^E^R^A^5_c_r_i_t + ',num2str(round(c,2)),' , n = ',num2str(n)]};
    else;txt={['R^2 = ',num2str(roh),check],['\theta^M^E^R^R^A^2_c_r_i_t = ',num2str(round(m,2)),' \times \theta^G^L^D^A^S_c_r_i_t + ',num2str(round(c,2)),' , n = ',num2str(n)]};end
    
    text(0.0082,0.547,txt,"FontSize",12)

    xline(0.6,'k')
    yline([0.6 0.485],'k')
    set(gca,'FontSize',12,'FontWeight','normal','XLim',[0 0.6], ...
        'YLim',[0 0.6], 'XTick',0:0.1:0.6,'YTick',0:0.1:0.6, ...
        'Color',ones(1,3)*.975,'TickDir','out','TickLength',[0.005 0.005]*4)
    xlabel(lab{dataIdx(i,1)});  ylabel(lab{dataIdx(i,2)})
    pbaspect([1 1 1])
    text(-0.105,0.59,labTxt{i},'FontSize',16,'FontWeight','normal','HorizontalAlignment','center')

    addpath F:\Projects\Colorpmaps\Matplotlib\
    cMap=table2array(readtable('cet_d_protanopic_deuteranopic_bwy.csv'));
    colormap(ax,cMap);

end
