% FNSclass_Figure1

disp('First run FNSclass001_extractNotes.m and FNSclass002_showIntersection.m')

%% PLOT SEMIOLOGY

figCount = 1;
cmap = colormap(parula(size(szSemiolTypes,2)+1));
eqmap = colormap(gray(3));

close all

for nSubj = 1:size(FNSclass,2)

    for nSz = 1:size(FNSclass(nSubj).sz,2)
        if ~isempty(FNSclass(nSubj).sz(nSz).semiologyMat)
           
            figure(figCount),
            hold on
            for nObs = 1:3
                if nObs <= size(FNSclass(nSubj).sz(nSz).obs,2) % if the observer has annotated events in a seizure
                    for nAnnot = 1:size(FNSclass(nSubj).sz(nSz).obs(nObs).eventStart,1)
                        X = [FNSclass(nSubj).sz(nSz).obs(nObs).eventStart(nAnnot), ...
                            FNSclass(nSubj).sz(nSz).obs(nObs).eventStart(nAnnot), ...
                            FNSclass(nSubj).sz(nSz).obs(nObs).eventStart(nAnnot) + FNSclass(nSubj).sz(nSz).obs(nObs).eventDuration(nAnnot), ...
                            FNSclass(nSubj).sz(nSz).obs(nObs).eventStart(nAnnot) + FNSclass(nSubj).sz(nSz).obs(nObs).eventDuration(nAnnot)];
                        Y = [nObs-0.4, nObs+0.4, nObs+0.4, nObs-0.4];
                       
                        h(FNSclass(nSubj).sz(nSz).obs(nObs).eventClass(nAnnot)) = patch(X,Y,cmap(FNSclass(nSubj).sz(nSz).obs(nObs).eventClass(nAnnot),:));
                    end
                end
            end

            % ADD EQUAL CLASSIFICATION
            catSemiology = FNSclass(nSubj).sz(nSz).catSemiology;

            startPatch = 0;
            for nPatch = 1:size(catSemiology,1)
                X = [startPatch, startPatch + (size(catSemiology{nPatch},1)/fs),...
                    startPatch + (size(catSemiology{nPatch},1)/fs), startPatch];
                Y = [4-0.4, 4-0.4, 4+0.4, 4+0.4];
                patch(X,Y, eqmap(catSemiology{nPatch}(1),:))
                startPatch = startPatch + (size(catSemiology{nPatch},1)/fs);
            end

            ax = gca;
            ax.XLabel.String = 'Duration (s)';
            ax.YLabel.String = 'Observer';
            ax.YTick = str2double(observer(2,:));
            ax.YTickLabel = observer(1,:);
            title(sprintf('subject Class0%d FNS sz %d', FNSclass(nSubj).sub_label, nSz))
            ax.YLim = ([0 5]);

            checkGraph = isgraphics(h);
            legend(h(checkGraph),szSemiolTypes(1,checkGraph),'Location', 'bestoutside')

            figureName = sprintf('%s\\subj-Class0%d_sz%d',...
                myDataPath.proj_dirFigures, FNSclass(nSubj).sub_label, nSz);

            set(gcf,'PaperPositionMode','auto')
            print('-dpng','-r300',figureName)
            print('-vector','-depsc',figureName)

            fprintf('Figure is saved as .png and .eps in \n %s \n',figureName)
%             figCount = figCount +1;

            close(gcf)
            clear h
        end
    end
end