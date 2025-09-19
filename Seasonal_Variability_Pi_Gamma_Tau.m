%% Data Processing
clear; clc

load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\MultiMethod_Pi_Gamma_Estimates_Global_Scale.mat')
gamma(:,:)=[gammaAnn gammaDJF gammaMAM gammaJJA gammaSON];  gamma(gamma==0 | gamma==1)=NaN;
pi=[piAnn piDJF piMAM piJJA piSON]; 

load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Frequency_Regime_Transtioning.mat','tau')
tauSave=tau; tau=[];
for i=1:5; tau(:,end+1:end+3)=squeeze(tauSave(:,:,i));end
data(:,:,1)=gamma; data(:,:,3)=pi; data(:,:,2)=tau; 

load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_System_Files\Valid_SMAP_Pixel_Loc.mat SMAP_XY_Valid
y=SMAP_XY_Valid(2,:)';

clearvars -except tau pi gamma y data

%% Plotting
yLim=[0.3 1; -0.05 0.3; 0.75 1]; 
yDiff=[0.15 0.1 0.05]; 
yTikStrt=[0.4 0 0.65]; 
labBandLim(:,:,1)=[0.5 15.5;0.3 0.3; -0.15 -0.15; 0.785 0.785]; 
xLabYcord = [0.35 -0.025 0.7675 ];
t=tiledlayout(3,3);   tlIdx=[1 2;4 5;7 8];

for j=1:2
for i=1:3
    if i==1 ; tlt={'Northern Hemisphere','Southern Hemisphere'}; else; tlt={'',''}; end
    if j==1;  yLab={'Persistence of WLR (\gamma)','Shifting Potential (\tau)','Regime Similarity (\pi)'};
    else; yLab={'','',''}; end

    if j==1; idx=find(y<0); elseif j==2; idx=find(y>0); end
    if i~=3
        fCols=mplHexCode({'tomato','dodgerblue','darkkhaki'});
    else
        fCols=mplHexCode({'goldenrod','lightslategray','darkturquoise'});
    end
    boxData=data(:,:,i);   boxData(idx,:)=NaN;
    seasonalMetricBoxPlot(boxData,tlIdx(i,j),yLim(i,:),yDiff(i),yTikStrt(i),yLab{i}, ...
        labBandLim([1,i+1],:),xLabYcord(i),tlt{j},fCols);
    if i==3; nexttile(tlIdx(i,j)); yline(0.785); end
end
end
t.Padding='loose'; t.TileSpacing='compact';

% Text Inserting
fCols=mplHexCode({'tomato','dodgerblue','darkkhaki'});
nexttile(1)
text(0.8,0.58,'\gamma_E_R_A_5','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.52,'\gamma_G_L_D_A_S','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.46,'\gamma_M_E_R_R_A_2','Color',fCols(3),'FontSize',14,'FontWeight','bold')

nexttile(4)
text(0.8,0.28,'\tau_E_R_A_5','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.25,'\tau_G_L_D_A_S','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.22,'\tau_M_E_R_R_A_2','Color',fCols(3),'FontSize',14,'FontWeight','bold')

fCols=mplHexCode({'goldenrod','lightslategray','darkturquoise'});
nexttile(7)
text(0.8,0.855,'\pi_E_R_A_5_&_G_L_D_A_S','Color',fCols(1),'FontSize',14,'FontWeight','bold')
text(0.8,0.83,'\pi_E_R_A_5_&_M_E_R_R_A_2','Color',fCols(2),'FontSize',14,'FontWeight','bold')
text(0.8,0.805,'\pi_M_E_R_R_A_2_&_G_L_D_A_S','Color',fCols(3),'FontSize',14,'FontWeight','bold')

