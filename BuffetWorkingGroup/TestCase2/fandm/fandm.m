clc; clear all; close all;
tic

makeplots = 1; % Tunnel data
saveall = 1;
pauselength = 0.10;
baselineanchorx = 1.06;

mother = pwd;
gitdir = '/Users/bwpomero/crm/hs/dpw-8/github/DPW8-Buffet/TestCase2';

%tunnelcolor = 0.65;
tunnelcolor = 1; % White... people say it's too confusing to plot the whole data set


%% Read data
files = {'002_Embraer/01_scaLESv202509/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '005_LAVA/DPW8-AePW4_UnsteadyForceMoment_LAVA_CRMWBT_HRLES_SA_005.01.dat' ...
         '007_JAXA/10_FaSTAR_JAXA_HeldenMesh_SA-R-comp-QCR2000_dt0.001/DPW8-AePW4_UnsteadyForceMoment_v5_HeldenMesh_Grid-Level-1.dat' ...
         '007_JAXA/11_FaSTAR_JAXA__HeldenMesh_SA-R-comp-QCR2000_dt0.010/DPW8-AePW4_UnsteadyForceMoment_v5_HeldenMesh.dat' ...
         '007_JAXA/12_FaSTAR_JAXA__Pointwise_SA-R-comp-QCR2000_dt0.001/DPW8-AePW4_UnsteadyForceMoment_v5_Pointwise_Grid-Level-1.dat' ...
         '007_JAXA/13_FaSTAR_JAXA__Pointwise_SA-R-comp-QCR2000_dt0.010/DPW8-AePW4_UnsteadyForceMoment_v5_Pointwise.dat' ...
         '010_Boeing/01_clean/010_DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '010_Boeing/02_trip/010_DPW8-AePW4_UnsteadyForceMoment_v5_trip.dat' ...
         '013_Technion_DS/01_PowerFLOW_L1-4-gridV1/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '013_Technion_DS/02_PowerFLOW_L4-gridV2/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '021_CREATE_AV/02_URANS/021.02-DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '021_CREATE_AV/03_IDDES/021.03-DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '027_RMIT/05_RSM/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '027_RMIT/06_RSM/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
         '027_RMIT/07_SBES/DPW8-AePW4_UnsteadyForceMoment_v5.dat'};


%files = {'002_Embraer/01_scaLESv202509/DPW8-AePW4_UnsteadyForceMoment_v5.dat' ...
%   '005_LAVA/DPW8-AePW4_UnsteadyForceMoment_LAVA_CRMWBT_HRLES_SA_005.01.dat' ...
%   '007_JAXA/10_FaSTAR_JAXA_HeldenMesh_SA-R-comp-QCR2000_dt0.001/DPW8-AePW4_UnsteadyForceMoment_v5_HeldenMesh_Grid-Level-1.dat'...
%   '007_JAXA/11_FaSTAR_JAXA__HeldenMesh_SA-R-comp-QCR2000_dt0.010/DPW8-AePW4_UnsteadyForceMoment_v5_HeldenMesh.dat'...
%   '007_JAXA/12_FaSTAR_JAXA__Pointwise_SA-R-comp-QCR2000_dt0.001/DPW8-AePW4_UnsteadyForceMoment_v5_Pointwise_Grid-Level-1.dat'...
%   '007_JAXA/13_FaSTAR_JAXA__Pointwise_SA-R-comp-QCR2000_dt0.010/DPW8-AePW4_UnsteadyForceMoment_v5_Pointwise.dat'...
%   '010_Boeing/010_DPW8-AePW4_UnsteadyForceMoment_v5.dat'...
%   '013_Technion_DS/01_PowerFLOW_L1-4-gridV1/DPW8-AePW4_UnsteadyForceMoment_v5.dat'...
%   '013_Technion_DS/02_PowerFLOW_L4-gridV2/DPW8-AePW4_UnsteadyForceMoment_v5.dat'...
%   '021_CREATE_AV/02_URANS/021.02-DPW8-AePW4_UnsteadyForceMoment_v5.dat'...
%   '021_CREATE_AV/03_IDDES/021.03-DPW8-AePW4_UnsteadyForceMoment_v5.dat'...
%   '027_RMIT/05_RSM/DPW8-AePW4_UnsteadyForceMoment_v5.dat'};

