
Col = [0 0.4470 0.7410;
    0.8500 0.3250 0.0980;
    0.9290 0.6940 0.1250;
    0.4940 0.1840 0.5560;
    0.4660 0.6740 0.1880;
    0.3010 0.7450 0.9330;
    0.6350 0.0780 0.1840];

% 动态轨迹参数
FX = out.HH;
FY = out.HY;
T = length(out.tout);

% 计算关键时间点索引
t_markers = round([0.2, 0.5, 0.8] * T);
theta = linspace(0, 2*pi, 100); % 圆的参数

figure();
hold on;box on;
grid on;

% % 设置坐标轴范围和刻度
% xlim([-10, 60]); % 设置 X 轴范围
% ylim([-10, 30]); % 设置 Y 轴范围
% xticks(-10:10:60); % 设置 X 轴刻度
% yticks(-10:10:30); % 设置 Y 轴刻度
xlabel('Time(s)');
ylabel('Position');

% 初始化动态对象
h1 = plot(FX(1,1), FY(1,1), 'o', 'MarkerSize', 8, 'MarkerFaceColor', Col(2,:), 'MarkerEdgeColor', 'k');
h2 = plot(FX(1,2), FY(1,2), 'o', 'MarkerSize', 8, 'MarkerFaceColor', Col(3,:), 'MarkerEdgeColor', 'k');
h3 = plot(FX(1,3), FY(1,3), 'o', 'MarkerSize', 8, 'MarkerFaceColor', Col(4,:), 'MarkerEdgeColor', 'k');

% 初始化轨迹线
% traj1 = plot(FX(1,1), FY(1,1), '--', 'Color', Col(2,:));
% traj2 = plot(FX(1,2), FY(1,2), '--', 'Color', Col(3,:));
% traj3 = plot(FX(1,3), FY(1,3), '--', 'Color', Col(4,:));
% 初始化轨迹线
traj1 = plot(FX(1,1), FY(1,1), '-', 'Color', Col(2,:), 'LineWidth', 1.6); %
traj2 = plot(FX(1,2), FY(1,2), '--', 'Color', Col(3,:));
traj3 = plot(FX(1,3), FY(1,3), '--', 'Color', Col(4,:));

% 初始化动态圆
dynamic_circle = plot(0,0,'k-');

% 初始化中心点轨迹线（虚线）
center_traj = plot(0,0,'--','Color',Col(1,:));

% 初始化中心点（星星符号，只显示最新位置）
center_point = plot(0,0,'p', 'MarkerSize', 10, 'MarkerFaceColor', Col(1,:), 'MarkerEdgeColor', 'k');

% 预分配快照存储
snapshots = gobjects(3,4); % 存储3个时刻的[点1,点2,点3,圆]

% 定义中心轨迹
center_x = linspace(0,50,T);
center_y = linspace(0,15,T);

