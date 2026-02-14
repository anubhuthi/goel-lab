clear acc acc_cv iterations i j k x y mice orientations idx_red idx_orientation idx_red


% how many classifiers you want to run
iterations = 500;

% fraction of training/ testing data
training_fraction = .6;


% get mice
mice = fieldnames(redcell);

% get leading orientations
orientations = fieldnames(traces);



for i = 1:length(redcell)


    for j = 1:length(orientations)

    
        for k = 1:length(mice)


            try


                try
        
                    % take only Pyr (0) or interneurons(1)
                    idx_red = redcell(i).(mice{k})(:,1) == 0;
    
                end
    

    
                try
    
                    % take neural activity during presentation of first stimulus in pair in 180 degree conditions (baseline activity)
                    x = cat(3,traces(i).o180.t2.(mice{k})(idx_red,150:158,:),...
                        traces(i).o180.t4.(mice{k})(idx_red,150:158,:),...
                        traces(i).o180.t8.(mice{k})(idx_red,150:158,:),...
                        traces(i).o180.t16.(mice{k})(idx_red,150:158,:));

   
                end
    
    
    
                % average by time interval and set variable to use with ML
                x = mean(x,2);
    



                % classify baseline against itself to be sure activity is more or less the same from initial conditions (should reach chance accuracy)
                try


                    if j == 1

                        % class 1: odd trials
                        x1 = x(:,:,1:2:end);
        
                        % class 2: even trials
                        y = x(:,:,2:2:end);
    
                        % SVM
                        [acc(i).o180.ITI.(mice{k}), ~] = test_svm(x1,y,iterations,training_fraction);
    
                        clear x1

                    end

                    
                end




                % classify against 200 ms ISI
                try
    
                    y = traces_compare(i).(orientations{j}).t2.(mice{k})(idx_red,151:159,:);

                    %y = traces_compare(i).(orientations{j}).t2.(mice{k})(idx,76:84,:);

                    %y = traces(i).(orientations{j}).t2.(mice{k})(idx,65:86,:);
    
                    y = mean(y,2);
    
                    [acc(i).(orientations{j}).t2.(mice{k}), ~] = test_svm(x,y,iterations,training_fraction);
    
                end
    
    
                % classify against 400 ms ISI
                try                 

                    y = traces_compare(i).(orientations{j}).t4.(mice{k})(idx_red,151:159,:);

                    %y = traces_compare(i).(orientations{j}).t4.(mice{k})(idx,76:84,:);
    
                    %y = traces(i).(orientations{j}).t4.(mice{k})(idx,65:86,:);
    
                    y = mean(y,2);
    
                    [acc(i).(orientations{j}).t4.(mice{k}), ~] = test_svm(x,y,iterations,training_fraction);
                
                end
    
    
                % classify against 800 ms ISI
                try
    
                    y = traces_compare(i).(orientations{j}).t8.(mice{k})(idx_red,151:159,:);

                    %y = traces_compare(i).(orientations{j}).t8.(mice{k})(idx,76:84,:);

                    %y = traces(i).(orientations{j}).t8.(mice{k})(idx,65:86,:);
    
                    y = mean(y,2);
    
                    [acc(i).(orientations{j}).t8.(mice{k}), ~] = test_svm(x,y,iterations,training_fraction);
                
                end
    
    
    
                % classify against 1600 ms ISI
                try
    
                    y = traces_compare(i).(orientations{j}).t16.(mice{k})(idx_red,151:159,:);

                    %y = traces_compare(i).(orientations{j}).t16.(mice{k})(idx,76:84,:);

                    %y = traces(i).(orientations{j}).t16.(mice{k})(idx,65:86,:);
    
                    y = mean(y,2);
    
                    [acc(i).(orientations{j}).t16.(mice{k}), ~] = test_svm(x,y,iterations,training_fraction);
                
                end
    
    
            end

        end
    end
end



clear i j k x y mice orientations idx_red idx_red idx_orientation

            