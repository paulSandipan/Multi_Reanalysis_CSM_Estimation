function confVar = confoundingDataClassify

% Biome Zones Data Processing
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\BiomeTypes_IGBP_Class.mat validBiomeGrid
validBiomeGrid(validBiomeGrid==9)=8;    validBiomeGrid(validBiomeGrid==14)=12;
mapBiome=[2,4,5,7,8,10,12]; uqBiome=unique(validBiomeGrid(~isnan(validBiomeGrid)));
for i=1:length(uqBiome)
    if isempty(find(mapBiome==uqBiome(i)))
        validBiomeGrid(validBiomeGrid==uqBiome(i))=NaN;
    end
end
confVar(:,1)=validBiomeGrid; clearvars -except confVar

% Koppen-Gieger Region Data Processing
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\KG_Zones_Climate_Class.mat
validKGGrid(validKGGrid==2)=1;      validKGGrid(validKGGrid==3)=1;
validKGGrid(validKGGrid==5)=4;      validKGGrid(validKGGrid==6)=4;      validKGGrid(validKGGrid==7)=4;
validKGGrid(validKGGrid==9)=8;      validKGGrid(validKGGrid==11)=8;     validKGGrid(validKGGrid==12)=8;
validKGGrid(validKGGrid==15)=14;    validKGGrid(validKGGrid==26)=25;
mapKG=[1,4,8,14,25];                uqKG=unique(validKGGrid(~isnan(validKGGrid)));
for i=1:length(uqKG)
    if isempty(find(mapKG==uqKG(i)))
        validKGGrid(validKGGrid==uqKG(i))=NaN;
    end
end
confVar(:,2)=validKGGrid; clearvars -except confVar

% Aridity Index Data Processing
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Final_Processed_Variables\AI_Vals.mat validAIgrid
thres=[0 0.03 0.2 0.5 0.65 1 max(validAIgrid,[],'omitnan')];
aiClass=NaN(length(validAIgrid),1);
for i=1:length(thres)-1
    aiClass(validAIgrid>=thres(i) & validAIgrid<thres(i+1))=i;
end
confVar(:,3)=aiClass; clearvars -except confVar


end