% for i = 1:T
%     % 更新中心点
%     current_center = [center_x(i), center_y(i)];
% 
%     % 调整坐标
%     FX(i,:) = FX(i,:) - mean(FX(i,:)) + current_center(1);
%     FY(i,:) = FY(i,:) - mean(FY(i,:)) + current_center(2);
% 
%     % 更新动态点
%     set(h1, 'XData',FX(i,1), 'YData',FY(i,1));
%     set(h2, 'XData',FX(i,2), 'YData',FY(i,2));
%     set(h3, 'XData',FX(i,3), 'YData',FY(i,3));
% 
%     % 更新轨迹
%     set(traj1, 'XData',FX(1:i,1), 'YData',FY(1:i,1));
%     set(traj2, 'XData',FX(1:i,2), 'YData',FY(1:i,2));
%     set(traj3, 'XData',FX(1:i,3), 'YData',FY(1:i,3));
% 
%     % 计算当前外接圆
%     A = [FX(i,1), FY(i,1)];
%     B = [FX(i,2), FY(i,2)];
%     C = [FX(i,3), FY(i,3)];
%     [center, radius] = circumcircle(A,B,C);
% 
%     % 更新动态圆
%     set(dynamic_circle, 'XData',center(1)+radius*cos(theta),...
%         'YData',center(2)+radius*sin(theta));
% 
%     % 更新中心点轨迹线
%     set(center_traj, 'XData',center_x(1:i), 'YData',center_y(1:i));
% 
%     % 更新中心点（星星符号，只显示最新位置）
%     set(center_point, 'XData',center_x(i), 'YData',center_y(i));
% 
%     % 检查是否为关键时间点
%     if ismember(i, t_markers)
%         idx = find(t_markers == i);
% 
%         % 绘制快照点（颜色与动态点一致）
%         snapshots(idx,1) = plot(FX(i,1), FY(i,1), 'o',...
%             'MarkerSize',8,...
%             'MarkerFaceColor',Col(2,:),... % 与 h1 颜色一致
%             'MarkerEdgeColor','k');
%         snapshots(idx,2) = plot(FX(i,2), FY(i,2), 'o',...
%             'MarkerSize',8,...
%             'MarkerFaceColor',Col(3,:),... % 与 h2 颜色一致
%             'MarkerEdgeColor','k');
%         snapshots(idx,3) = plot(FX(i,3), FY(i,3), 'o',...
%             'MarkerSize',8,...
%             'MarkerFaceColor',Col(4,:),... % 与 h3 颜色一致
%             'MarkerEdgeColor','k');
% 
%         % 绘制快照外接圆（虚线）
%         snapshots(idx,4) = plot(center(1)+radius*cos(theta),...
%             center(2)+radius*sin(theta),...
%             '--','LineWidth',1.5,...
%             'Color',Col(idx+1,:)); % 使用固定颜色
% 
%         % % 添加时间标识和箭头
%         % time_labels = {'t=0.2T', 't=0.5T', 't=0.8T'}; % 时间标签
%         % text_offset = [5, 5; 5, -10; 5, 5]; % 文本偏移量，避免重叠
%         % arrow_offset = [10, 10; 10, -15; 10, 10]; % 箭头偏移量
%         % 
%         % % 添加时间标识
%         % text(center(1) + text_offset(idx,1), center(2) + text_offset(idx,2),...
%         %     time_labels{idx}, 'Color', 'k', 'FontSize', 10, 'HorizontalAlignment', 'left');
%         % 
%         % % 获取当前坐标轴范围
%         % ax = gca;
%         % ax_pos = ax.Position; % 获取坐标轴在图窗中的位置和大小
%         % xlims = ax.XLim; % 获取 X 轴范围
%         % ylims = ax.YLim; % 获取 Y 轴范围
%         % 
%         % % 将数据坐标转换为归一化坐标
%         % arrow_start_x = (center(1) + arrow_offset(idx,1) - xlims(1)) / (xlims(2) - xlims(1)) * ax_pos(3) + ax_pos(1);
%         % arrow_start_y = (center(2) + arrow_offset(idx,2) - ylims(1)) / (ylims(2) - ylims(1)) * ax_pos(4) + ax_pos(2);
%         % arrow_end_x = (center(1) + radius*cos(pi/4) - xlims(1)) / (xlims(2) - xlims(1)) * ax_pos(3) + ax_pos(1);
%         % arrow_end_y = (center(2) + radius*sin(pi/4) - ylims(1)) / (ylims(2) - ylims(1)) * ax_pos(4) + ax_pos(2);
%         % 
%         % % 添加箭头指向外接圆
%         % annotation('arrow',...
%         %     [arrow_start_x, arrow_end_x],...
%         %     [arrow_start_y, arrow_end_y],...
%         %     'Color', 'k', 'LineWidth', 1.2);
% 
% 
%     end
% 
%     pause(0.05);
%     drawnow;
% end




% 初始化连接线段
center_line1 = plot([center_x(1), FX(1,1)], [center_y(1), FY(1,1)], '--', 'Color', Col(6,:), 'LineWidth', 1.2);
center_line2 = plot([center_x(1), FX(1,2)], [center_y(1), FY(1,2)], '--', 'Color', Col(6,:), 'LineWidth', 1.2);
center_line3 = plot([center_x(1), FX(1,3)], [center_y(1), FY(1,3)], '--', 'Color', Col(6,:), 'LineWidth', 1.2);

