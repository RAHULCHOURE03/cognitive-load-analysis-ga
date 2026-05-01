clear
clc
close all
clear functions

% -------------------------------------------------
% Create Output Folders
% -------------------------------------------------
mkdir('Raw_Data');
mkdir('Bandpass_Data');

% -------------------------------------------------
% Parameters
% -------------------------------------------------
fs = 200;

batch_samples   = 27 * fs;   % 5400
discard_samples = 2 * fs;    % 400
extract_samples = 10 * fs;   % 2000

% -------------------------------------------------
% EEG bands
% -------------------------------------------------
bands.delta = [0.5 4];
bands.theta = [4 8];
bands.alpha = [8 13];
bands.beta  = [13 30];

bandNames = fieldnames(bands);

% -------------------------------------------------
% Loop for all 29 subjects
% -------------------------------------------------
for subj = 28:29
    
    fprintf('Processing Subject %02d...\n', subj);
    
    % Load subject data
    load(sprintf('subject %02d/with occular artifact/cnt.mat', subj));
    load(sprintf('subject %02d/with occular artifact/mrk.mat', subj));
    
    % Storage
    MA_raw   = [];
    REST_raw = [];
    
    MA_band   = [];
    REST_band = [];
    
    even_cells = 2:2:6;
    
    for c = even_cells
        
        data   = cnt{1,c}.x;
        labels = mrk{1,c}.event.desc;
        total_rows = size(data,1);
        
        ptr = 1;
        
        for i = 1:length(labels)
            
            extract_start = ptr + discard_samples;
            extract_end   = extract_start + extract_samples - 1;
            
            if extract_end > total_rows
                break;
            end
            
            % -------------------------
            % RAW segment (32 columns)
            % -------------------------
            segment = data(extract_start:extract_end, :);
            
            % -------------------------
            % BANDPASS (128 columns)
            % -------------------------
            segment_all_bands = [];
            
            for b = 1:length(bandNames)
                
                band  = bandNames{b};
                fband = bands.(band);
                
                [bp, ap] = butter(3, fband/(fs/2));
                seg_filt = filtfilt(bp, ap, segment);
                
                segment_all_bands = [segment_all_bands seg_filt];
            end
            
            % -------------------------
            % Route MA / REST
            % -------------------------
            if labels(i) == 16
                
                MA_raw  = [MA_raw; segment];
                MA_band = [MA_band; segment_all_bands];
                
            elseif labels(i) == 32
                
                REST_raw  = [REST_raw; segment];
                REST_band = [REST_band; segment_all_bands];
                
            end
            
            ptr = ptr + batch_samples;
        end
    end
    
    % -------------------------------------------------
    % Save RAW Data (32 columns)
    % -------------------------------------------------
    save(sprintf('Raw_Data/Subject_%02d_MA_raw.mat', subj), ...
         'MA_raw', 'fs');
     
    save(sprintf('Raw_Data/Subject_%02d_REST_raw.mat', subj), ...
         'REST_raw', 'fs');
    
    % -------------------------------------------------
    % Save Bandpass Data (128 columns)
    % -------------------------------------------------
    save(sprintf('Bandpass_Data/Subject_%02d_MA_band.mat', subj), ...
         'MA_band', 'fs');
     
    save(sprintf('Bandpass_Data/Subject_%02d_REST_band.mat', subj), ...
         'REST_band', 'fs');
    
end

disp('All 29 subjects processed successfully.');
