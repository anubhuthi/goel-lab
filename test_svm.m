
% Machine learner function (mostly just designed to organize data)

% outputs are fraction correctly predicted ('int_acc') and cross-validation 
% prediction, but decided not to actually write the cross validation part ('int_acc_cv')

% inputs are data from two classes ('x' and 'y'), number of times you want to do 
% classification - independent each time - ('iterations'), and what
% proportion of data are used for training (decimal value, 'training_fraction')


function [int_acc, int_acc_cv] = test_svm(x,y,iterations,training_fraction)


% declaring variables

x;

y;


training_fraction;

iterations;



% loop for how many iterations
for i = 1:iterations


    % set random seed 
    % rng shuffle



    % displays what iteration you're on in command window
    disp(num2str(i));



    % getting random selection of samples to use
    x_rand = randperm(length(x(1,1,:)), length(x(1,1,:)));

    y_rand = randperm(length(y(1,1,:)),length(y(1,1,:)));




    % make sure samples from each class are equal in number
    if length(x_rand) > length(y_rand)

        x_rand = x_rand(1:length(y_rand));

    elseif length(y_rand) > length(x_rand)

        y_rand = y_rand(1:length(x_rand));

    end

     

    % % record which trials were used for each iteration (to figure out testing and training 
    % % x_trials.(field_name)(:,i) = x_rand;
    % % 
    % % y_trials.(field_name)(:,i) = y_rand;




    % shuffle x and y by random number
    x_int = x(:,:,x_rand);

    y_int = y(:,:,y_rand);




    % figure out how many samples to use for training and testing
    int = round(training_fraction*length(x_rand));


    x_train = x_int(:,:,1:int);

    y_train = y_int(:,:,1:int);


    x_test = x_int(:,:,int+1:end);

    y_test = y_int(:,:,int+1:end);


    clear x_rand y_rand x_int y_int int





    % loop to classify over time series (will not loop if only 1 point in time series in matrix)
    for j = 1:length(x_train(1,:,1))


        % rearranging training matrices
        x_int = x_train(:,j,:);

        x_int = permute(x_int,[3,1,2]);


        y_int = y_train(:,j,:);

        y_int = permute(y_int,[3,1,2]);



        % trianing data and labels
        predictor = [x_int; y_int];

        outcome = [ones(length(x_int(:,1)),1); zeros(length(x_int(:,1)),1)];


        % actual model function
        Mdl = fitcsvm(predictor,outcome,'KernelFunction', 'rbf', 'Standardize',true,'KernelScale', 'auto');



        

        %Mdl = fitcnb(predictor, outcome,'DistributionNames','kernel', 'Standardize',true);
        
        %Mdl = fitcsvm(predictor,outcome,'KernelFunction','linear', 'Standardize',true,'KernelScale', 'auto');

        %Mdl = fitcsvm(predictor,outcome,'KernelFunction','polynomial');

        %Mdl = fitcnb(predictor, outcome, 'DistributionNames','normal');


        % cvp = cvpartition(length(outcome),'Kfold',5);
        % 
        % int_cross_val = crossval(Mdl,'CVPartition',cvp);
        % 
        % int_acc_cv(i,j) = 1 - kfoldLoss(int_cross_val);




        % can ignore, dummy variable
        int_acc_cv(i,j) = 1;

       




        % rearranging testing matrices
        x_int = x_test(:,j,:);

        x_int = permute(x_int,[3,1,2]);


        y_int = y_test(:,j,:);

        y_int = permute(y_int,[3,1,2]);



        % testing data and labels
        predictor = [x_int; y_int];

        outcome = [ones(length(x_int(:,1)),1); zeros(length(x_int(:,1)),1)];


        
        % evaluation of model
        correct = sum((predict(Mdl,predictor) == outcome))/length(outcome);


        % record accuracy values
        int_acc(i,j) = correct;


        end
clc
end



clear i j x_int y_int predictor outcome Mdl correct x y training_fraction iterations x_test x_train...
    y_test y_train field_name cvp int_cross_val




end