count = 0;
for ii = 1:length(files)
   filename = [gitdir '/' files{ii}];
   data(ii) = readfandm(filename);
   datanow = data(ii);
   
   % Display aux data for my future mining
   fields = fieldnames(datanow.auxdata);
   fprintf('data(%i)\n',ii);
   for jj = 1:length(fields)
      field = fields{jj};
      %fprintf('   %-20s%s\n',field,datanow.auxdata.(field));
   end
   
   % Aux data in each zone
   %fprintf('\n');
   for jj = 1:length(datanow.zones)
      count = count + 1;
      
      % Store the unwrapped information
      alldata(count).fileindex   = ii;
      alldata(count).zoneindex   = jj;
      alldata(count).filename    = filename;
      
      % Store file aux data... store as is and then do cleaning/subbing
      alldata(count).fileauxdata = datanow.auxdata;
      
      % Store file aux data... store as is and then do cleaning/subbing
      alldata(count).title       = datanow.zones(jj).title;
      alldata(count).cleantitle  = datanow.zones(jj).title(1:6);
      alldata(count).zoneauxdata = datanow.zones(jj).auxdata;
      
      % Store actual data
      alldata(count).variables = datanow.variables;
      
      alldata(count).gridlevel   = datanow.zones(jj).data(:,1);
      alldata(count).gridsize    = datanow.zones(jj).data(:,2);
      alldata(count).gridfac     = datanow.zones(jj).data(:,3);
      alldata(count).mach        = datanow.zones(jj).data(:,4);
      alldata(count).rey         = datanow.zones(jj).data(:,5);
      alldata(count).alpha       = datanow.zones(jj).data(:,6);
      alldata(count).clavg       = datanow.zones(jj).data(:,7);
      alldata(count).cdavg       = datanow.zones(jj).data(:,8);
      alldata(count).cmavg       = datanow.zones(jj).data(:,9);
      alldata(count).clrms       = datanow.zones(jj).data(:,10);
      alldata(count).cdorigrms   = datanow.zones(jj).data(:,11); % Actual
      alldata(count).cdcountsrms = datanow.zones(jj).data(:,11)*10000; % Counts
      alldata(count).cmrms       = datanow.zones(jj).data(:,12);
      
      % Display
      %fprintf('   alldata(%i)  -->  data(%i).zones(%i)\n',count,ii,jj)
      fields = fieldnames(datanow.zones(jj).auxdata);
      %fprintf('      Zone title         %s\n',datanow.zones(jj).title);
      for kk = 1:length(fields)
         field = fields{kk};
         %fprintf('      Zone %-14s%s\n',field,datanow.zones(jj).auxdata.(field));
      end
      %fprintf('\n');
   end % Each zone
end % Each file

% Experimental data
raw = importdata('experiment/buffet-TC2_cdclcm_dpw8-handMods.dat');

tunnel.reyfull = raw.data(:,3);
tunnel.machfull = raw.data(:,6);
tunnel.alphafull = raw.data(:,7);
tunnel.cdfull = raw.data(:,8);
tunnel.clfull = raw.data(:,9);
tunnel.cmfull = raw.data(:,10);

tunnel.rey = tunnel.reyfull(2:end-1);
tunnel.mach = tunnel.machfull(2:end-1);
tunnel.alpha = tunnel.alphafull(2:end-1);
tunnel.cl = tunnel.clfull(2:end-1);
tunnel.cd = tunnel.cdfull(2:end-1);
tunnel.cm = tunnel.cmfull(2:end-1);

tunnelinds = [4 5 15 25];
tunnel.reyinteresting = tunnel.rey(tunnelinds);
tunnel.machinteresting = tunnel.mach(tunnelinds);
tunnel.alphainteresting = tunnel.alpha(tunnelinds);
tunnel.clinteresting = tunnel.cl(tunnelinds);
tunnel.cdinteresting = tunnel.cd(tunnelinds);
tunnel.cminteresting = tunnel.cm(tunnelinds);

clc
fprintf('Data files  successfully read\n');


