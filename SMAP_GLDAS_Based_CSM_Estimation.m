clear; clc; tic 

% Gridwise SM timeseries matrix
load Valid_SMAP_SM_TimeSeries.mat validSM

% Gridwise dT timeseries matrix
load Valid_GLDAS_dT_TimeSeries.mat dT_gldas

pathOut='/storage_nfsshare/sandipanp/Project_Analysis_Files/18_Multi_Reanlayis_dT_Application/';
outFileName='CSM_Estimation_dT_GLDAS.mat';

CSM_Estimation(validSM, dT_gldas, pathOut,outFileName)

