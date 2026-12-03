clear; 
clc;

load('water_dataset.mat');

feature_names = {
    'conductance_max', ...
    'ph_max', ...
    'ph_min', ...
    'conductance_min', ...
    'conductance_mean', ...
    'oxygen_max', ...
    'oxygen_mean', ...
    'oxygen_min', ...
    'temp_mean', ...
    'temp_min', ...
    'temp_max'
    };

n_stations = length(location_ids);
n_train_days = length(X_tr);
n_test_days = length(X_te);

station_group = zeros(n_stations, 1);

for g = 1:length(location_group)
    station_group(location_group{g}) = g;
end

X_train = vertcat(X_tr{:});

y_train = Y_tr(:);

station_train = repmat(location_ids(:), ...
    n_train_days, 1);

day_train = repelem((1:n_train_days)', ...
    n_stations);

group_train = repmat(station_group, ...
    n_train_days, 1);

train = array2table(X_train, ...
    'VariableNames', feature_names);

train.station_id = station_train;
train.day = day_train;
train.water_system = group_train;
train.ph_response = y_train;

head(train)
size(train)

X_test = vertcat(X_te{:});

y_test = Y_te(:);

station_test = repmat(location_ids(:), ...
    n_test_days, 1);

day_test = repelem( ...
    (n_train_days + 1 : ...
    n_train_days + n_test_days)', ...
    n_stations);

group_test = repmat(station_group, ...
    n_test_days, 1);

test = array2table(X_test, ...
    'VariableNames', feature_names);

test.station_id = station_test;
test.day = day_test;
test.water_system = group_test;
test.ph_response = y_test;

head(test)
size(test)

size(train)
size(test)

% Verify 
isequaln(train{1:37, feature_names}, X_tr{1})

isequaln(train.ph_response(1:37), Y_tr(:,1))

writetable(train, 'water_train.csv');
writetable(test, 'water_test.csv');