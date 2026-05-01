clear
clc
close all

inputFolder = 'Bandpass_Data';
finalFile = 'Combined_Bandpass_Data.mat';

% -------- FIX: create file if it does not exist --------
if ~exist(finalFile,'file')
    data = zeros(1,128);           % initialize with 1 row (important)
    save(finalFile,'data','-v7.3'); % create v7.3 MAT-file
    clear data
end
% ------------------------------------------------------

m = matfile(finalFile,'Writable',true);

% -------- FIX: remove dummy row if present --------
if size(m,'data',1) == 1 && all(m.data(1,:) == 0)
    m.data(1,:) = [];
end
% -------------------------------------------------

% Detect current rows in file
row_ptr = size(m,'data',1) + 1;

for subj = 29
    
    fprintf('Processing Subject %02d\n',subj);
    
    % -------- MA --------
    MAfile = sprintf('%s/Subject_%02d_MA_band.mat',inputFolder,subj);
    load(MAfile,'MA_band');
    
    rows = size(MA_band,1);
    
    m.data(row_ptr:row_ptr+rows-1 , 1:128) = MA_band;
    
    row_ptr = row_ptr + rows;
    
    delete(MAfile);
    clear MA_band
    
    
    % -------- REST --------
    RESTfile = sprintf('%s/Subject_%02d_REST_band.mat',inputFolder,subj);
    load(RESTfile,'REST_band');
    
    rows = size(REST_band,1);
    
    m.data(row_ptr:row_ptr+rows-1 , 1:128) = REST_band;
    
    row_ptr = row_ptr + rows;
    
    delete(RESTfile);
    clear REST_band
    
end

fprintf('Appending completed.\n');