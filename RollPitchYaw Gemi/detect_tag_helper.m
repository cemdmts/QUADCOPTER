function [eu_val, ev_val, det_val, id_val, yaw_val] = detect_tag_helper(img, u_c, v_c)
% DETECT_TAG_HELPER AprilTag detection and robust heading error calculation
eu_val  = 0.0;
ev_val  = 0.0;
det_val = 0.0;
id_val  = -1.0;
yaw_val = 0.0;

% Convert RGB to Grayscale if needed
if size(img, 3) == 3
    gray_img = rgb2gray(img);
else
    gray_img = img;
end

% Detect tag
[tagIds, tagLocs] = readAprilTag(gray_img, 'tag36h11');

if ~isempty(tagIds)
    det_val = 1.0;
    id_val  = double(tagIds(1));
    corners = tagLocs(:, :, 1); % [4 x 2]

    % 1. Tag Center Offset
    tag_center_u = mean(corners(:, 1));
    tag_center_v = mean(corners(:, 2));

    eu_val = double(tag_center_u - u_c);
    ev_val = double(tag_center_v - v_c);

    % 2. Robust Yaw Angle Calculation
    % MATLAB readAprilTag corners order:
    % 1: Top-Left, 2: Bottom-Left, 3: Bottom-Right, 4: Top-Right
    top_mid    = (corners(1, :) + corners(4, :)) / 2.0;
    bottom_mid = (corners(2, :) + corners(3, :)) / 2.0;

    % Vector pointing from bottom to top of the tag
    delta_u = double(top_mid(1) - bottom_mid(1));
    delta_v = double(top_mid(2) - bottom_mid(2));

    % Image plane heading error (0 rad when aligned with camera forward)
    % Note: Image v-axis points down, so -delta_v points forward/up
    yaw_val = atan2(delta_u, -delta_v);
end
end