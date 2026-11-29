function matlab --wraps='QT_A_PLATFORM=xcb /usr/local/MATLAB/R2026a/bin/matlab'
    env QT_QPA_PLATFORM=xcb /usr/bin/matlab $argv
end