for i = 1:T
    % 更新中心点
    current_center = [center_x(i), center_y(i)];
    
    % 调整坐标
    FX(i,:) = FX(i,:) - mean(FX(i,:)) + current_center(1);
    FY(i,:) = FY(i,:) - mean(FY(i,:)) + current_center(2);
    
    % 更新动态点
    set(h1, 'XData',FX(i,1), 'YData',FY(i,1));
    set(h2, 'XData',FX(i,2), 'YData',FY(i,2));
    set(h3, 'XData',FX(i,3), 'YData',FY(i,3));
    
    % 更新轨迹
    set(traj1, 'XData',FX(1:i,1), 'YData',FY(1:i,1));
    set(traj2, 'XData',FX(1:i,2), 'YData',FY(1:i,2));
    set(traj3, 'XData',FX(1:i,3), 'YData',FY(1:i,3));
    
    % 更新连接线段
    set(center_line1, 'XData',[center_x(i), FX(i,1)], 'YData',[center_y(i), FY(i,1)]);
    set(center_line2, 'XData',[center_x(i), FX(i,2)], 'YData',[center_y(i), FY(i,2)]);
    set(center_line3, 'XData',[center_x(i), FX(i,3)], 'YData',[center_y(i), FY(i,3)]);
    
    % 计算当前外接圆
    A = [FX(i,1), FY(i,1)];
    B = [FX(i,2), FY(i,2)];
    C = [FX(i,3), FY(i,3)];
    [center, radius] = circumcircle(A,B,C);
    
    % 更新动态圆
    set(dynamic_circle, 'XData',center(1)+radius*cos(theta),...
                        'YData',center(2)+radius*sin(theta));
    
    % 更新中心点轨迹线
    set(center_traj, 'XData',center_x(1:i), 'YData',center_y(1:i));
    
    % 更新中心点（星星符号，只显示最新位置）
    set(center_point, 'XData',center_x(i), 'YData',center_y(i));
    
    % 检查是否为关键时间点
    if ismember(i, t_markers)
        idx = find(t_markers == i);
        
        % 绘制快照点（颜色与动态点一致）
        snapshots(idx,1) = plot(FX(i,1), FY(i,1), 'o',...
                              'MarkerSize',8,...
                              'MarkerFaceColor',Col(2,:),... % 与 h1 颜色一致
                              'MarkerEdgeColor','k');
        snapshots(idx,2) = plot(FX(i,2), FY(i,2), 'o',...
                              'MarkerSize',8,...
                              'MarkerFaceColor',Col(3,:),... % 与 h2 颜色一致
                              'MarkerEdgeColor','k');
        snapshots(idx,3) = plot(FX(i,3), FY(i,3), 'o',...
                              'MarkerSize',8,...
                              'MarkerFaceColor',Col(4,:),... % 与 h3 颜色一致
                              'MarkerEdgeColor','k');
        
        % 绘制快照外接圆（虚线）
        snapshots(idx,4) = plot(center(1)+radius*cos(theta),...
                            center(2)+radius*sin(theta),...
                            '--','LineWidth',1.5,...
                            'Color',Col(idx+1,:)); % 使用固定颜色
        
        % % 添加时间标识和箭头
        % time_labels = {'t=0.2T', 't=0.5T', 't=0.8T'}; % 时间标签
        % text_offset = [5, 5; 5, -10; 5, 5]; % 文本偏移量，避免重叠
        % arrow_offset = [10, 10; 10, -15; 10, 10]; % 箭头偏移量
        % 
        % % 添加时间标识
        % text(center(1) + text_offset(idx,1), center(2) + text_offset(idx,2),...
        %      time_labels{idx}, 'Color', 'k', 'FontSize', 10, 'HorizontalAlignment', 'left');
        % 
        % % 获取当前坐标轴范围
        % ax = gca;
        % ax_pos = ax.Position; % 获取坐标轴在图窗中的位置和大小
        % xlims = ax.XLim; % 获取 X 轴范围
        % ylims = ax.YLim; % 获取 Y 轴范围
        % 
        % % 将数据坐标转换为归一化坐标
        % arrow_start_x = (center(1) + arrow_offset(idx,1) - xlims(1)) / (xlims(2) - xlims(1)) * ax_pos(3) + ax_pos(1);
        % arrow_start_y = (center(2) + arrow_offset(idx,2) - ylims(1)) / (ylims(2) - ylims(1)) * ax_pos(4) + ax_pos(2);
        % arrow_end_x = (center(1) + radius*cos(pi/4) - xlims(1)) / (xlims(2) - xlims(1)) * ax_pos(3) + ax_pos(1);
        % arrow_end_y = (center(2) + radius*sin(pi/4) - ylims(1)) / (ylims(2) - ylims(1)) * ax_pos(4) + ax_pos(2);
        % 
        % % 添加箭头指向外接圆
        % annotation('arrow',...
        %            [arrow_start_x, arrow_end_x],...
        %            [arrow_start_y, arrow_end_y],...
        %            'Color', 'k', 'LineWidth', 1.2);
    end
    
    pause(0.05);
    drawnow;
end




hold off;

% 添加图例（可选）
% legend([center_point,h1, h2, h3, dynamic_circle, center_traj, ],...
%     {'Leader', 'Follow1','Follow2','Follow3','Dynamic Formation','Leader Trajectory'});
legend([center_point,h1, h2, h3, dynamic_circle, center_traj, ],...
    {'领导者', 'QUAV1','QUAV2','QUAV3','时变编队','领导者轨迹'});

% 外接圆函数保持不变
function [center, radius] = circumcircle(A,B,C)
D = 2*(A(1)*(B(2)-C(2)) + B(1)*(C(2)-A(2)) + C(1)*(A(2)-B(2)));
Ux = ((A(1)^2+A(2)^2)*(B(2)-C(2)) + (B(1)^2+B(2)^2)*(C(2)-A(2)) +...
    (C(1)^2+C(2)^2)*(A(2)-B(2)))/D;
Uy = ((A(1)^2+A(2)^2)*(C(1)-B(1)) + (B(1)^2+B(2)^2)*(A(1)-C(1)) +...
    (C(1)^2+C(2)^2)*(B(1)-A(1)))/D;
center = [Ux, Uy];
radius = sqrt((A(1)-Ux)^2 + (A(2)-Uy)^2);
end
