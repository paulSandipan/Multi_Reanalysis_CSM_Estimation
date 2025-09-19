function [ddTime, ddVals, params] = drydownDataPrepare(loc_id)

load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Three_DTR_Data_Sahel.mat sahelDT_ERA5 sahelDT_GLDAS sahelDT_MERRA2
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Sahel_Data_Base.mat sahelSM; sahelSM=sahelSM';

x=sahelSM(:,loc_id); x(x==0)=NaN; y=[sahelDT_ERA5(:,loc_id) sahelDT_GLDAS(:,loc_id) sahelDT_MERRA2(:,loc_id)];
clearvars -except x y

addpath F:\Projects\18_Multi_Reanlayis_dT_Application\Codes\Analyis_Computation_Codes\

t=datetime(2015,4,1):datetime(2024,3,31);   t=t(:);
inMtrx=[day(t) month(t) year(t) x y]; idx=find(isnan(x)==1); inMtrx(idx,:)=[];
dTab=table();   colHeader=["dy","mn","yr","sm","dT_ERA5","dT_GLDAS","dT_MERRA2"];
for j=1:length(colHeader) ; dTab.(colHeader(j))=inMtrx(:,j);  end
if ~isempty(dTab);  [ddTime, ddVals] = drydownIdentify(dTab); end

[~,params(1,:), ~, ~, ~, ~, ~, ~, ~, ~, ~, ~] = fit_energydTNewV2(x',y(:,1)',25);
[~,params(2,:), ~, ~, ~, ~, ~, ~, ~, ~, ~, ~] = fit_energydTNewV2(x',y(:,2)',25);
[~,params(3,:), ~, ~, ~, ~, ~, ~, ~, ~, ~, ~] = fit_energydTNewV2(x',y(:,3)',25);

end