clear;clc
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\MultiMethod_Pi_Gamma_Estimates_Global_Scale.mat', 'gammaAnn','piAnn')
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\MultiMethod_Tipping_Point_Estimates_Global_Scale.mat', 'phiAnn')
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Frequency_Regime_Transtioning.mat','tau')
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Estimated_Multimethod_CSM_Global_Scale.mat
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Flags.mat

flag(flag==0)=NaN;  csm=csm.*flag;   
data(:,:,1)=csm; data(:,:,2)=gammaAnn; data(:,:,4)=piAnn; data(:,:,3)=squeeze(tau(:,:,1));

yLim=[-0.1 0.6;0.3 1; -0.04 0.25; 0.75 1]; 
yDiff=[0.2 0.2 0.1 0.05]; 
yTikStrt=[0 0.4 0 0.75]; 
yLab={'Critical Soil Moisture (\theta_c_r_i_t)','Persistence of WLR (\gamma)',...
    'Shifting Potential (\tau)','Regime Similarity (\pi)',};
labBandLim(:,:)=[0.5 54.5;-0.1 -0.1;0.3 0.3; -0.15 -0.15; 0.785 0.785]; 
xLabYcord = [-0.05 0.35 -0.02 0.7675];
tlt={'a: Fraction of Time Spent in Water Limited Regime',...
    'b: Binary Regime Classification Efficency','c: Tipping Potential'};

t=tiledlayout(4,8); tlLoc=1:8:32;

for i=1:4
    addpath F:\Projects\Colorpmaps\;
    if i~=4
        fCols=mplHexCode({'tomato','dodgerblue','darkkhaki'}); 
    else
        fCols=mplHexCode({'goldenrod','lightslategray','darkturquoise'});
    end
    metricBoxPlot(data(:,:,i),tlLoc(i),yLim(i,:),yDiff(i),yTikStrt(i),yLab{i}, ...
        labBandLim([1,i+1],:),xLabYcord(i),'',fCols);
    if i==4; yline(0.785);yticks(0.8:0.1:1); end
end


t.Padding='compact'; t.TileSpacing='compact';

% Text Inserting
fCols=mplHexCode({'tomato','dodgerblue','darkkhaki'});

nexttile(1,[1 7])
text(0.8,0.53,'\theta_c_r_i_t^E^R^A^5','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.41,'\theta_c_r_i_t^G^L^D^A^S','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.3,'\theta_c_r_i_t^M^E^R^R^A^2','Color',fCols(3),'FontSize',14,'FontWeight','bold')

nexttile(9,[1 7])
text(0.8,0.61,'\gamma_E_R_A_5','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.53,'\gamma_G_L_D_A_S','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.46,'\gamma_M_E_R_R_A_2','Color',fCols(3),'FontSize',14,'FontWeight','bold')

nexttile(17,[1 7])
text(0.8,0.23,'\tau_E_R_A_5','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.195,'\tau_G_L_D_A_S','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.165,'\tau_M_E_R_R_A_2','Color',fCols(3),'FontSize',14,'FontWeight','bold')


%fCols=mplHexCode({'darkturquoise','deeppink','lightslategray'});
fCols=mplHexCode({'goldenrod','lightslategray','darkturquoise'});
nexttile(25,[1 7])
text(0.8,0.855,'\pi_E_R_A_5_-_G_L_D_A_S','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.83,'\pi_E_R_A_5_-_M_E_R_R_A_2','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.805,'\pi_M_E_R_R_A_2_-_G_L_D_A_S','Color',fCols(3),'FontSize',14,'FontWeight','bold')