%% Mine plot styles and store in the alldata structure array
raw = importdata('../README.linestyles');
count = 0;
for ii = 3:18
   count = count + 1;
   
   now = raw{ii,:};
   parts = strsplit(now);
   styles(count).id = parts{1};
   allids(count) = str2num(styles(count).id);
   styles(count).scheme.name = parts{3};
   styles(count).scheme.colorname = parts{4};
   
   switch lower(styles(count).scheme.colorname)
      case 'gold'
         styles(count).scheme.color = [228,190,0]/255;   % Gold
      case 'blue'
         styles(count).scheme.color = [0,0,255]/255;     % Blue
      case 'red'
         styles(count).scheme.color = [255,0,0]/255;     % Red
      case 'green'
         styles(count).scheme.color = [0,170,0]/255;     % Green
      case 'brown'
         styles(count).scheme.color = [141,91,47]/255;   % Brown
      case 'lavender'
         styles(count).scheme.color = [131,131,255]/255; % Lavender
      case 'fuschia'
         styles(count).scheme.color = [255,26,184]/255;  % Fuschia
      otherwise
         error('Scheme color problem')
         
   end
   
   styles(count).scheme.shapename = lower(parts{5});
   switch lower(styles(count).scheme.shapename)
      case 'circle'
         styles(count).scheme.shape = '-o';
      case 'p'
         styles(count).scheme.shape = '-*';
      case 'h'
         styles(count).scheme.shape = '-h';
      case 'square'
         styles(count).scheme.shape = '-s';
      case 'diamond'
         styles(count).scheme.shape = '-d';
      case '<'
         styles(count).scheme.shape = '-<';
      case '>'
         styles(count).scheme.shape = '->';
      case 'v'
         styles(count).scheme.shape = '-v';
      otherwise
         error('Scheme shape problem')
   end % Scheme shape name

   % Grid info
   styles(count).grid.name = parts{7};
   styles(count).grid.colorname = parts{8};
   switch lower(styles(count).grid.colorname)
      case 'gold'
         styles(count).grid.color = [228,190,0]/255;   % Gold
      case 'blue'
         styles(count).grid.color = [0,0,255]/255;     % Blue
      case 'red'
         styles(count).grid.color = [255,0,0]/255;     % Red
      case 'green'
         styles(count).grid.color = [0,170,0]/255;     % Green
      case 'brown'
         styles(count).grid.color = [141,91,47]/255;   % Brown
      case 'lavender'
         styles(count).grid.color = [131,131,255]/255; % Lavender
      case 'fuschia'
         styles(count).grid.color = [255,26,184]/255;  % Fuschia
      otherwise
         error('Grid color problem')
   end
   
   styles(count).grid.shapename = lower(parts{9});
   switch lower(styles(count).grid.shapename)
      case 'circle'
         styles(count).grid.shape = '-o';
      case 'p'
         styles(count).grid.shape = '-*';
      case 'h'
         styles(count).grid.shape = '-h';
      case 'square'
         styles(count).grid.shape = '-s';
      case 'diamond'
         styles(count).grid.shape = '-d';
      case '<'
         styles(count).grid.shape = '-<';
      case '>'
         styles(count).grid.shape = '->';
      case 'v'
         styles(count).grid.shape = '-v';
      otherwise
         error('Grid shape problem')
   end % Grid shape name
   
   % Turbulence model info
   styles(count).turb.name = parts{11};
   styles(count).turb.colorname = parts{12};
   switch lower(styles(count).turb.colorname)
      case 'gold'
         styles(count).turb.color = [228,190,0]/255;   % Gold
      case 'blue'
         styles(count).turb.color = [0,0,255]/255;     % Blue
      case 'red'
         styles(count).turb.color = [255,0,0]/255;     % Red
      case 'green'
         styles(count).turb.color = [0,170,0]/255;     % Green
      case 'brown'
         styles(count).turb.color = [141,91,47]/255;   % Brown
      case 'lavender'
         styles(count).turb.color = [131,131,255]/255; % Lavender
      case 'fuschia'
         styles(count).turb.color = [255,26,184]/255;  % Fuschia
      otherwise
         error('Turbulence color problem')
   end
   
   styles(count).turb.shapename = lower(parts{13});
   switch lower(styles(count).turb.shapename)
      case 'circle'
         styles(count).turb.shape = '-o';
      case 'p'
         styles(count).turb.shape = '-*';
      case 'h'
         styles(count).turb.shape = '-h';
      case 'square'
         styles(count).turb.shape = '-s';
      case 'diamond'
         styles(count).turb.shape = '-d';
      case '<'
         styles(count).turb.shape = '-<';
      otherwise
         error('Turbulence shape problem')
   end % Turbulence model shape name
end % Each line in the data file
fprintf('Line styles successfully read\n');


