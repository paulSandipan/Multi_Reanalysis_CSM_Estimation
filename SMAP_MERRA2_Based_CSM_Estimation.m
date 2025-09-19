clear; clc; tic 

% Gridwise SM timeseries matrix
load Valid_SMAP_SM_TimeSeries.mat validSM

% Gridwise dT timeseries matrix
load Valid_MERRA2_dT_TimeSeries.mat dT_MERRA2

pathOut='/storage_nfsshare/sandipanp/Project_Analysis_Files/18_Multi_Reanlayis_dT_Application/';
outFileName='CSM_Estimation_dT_MERRA2.mat';

CSM_Estimation(validSM, dT_MERRA2, pathOut,outFileName)


%%
clear; clc; tic 

% Gridwise SM timeseries matrix
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_Wise_Variable_Timeseies\Valid_SMAP_SM_TimeSeries.mat validSM

% Gridwise dT timeseries matrix
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_Wise_Variable_Timeseies\Valid_MERRA2_dT_6am2pmTimeSeries.mat dT_MERRA2
t=datetime(2015,1,1):datetime(2024,3,31);
str_dt_idx=find(t==datetime(2015,3,31));
dT_MERRA2(1:str_dt_idx,:)=[];

pathOut='F:\Projects\18_Multi_Reanlayis_dT_Application\Data\CSM_Run_Outputs\';
outFileName='CSM_Estimation_dT_6am_2pm_MERRA2.mat';

CSM_Estimation(validSM, dT_MERRA2, pathOut,outFileName)
