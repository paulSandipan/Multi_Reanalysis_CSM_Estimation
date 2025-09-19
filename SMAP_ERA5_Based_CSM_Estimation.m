clear; clc; tic 

% Gridwise SM timeseries matrix
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_Wise_Variable_Timeseies\Valid_SMAP_SM_TimeSeries.mat validSM

% Gridwise dT timeseries matrix
load F:\Projects\18_Multi_Reanlayis_dT_Application\Data\Grid_Wise_Variable_Timeseies\Valid_ERA5_dT_TimeSeries.mat dT_era5

pathOut='F:\Projects\18_Multi_Reanlayis_dT_Application\Data\CSM_Run_Outputs\';
outFileName='CSM_Estimation_dT_ERA5.mat';

CSM_Estimation(validSM, dT_era5, pathOut,outFileName)

toc