%% Mine the data files for key information
a{1} = []; a{2} = []; a{4} = []; a{5} = [];
g{1} = []; g{2} = []; g{3} = []; g{4} = []; g{5} = []; g{6} = []; g999 = [];

rans   = []; urans = [];      hrles = [];    wmles = 0;
saneg  = []; sarc = [];       dynamic = [];  lbm = [];       sst = [];     rsm = [];    kw = [];
helden = []; multiblock = []; voroni = [];   cartesian = []; cadence = []; custom = [];

for ii = 1:length(alldata)
   % Alpha or Grid Sweep?
   clear tmpdata
   
   turbtext   = lower(extractBefore(alldata(ii).fileauxdata.turbulencemodel, 4));
   schemetext = lower(extractBefore(alldata(ii).fileauxdata.basicalgorithm, 4));
   gridtext   = lower(extractBefore(alldata(ii).fileauxdata.gridid, 4));
   
   switch turbtext
      case 'dyn'
         dynamic = [dynamic ii];
      case 'lbm'
         lbm = [lbm ii];
      case 'rsm'
         rsm = [rsm ii];
      case 'san'
         saneg = [saneg ii];
      case 'sa-'
         sarc = [sarc ii];
      case 'sst'
         sst = [sst ii];
      case 'k-o'
         kw  = [kw ii];
      otherwise
         error('Turb model error')
   end
   
   switch schemetext
      case 'idd'%es
         hrles = [hrles ii];
      case 'lat'%tice boltzmann method (lbm)
         lbm = [lbm ii];
      case 'lav'%a-hrles model
         hrles = [hrles ii];
      case 'sbe'%s-hrles model
         hrles = [hrles ii];
      case 'ura'%ns
         urans = [urans ii];
      case 'wml'%es
         wmles = [wmles ii];
      otherwise
         error('Scheme error')
   end
   
   switch gridtext
      case 'hel'%den
         helden = [helden ii];
      case 'mul'%tiblock
         multiblock = [multiblock ii];
      case 'vor'%oni
         voroni = [voroni ii];
      case 'car'%tesian
         cartesian = [cartesian ii];
      case 'cad'%ence
         cadence = [cadence ii];
      case 'cus'%tom
         custom  = [custom ii];
      otherwise
         error('Grid text error')
   end
   
   % What kind of zone is it? Constant alpha or constant grid?
   parts = strsplit(alldata(ii).title,' ');
   type = lower(parts{2});
   %fprintf('%2i  %s\n',ii,parts{2})
   switch type
      case 'alpha'
         alpha = str2num(parts{3});
         switch alpha
            case 1.22
               a{1} = [a{1} ii];
               alldata(ii).sweep.type = 'ConstantAlpha';
               alldata(ii).sweep.metric = 1.22;
               alldata(ii).constantalpha.color = [228,190,0]/255;
               alldata(ii).constantalpha.shape = '-o';
            case 2.29
               a{2} = [a{2} ii];
               alldata(ii).sweep.type = 'ConstantAlpha';
               alldata(ii).sweep.metric = 2.29;
               alldata(ii).constantalpha.color = [0,0,255]/255;
               alldata(ii).constantalpha.shape = '-p';
            case 4.84
               a{4} = [a{4} ii];
               alldata(ii).sweep.type = 'ConstantAlpha';
               alldata(ii).sweep.metric = 4.84;
               alldata(ii).constantalpha.color = [255,0,0]/255;
               alldata(ii).constantalpha.shape = '-h';
            case 5.89
               a{5} = [a{5} ii];
               alldata(ii).sweep.type = 'ConstantAlpha';
               alldata(ii).sweep.metric = 5.89;
               alldata(ii).constantalpha.color = [0,170,0]/255;
               alldata(ii).constantalpha.shape = '-s';
            otherwise
               error('Oops')
         end % Switch alpha
      
      case 'grid'
         gridlevel = parts{4};
         switch gridlevel
            case '1'
               g{1} = [g{1} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 1;
               alldata(ii).constantgrid.color = [228,190,0]/255;
               alldata(ii).constantgrid.shape = '-o';
            case '2'
               g{2} = [g{2} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 2;
               alldata(ii).constantgrid.color = [0,0,255]/255;
               alldata(ii).constantgrid.shape = '-p';
            case '3'
               g{3} = [g{3} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 3;
               alldata(ii).constantgrid.color = [255,0,0]/255;
               alldata(ii).constantgrid.shape = '-h';
            case '4'
               g{4} = [g{4} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 4;
               alldata(ii).constantgrid.color = [0,170,0]/255;
               alldata(ii).constantgrid.shape = '-s';
            case '5'
               g{5} = [g{5} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 5;
               alldata(ii).constantgrid.color = [141,91,47]/255;
               alldata(ii).constantgrid.shape = '-d';
            case '6'
               g{6} = [g{6} ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 6;
               alldata(ii).constantgrid.color = [131,131,255]/255;
               alldata(ii).constantgrid.shape = '-<';
            otherwise
               % Strand L10-L12
               g999 = [g999 ii];
               alldata(ii).sweep.type = 'ConstantGrid';
               alldata(ii).sweep.metric = 999;
               alldata(ii).constantgrid.color = [255,26,184]/255;
               alldata(ii).constantgrid.shape = '-^';
         end % switch grid level
   end % Constant alpha or constant grid zone?
   
   % Store the plot style information
   for jj = 1:length(styles)
      if styles(jj).id == alldata(ii).cleantitle
         alldata(ii).scheme.color = styles(jj).scheme.color;
         alldata(ii).scheme.shape = styles(jj).scheme.shape;
         alldata(ii).grid.color   = styles(jj).grid.color;
         alldata(ii).grid.shape   = styles(jj).grid.shape;
         alldata(ii).turb.color   = styles(jj).turb.color;
         alldata(ii).turb.shape   = styles(jj).turb.shape;
      end
   end
end % Each component in alldata


%% Make plots for experimental data set

if makeplots == 1
   % CL-Alpha
   figure
   hold on
   grid minor
   plot(tunnel.alpha,tunnel.cl,'k-o','markerfacecolor','k')
   xlabel('\alpha (deg)')
   ylabel('C_L')
   set(gca,'fontsize',16)
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.alphainteresting,tunnel.clinteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-exp.png','Resolution',250,'Padding','figure')
   end
   
   % CL-CD
   figure
   hold on
   grid minor
   plot(tunnel.cd,tunnel.cl,'k-o','markerfacecolor','k')
   xlabel('\alpha (deg)')
   ylabel('C_D')
   set(gca,'fontsize',16)
   set(gca,'xlim',[0.015 0.085])
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.cdinteresting,tunnel.clinteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-exp.png','Resolution',250,'Padding','figure')
   end
   
   % Mach-Alpha
   figure
   hold on
   grid minor
   plot(tunnel.alpha,tunnel.mach,'k-o','markerfacecolor','k')
   xlabel('\alpha (deg)')
   ylabel('Mach')
   set(gca,'fontsize',16)
   set(gca,'ylim',[0.846 0.854])
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/mach-alpha-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/mach-alpha-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.alphainteresting,tunnel.machinteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/mach-alpha-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/mach-alpha-exp.png','Resolution',250,'Padding','figure')
   end
   
   % Re-Alpha
   figure
   hold on
   grid minor
   plot(tunnel.alpha,tunnel.rey,'k-o','markerfacecolor','k')
   xlabel('\alpha (deg)')
   ylabel('Re (million)')
   set(gca,'fontsize',16)
   set(gca,'ylim',[1.51 1.52])
   set(gca,'ytick',[1.51 1.515 1.52])
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/re-alpha-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/re-alpha-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.alphainteresting,tunnel.reyinteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/re-alpha-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/re-alpha-exp.png','Resolution',250,'Padding','figure')
   end
   
   % CM-CL
   figure
   hold on
   grid minor
   plot(tunnel.cm,tunnel.cl,'k-o','markerfacecolor','k')
   xlabel('C_M')
   ylabel('C_L')
   set(gca,'fontsize',16)
   set(gca,'xdir','reverse')
   set(gca,'xlim',[-0.05 0.25])
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.cminteresting,tunnel.clinteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-exp.png','Resolution',250,'Padding','figure')
   end
   
   % CM-alpha
   figure
   hold on
   grid minor
   plot(tunnel.cm,tunnel.alpha,'k-o','markerfacecolor','k')
   xlabel('C_M')
   ylabel('\alpha (deg)')
   set(gca,'fontsize',16)
   set(gca,'xdir','reverse')
   set(gca,'xlim',[-0.05 0.25])
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/alpha-cm-exp-black.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/alpha-cm-exp-black.png','Resolution',250,'Padding','figure')
   end
   plot(tunnel.cminteresting,tunnel.alphainteresting,'ro','markerfacecolor','r');
   if saveall == 1
      pause(pauselength) ; exportgraphics(gcf,'pdf/alpha-cm-exp.pdf','ContentType','vector','Padding','figure')
      pause(pauselength) ; exportgraphics(gcf,'png/alpha-cm-exp.png','Resolution',250,'Padding','figure')
   end
end %if makeplots == 1

%% By scheme... alpha sweeps at lines of constant grids

% Get constant-grid zones
datasets = sort([g{1} g{2} g{3} g{4} g{5} g{6} g999]); % Zone number

% CL-alpha
hl = plotdata(alldata, datasets, 'scheme', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 6 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
%dy = 0.045;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM',  'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-scheme.png','Resolution',250,'Padding','figure')
end

% CL-alpha zoomed
hl = plotdata(alldata, datasets, 'scheme', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 2.5 0.2 0.45])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-zoomed-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-zoomed-scheme.png','Resolution',250,'Padding','figure')
end

% Polar
hl = plotdata(alldata, datasets, 'scheme', 'cdavg', 'clavg');
hp1 = plot(tunnel.cdinteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cd,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{D}')
ylabel('C_{L}')
axis([0.02 0.09 0.2 0.8]); set(gca,'xtick',0.02:0.01:0.09);
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-scheme.png','Resolution',250,'Padding','figure')
end

% CM-CL
hl = plotdata(alldata, datasets, 'scheme', 'cmavg', 'clavg');
hp1 = plot(tunnel.cminteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cm,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{M}')
ylabel('C_{L}')
set(gca,'xdir','reverse')
axis([-0.1 0.1 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-scheme.png','Resolution',250,'Padding','figure')
end

% CLrms-alpha
hl = plotdata(alldata, datasets, 'scheme', 'alpha', 'clrms');
xlabel('\alpha (deg)')
ylabel('C_{L,rms}')
axis([1 6 0 0.02])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/clrms-alpha-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/clrms-alpha-scheme.png','Resolution',250,'Padding','figure')
end

% CDrms-alpha
hl = plotdata(alldata, datasets, 'scheme', 'alpha', 'cdcountsrms');
xlabel('\alpha (deg)')
ylabel('C_{D,rms} (counts)')
axis([1 6 0 20])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cdrms-alpha-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cdrms-alpha-scheme.png','Resolution',250,'Padding','figure')
end

% CMrms-alpha
hl = plotdata(alldata, datasets, 'scheme', 'alpha', 'cmrms');
xlabel('\alpha (deg)')
ylabel('C_{M,rms}')
axis([1 6 0 0.03])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Green:  LBM','fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    URANS','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   HRLES','fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   WMLES','fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cmrms-alpha-scheme.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cmrms-alpha-scheme.png','Resolution',250,'Padding','figure')
end



%% By grid type... alpha sweeps at lines of constant grids

% Get constant-grid zones
datasets = sort([g{1} g{2} g{3} g{4} g{5} g{6} g999]); % Zone number

% CL-alpha
hl = plotdata(alldata, datasets, 'grid', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 6 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-grid.png','Resolution',250,'Padding','figure')
end

% CL-alpha zoomed
hl = plotdata(alldata, datasets, 'grid', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 2.5 0.2 0.45])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-zoomed-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-zoomed-grid.png','Resolution',250,'Padding','figure')
end

% Polar
hl = plotdata(alldata, datasets, 'grid', 'cdavg', 'clavg');
hp1 = plot(tunnel.cdinteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cd,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{D}')
ylabel('C_{L}')
axis([0.02 0.09 0.2 0.8]); set(gca,'xtick',0.02:0.01:0.09);
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-grid.png','Resolution',250,'Padding','figure')
end

% CM-CL
hl = plotdata(alldata, datasets, 'grid', 'cmavg', 'clavg');
hp1 = plot(tunnel.cminteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cm,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{M}')
ylabel('C_{L}')
set(gca,'xdir','reverse')
axis([-0.1 0.1 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-grid.png','Resolution',250,'Padding','figure')
end

% CLrms-alpha
hl = plotdata(alldata, datasets, 'grid', 'alpha', 'clrms');
xlabel('\alpha (deg)')
ylabel('C_{L,rms}')
axis([1 6 0 0.02])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/clrms-alpha-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/clrms-alpha-grid.png','Resolution',250,'Padding','figure')
end

% CDrms-alpha
hl = plotdata(alldata, datasets, 'grid', 'alpha', 'cdcountsrms');
xlabel('\alpha (deg)')
ylabel('C_{D,rms} (counts)')
axis([1 6 0 20])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cdrms-alpha-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cdrms-alpha-grid.png','Resolution',250,'Padding','figure')
end

% CMrms-alpha
hl = plotdata(alldata, datasets, 'grid', 'alpha', 'cmrms');
xlabel('\alpha (deg)')
ylabel('C_{M,rms}')
axis([1 6 0 0.03])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: Cart',   'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  Voroni', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  Cadence', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    Helden', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   Multi',  'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   Hex',    'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cmrms-alpha-grid.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cmrms-alpha-grid.png','Resolution',250,'Padding','figure')
end


%% By grid level... alpha sweeps at lines of constant grids
% Get constant-grid zones
datasets = sort([g{1} g{2} g{3} g{4} g{5} g{6}]); % Zone number

% CL-alpha
hl = plotdata(alldata, datasets, 'constantgrid', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
set(hl,'visible','off')
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 6 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-gridLevel.png','Resolution',250,'Padding','figure')
end

% CL-alpha zoomed
hl = plotdata(alldata, datasets, 'constantgrid', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
set(hl,'visible','off')
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 2.5 0.2 0.45])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-zoomed-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-zoomed-gridLevel.png','Resolution',250,'Padding','figure')
end

% Polar
hl = plotdata(alldata, datasets, 'constantgrid', 'cdavg', 'clavg');
hp1 = plot(tunnel.cdinteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cd,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
set(hl,'visible','off')
xlabel('C_{D}')
ylabel('C_{L}')
axis([0.02 0.09 0.2 0.8]); set(gca,'xtick',0.02:0.01:0.09);
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-gridLevel.png','Resolution',250,'Padding','figure')
end

% CM-CL
hl = plotdata(alldata, datasets, 'constantgrid', 'cmavg', 'clavg');
hp1 = plot(tunnel.cminteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cm,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
set(hl,'visible','off')
xlabel('C_{M}')
ylabel('C_{L}')
axis([-0.1 0.1 0.2 0.8])
set(gca,'xdir','reverse')
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-gridLevel.png','Resolution',250,'Padding','figure')
end

% CLrms-alpha
hl = plotdata(alldata, datasets, 'constantgrid', 'alpha', 'clrms');
set(hl,'visible','off')
xlabel('\alpha (deg)')
ylabel('C_{L,rms}')
axis([1 6 0 0.02])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/clrms-alpha-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/clrms-alpha-gridLevel.png','Resolution',250,'Padding','figure')
end

% CDrms-alpha
hl = plotdata(alldata, datasets, 'constantgrid', 'alpha', 'cdcountsrms');
set(hl,'visible','off')
xlabel('\alpha (deg)')
ylabel('C_{D,rms} (counts)')
axis([1 6 0 20])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cdrms-alpha-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cdrms-alpha-gridLevel.png','Resolution',250,'Padding','figure')
end

% CMrms-alpha
hl = plotdata(alldata, datasets, 'constantgrid', 'alpha', 'cmrms');
set(hl,'visible','off')
xlabel('\alpha (deg)')
ylabel('C_{M,rms}')
axis([1 6 0 0.03])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Purple: L6', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  L5', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  L4', 'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    L3', 'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   L2', 'fontname','fixedwidth','fontweight','bold','color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   L1', 'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cmrms-alpha-gridLevel.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cmrms-alpha-gridLevel.png','Resolution',250,'Padding','figure')
end



%% By turbulence model... alpha sweeps at lines of constant grids

% Get constant-grid zones
datasets = sort([g{1} g{2} g{3} g{4} g{5} g{6} g999]); % Zone number

% CL-alpha
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 6 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST',      'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',     'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',       'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-turb.png','Resolution',250,'Padding','figure')
end

% CL-alpha zoomed
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'clavg');
hp1 = plot(tunnel.alphainteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.alpha,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('\alpha (deg)')
ylabel('C_{L}')
axis([1 2.5 0.2 0.45])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST',      'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',     'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',       'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR','fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-alpha-zoomed-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-alpha-zoomed-turb.png','Resolution',250,'Padding','figure')
end

% Polar
hl = plotdata(alldata, datasets, 'turb', 'cdavg', 'clavg');
hp1 = plot(tunnel.cdinteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cd,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{D}')
ylabel('C_{L}')
axis([0.02 0.09 0.2 0.8]); set(gca,'xtick',0.02:0.01:0.09);
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM', 'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cd-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cd-turb.png','Resolution',250,'Padding','figure')
end

% CM-CL
hl = plotdata(alldata, datasets, 'turb', 'cmavg', 'clavg');
hp1 = plot(tunnel.cminteresting,tunnel.clinteresting,'-ks','markerfacecolor','k','markersize',12); hp1.DisplayName = 'Tunnel'; uistack(hp1, 'bottom');
hp2 = plot(tunnel.cm,tunnel.cl,'-s','color',[tunnelcolor tunnelcolor tunnelcolor],'markerfacecolor',[tunnelcolor tunnelcolor tunnelcolor],'markeredgecolor',[tunnelcolor tunnelcolor tunnelcolor],'handlevisibility','off'); uistack(hp2, 'bottom');
xlabel('C_{M}')
ylabel('C_{L}')
set(gca,'xdir','reverse')
axis([-0.1 0.1 0.2 0.8])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cl-cm-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cl-cm-turb.png','Resolution',250,'Padding','figure')
end

% CLrms-alpha
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'clrms');
xlabel('\alpha (deg)')
ylabel('C_{L,rms}')
axis([1 6 0 0.02])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/clrms-alpha-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/clrms-alpha-turb.png','Resolution',250,'Padding','figure')
end

% CDrms-alpha
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'cdcountsrms');
xlabel('\alpha (deg)')
ylabel('C_{D,rms} (counts)')
axis([1 6 0 20])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cdrms-alpha-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cdrms-alpha-turb.png','Resolution',250,'Padding','figure')
end

% CMrms-alpha
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'cmrms');
xlabel('\alpha (deg)')
ylabel('C_{M,rms}')
axis([1 6 0 0.03])
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cmrms-alpha-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cmrms-alpha-turb.png','Resolution',250,'Padding','figure')
end

% CMrms-alpha
hl = plotdata(alldata, datasets, 'turb', 'alpha', 'cmrms');
xlabel('\alpha (deg)')
ylabel('C_{M,rms}')
axis([1 2.5 0 0.003])
set(gca,'ytick',[0:0.001:0.003]);
ax = gca;
ax.YAxis.Exponent = 0;
ylh = ax.YLabel;
ylh.Position = [-0.12 0.5];
anchorx = baselineanchorx; anchory = -0.13;
dy = 0.045;
text(anchorx,anchory,'Pink:   k-',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\omega',      'fontname','fixedwidth','fontweight','bold',  'color', [255,26,184]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Purple: RSM',      'fontname','fixedwidth','fontweight','bold',  'color', [131,131,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Brown:  SST', 'fontname','fixedwidth','fontweight','bold',  'color', [141,91,47]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
%text(anchorx,anchory,'Green:  k-e',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Green:  k-',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left');
text(anchorx+0.232,anchory,'\epsilon',    'fontname','fixedwidth','fontweight','bold','color', [0,170,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Red:    SA-RC-QCR',    'fontname','fixedwidth','fontweight','bold','color', [255,0,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Blue:   SA-neg',   'fontname','fixedwidth','fontweight','bold', 'color', [0,0,255]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
text(anchorx,anchory,'Gold:   DS',       'fontname','fixedwidth','fontweight','bold','color', [228,190,0]/255,'units','normalized','fontsize',13,'horizontalalignment','left'); anchory = anchory + dy;
if saveall == 1
   pause(pauselength) ; exportgraphics(gcf,'pdf/cmrms-alpha-zoomed-turb.pdf','ContentType','vector','Padding','figure')
   pause(pauselength) ; exportgraphics(gcf,'png/cmrms-alpha-zoomed-turb.png','Resolution',250,'Padding','figure')
end


%%

if saveall == 1
   close all
end

%{
[228,190,0]/255    % Gold
[0,0,255]/255      % Blue
[255,0,0]/255      % Red
[0,170,0]/255      % Green
[141,91,47]/255    % Brown
[131,131,255]/255  % Lavender
[255,26,184]/255   % Fuschia
%}
toc