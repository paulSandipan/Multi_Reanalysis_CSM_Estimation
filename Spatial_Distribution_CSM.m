clear; clc

% Load the CSM & Model Select datasets
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Estimated_Multimethod_CSM_Global_Scale.mat','csm')
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Selected_Models_Global_Scale.mat','modSel')
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Flags.mat
flag(flag==0)=NaN;  csm=csm.*flag;    
modSel(modSel==0)=NaN; modSel=modSel.*flag; modSel(modSel~=2)=NaN; modSel(modSel==2)=-0.05; 
csm(isnan(csm))=modSel(isnan(csm));

flagSave=flag; flag=NaN(size(flagSave)); flag(isnan(flagSave))=1;
data=[csm flag];

% Load the grid system files
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\SMAP_36km_Grid_System.mat 
x=X(:,1); y=Y(1,:);
dummyVar=NaN(length(x)*length(y),size(data,2));
dummyVar(valid_ind,:)=data;

% Convert in the regular grid system
matPlot=NaN(length(x),length(y),size(data,2));
row=length(x); col=length(y);
for j=1:size(matPlot,3)
    colIdx=1;
    for k=1:row
        matPlot(k,:,j)=[dummyVar(colIdx:colIdx+col-1,j)];
        colIdx=colIdx+col;
    end
end

[intrpX,interpY]=meshgrid(double((-180:2:180)'),double(-90:2:90));
flagMtrx=interp2(X',Y',matPlot(:,:,4)',intrpX,interpY,"nearest");
flagVec=[reshape(intrpX,[],1) reshape(interpY,[],1) reshape(flagMtrx,[],1)];

clearvars -except matPlot data x y flagVec


%% Start Plotting CSM

% Load the land area shapefile
landPoly = shaperead('F:\Projects\PhD_3_Multimethod_CSM_Estimation\Datasets\Land_Area.shp');

clf; t=tiledlayout(3,6); tlIdx=1:6:7*6;
tlt=["(a)"; "(b)"; "(c)"];

% Set the X & Y & Z limits and ticks
xLim=[-140 180];  xDiff=20;    yLim=[-50 50];  yDiff=20;
addpath F:\Colorpmaps\Matplotlib\
cMap=flipud(table2array(readtable('cet_d_rainbow_bgymr.csv')));
cMap=[1 1 1; cMap(15:end,:)]; 
%cMap=flip(parula(48)); cMap=[1 1 1; cMap];
addpath F:\Projects\PhD_1_CSM_Estimation\Codes\
[x_tik, y_tik] = xyTick_Creation(xLim,yLim,xDiff,yDiff);


boxName={'WestUSA_v2','EastBrazil','Sahel','AfricanWoodySavanna','India','NorthAustrial'};
path='F:\Projects\18_Multi_Reanlayis_dT_Application\Data\BoxSelectionsV2\';
boxTxt={'W. USA','E. Brazil','Sahel','S. Africa','India','Australia'};

%  Distribution Map of CSM
for i=1:3
    ax=nexttile(tlIdx(i),[1 4]); axesm mercator
    mapshow(landPoly,'FaceColor',ones(1,3)*0.9,'EdgeColor','#737373'); hold on
    m=pcolor(x,y,matPlot(:,:,i)');   m.EdgeAlpha=0;
    xx=flagVec(:,1); yy=flagVec(:,2);
    idx=find(isnan(flagVec(:,3))==1); xx(idx)=[]; yy(idx)=[];
    s=scatter(xx,yy,20,".",'MarkerEdgeColor','k','LineWidth',0.1);
    %rotate(s,[1 1 0],45)
    set(ax,'TickDir','out','Color',ones(1,3)*0.98,'FontSize',12,'Box','off', ...
        'XLim',xLim,'YLim',yLim,'XTickLabel',x_tik,'YTickLabel',y_tik, ...
        'TickLength',[0.0 0.0],'XTick',xLim(1):xDiff:xLim(2), ...
        'YTick',yLim(1):yDiff:yLim(2),'GridColor',[99,99,99]/1000, ...
        'GridAlpha',0.5,'CLim',[-0.05 0.6],'Layer','bottom', ...
        'Colormap',cMap,'GridLineStyle',':','yTickLabelRotation',0, ...
        'xTickLabelRotation',45)  
    if i~=3; xticklabels(''); end
    text(-137,42,tlt{i},'FontSize',18)
    grid on;    xline(xLim(2)); yline(yLim)

    for kk=1:length(boxName)
        roi=[path, boxName{kk} '.shp'];
        mapshow(roi,'FaceColor','none','EdgeColor','k','LineStyle','--')
    end
    for kk=1:length(boxName); text(-120,-30,boxTxt{kk},'FontSize',11); end


end

t.Padding='compact'; t.TileSpacing='compact';



% Load the CSM & Model Select datasets
load('F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Estimated_Multimethod_CSM_Global_Scale.mat','csm')
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\Flags.mat
flag(flag==0)=NaN; csm=csm.*flag;    csm(csm<0.03)=NaN;

boxName={'WestUSA_v2','NorthAustrial','EastBrazil','India','Sahel','AfricanWoodySavanna'};
path='F:\Projects\18_Multi_Reanlayis_dT_Application\Data\BoxSelectionsV2\';
boxTxt={'W. USA','Australia','E. Brazil','India','Sahel','S. Africa'};

xLoc=[0.138 0.428 0.28  0.405, 0.25 0.288];
yLoc=[0.77  0.698 0.418 0.415, 0.23 0.08];
dx=0.04; dy=0.1;

addpath F:\Projects\Colorpmaps\; cols=mplHexCode({'tomato','dodgerblue','darkkhaki'});

load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_System_Files\Valid_SMAP_Pixel_Loc.mat SMAP_XY_Valid
x=SMAP_XY_Valid(1,:)';  y=SMAP_XY_Valid(2,:)';

for i=1:length(boxName)

    roi=[path, boxName{i} '.shp'];
    addpath F:\Projects\PhD_3_Multimethod_CSM_Estimation\Codes\Figure_Making_Global_Scale\
    [roi_data,roi_grid_loc] = FindDataInPolygonV2(x,y,csm',roi);

    axes('Position',[xLoc(i), yLoc(i), dx, dy])

    for k=1:3
        boxData=NaN(size(roi_data')); boxData(:,k)=roi_data(k,:);
        boxchart(boxData,'BoxFaceColor',cols(k),'MarkerStyle','none', ...
            'WhiskerLineColor',cols{k},'WhiskerLineStyle','--', ...
            'BoxEdgeColor',ones(1,3)*0.05,'BoxMedianLineColor',cols{k}, ...
            'LineWidth',1,'notch','off','BoxWidth',0.55)
        hold on
    end
    set(gca,'XTickLabel','','YLim',[0 0.5],'Box','on','YTickLabelRotation', 90); 
end

