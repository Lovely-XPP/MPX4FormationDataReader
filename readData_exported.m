classdef readData_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                    matlab.ui.Figure
        Button_export               matlab.ui.control.Button
        Label_6                     matlab.ui.control.Label
        Lamp                        matlab.ui.control.Lamp
        current_file                matlab.ui.control.EditField
        Label_4                     matlab.ui.control.Label
        read_file                   matlab.ui.control.Button
        TabGroup                    matlab.ui.container.TabGroup
        Tab_time                    matlab.ui.container.Tab
        Label_8                     matlab.ui.control.Label
        Tree_time_data_2            matlab.ui.container.CheckBoxTree
        time_data_position_2        matlab.ui.container.TreeNode
        xNode_2                     matlab.ui.container.TreeNode
        yNode_2                     matlab.ui.container.TreeNode
        zNode_2                     matlab.ui.container.TreeNode
        time_data_velocity_2        matlab.ui.container.TreeNode
        vxNode_2                    matlab.ui.container.TreeNode
        vyNode_2                    matlab.ui.container.TreeNode
        vzNode_2                    matlab.ui.container.TreeNode
        time_data_command_2         matlab.ui.container.TreeNode
        uxNode_2                    matlab.ui.container.TreeNode
        uyNode_2                    matlab.ui.container.TreeNode
        uzNode_2                    matlab.ui.container.TreeNode
        Tree_time_agent_2           matlab.ui.container.CheckBoxTree
        agent_time_2                matlab.ui.container.TreeNode
        Slider_time                 matlab.ui.control.RangeSlider
        Tree_time_data              matlab.ui.container.CheckBoxTree
        time_data_position          matlab.ui.container.TreeNode
        xNode                       matlab.ui.container.TreeNode
        yNode                       matlab.ui.container.TreeNode
        zNode                       matlab.ui.container.TreeNode
        time_data_velocity          matlab.ui.container.TreeNode
        vxNode                      matlab.ui.container.TreeNode
        vyNode                      matlab.ui.container.TreeNode
        vzNode                      matlab.ui.container.TreeNode
        time_data_command           matlab.ui.container.TreeNode
        uxNode                      matlab.ui.container.TreeNode
        uyNode                      matlab.ui.container.TreeNode
        uzNode                      matlab.ui.container.TreeNode
        Tree_time_agent             matlab.ui.container.CheckBoxTree
        agent_time                  matlab.ui.container.TreeNode
        UIAxes_time_2               matlab.ui.control.UIAxes
        UIAxes_time                 matlab.ui.control.UIAxes
        Tab_position                matlab.ui.container.Tab
        Label_9                     matlab.ui.control.Label
        Slider_position             matlab.ui.control.RangeSlider
        Tree_position               matlab.ui.container.CheckBoxTree
        agent_position              matlab.ui.container.TreeNode
        UIAxes_position             matlab.ui.control.UIAxes
        Tab_user_define             matlab.ui.container.Tab
        Label_7                     matlab.ui.control.Label
        Slider_user_define          matlab.ui.control.RangeSlider
        YButtonGroup_user_define_2  matlab.ui.container.ButtonGroup
        uzButton_y_2                matlab.ui.control.RadioButton
        uyButton_y_2                matlab.ui.control.RadioButton
        uxButton_y_2                matlab.ui.control.RadioButton
        vzButton_y_2                matlab.ui.control.RadioButton
        vyButton_y_2                matlab.ui.control.RadioButton
        vxButton_y_2                matlab.ui.control.RadioButton
        zButton_y_2                 matlab.ui.control.RadioButton
        yButton_y_2                 matlab.ui.control.RadioButton
        xButton_y_2                 matlab.ui.control.RadioButton
        Tree_user_define_2          matlab.ui.container.CheckBoxTree
        agent_user_define_2         matlab.ui.container.TreeNode
        XButtonGroup_user_define_2  matlab.ui.container.ButtonGroup
        uzButton_x_2                matlab.ui.control.RadioButton
        uyButton_x_2                matlab.ui.control.RadioButton
        uxButton_x_2                matlab.ui.control.RadioButton
        vzButton_x_2                matlab.ui.control.RadioButton
        vyButton_x_2                matlab.ui.control.RadioButton
        vxButton_x_2                matlab.ui.control.RadioButton
        zButton_x_2                 matlab.ui.control.RadioButton
        yButton_x_2                 matlab.ui.control.RadioButton
        xButton_x_2                 matlab.ui.control.RadioButton
        YButtonGroup_user_define    matlab.ui.container.ButtonGroup
        uzButton_y                  matlab.ui.control.RadioButton
        uyButton_y                  matlab.ui.control.RadioButton
        uxButton_y                  matlab.ui.control.RadioButton
        vzButton_y                  matlab.ui.control.RadioButton
        vyButton_y                  matlab.ui.control.RadioButton
        vxButton_y                  matlab.ui.control.RadioButton
        zButton_y                   matlab.ui.control.RadioButton
        yButton_y                   matlab.ui.control.RadioButton
        xButton_y                   matlab.ui.control.RadioButton
        Tree_user_define            matlab.ui.container.CheckBoxTree
        agent_user_define           matlab.ui.container.TreeNode
        XButtonGroup_user_define    matlab.ui.container.ButtonGroup
        uzButton_x                  matlab.ui.control.RadioButton
        uyButton_x                  matlab.ui.control.RadioButton
        uxButton_x                  matlab.ui.control.RadioButton
        vzButton_x                  matlab.ui.control.RadioButton
        vyButton_x                  matlab.ui.control.RadioButton
        vxButton_x                  matlab.ui.control.RadioButton
        zButton_x                   matlab.ui.control.RadioButton
        yButton_x                   matlab.ui.control.RadioButton
        xButton_x                   matlab.ui.control.RadioButton
        UIAxes_user_define_2        matlab.ui.control.UIAxes
        UIAxes_user_define          matlab.ui.control.UIAxes
        GUILabel                    matlab.ui.control.Label
    end

    
    properties (Access = private)
        Property % Description
        data = [];
        time = [];
        data_string_ = {"_x", "_y", "_z", "_vx", "_vy", "_vz", "_ux", "_uy", "_uz"};
        data_string = {"x", "y", "z", "vx", "vy", "vz", "ux", "uy", "uz"};
        child_nodes = [];
        time_agents = [];
        position_agents = [];
        user_define_agents = [];
        running = false;
    end
    
    methods (Access = private)
        % 读取csv文件
        function results = read_csv(app, file)
            % 默认为假
            results = false;

            % 读取csv为table格式
            origin_table = readtable(file, 'VariableNamingRule', 'preserve');

            % 检查数据长度
            var_names = origin_table.Properties.VariableNames;
            data_count = length(var_names);
            var_count = length(app.data_string);
            if mod(data_count - 3, var_count)
                return;
            end
            agent_count = floor((data_count - 3) / length(app.data_string));
            if var_names{1} ~= "Time"
                return;
            end
            
            % 初始化临时变量
            tmp_data = struct('x', 0, 'y', 0, 'z', 0, ...
                'vx', 0, 'vy', 0 , 'vz', 0, 'ux', 0, 'uy', 0, 'uz', 0);
            % 遍历每个无人机
            for i = 1:agent_count
                % 遍历每个变量
                for j = 1:var_count
                    idx = (i - 1) * var_count + j + 3;
                    if ~contains(var_names{idx}, app.data_string{j})
                        return;
                    end
                    tmp_single_data = origin_table(:, idx).Variables;
                    tmp_single_data(1) = [];
                    eval(sprintf("tmp_data(%d).%s = tmp_single_data;", i, app.data_string{j}));
                end
            end

            % 更新数据
            tmp_time = origin_table.Time;
            tmp_time(1) = [];
            tmp_time = tmp_time - tmp_time(1);
            app.time = tmp_time;
            app.data = tmp_data;
            results = true;

            % 更新组件
            % 更新文件显示
            app.current_file.Value = file;
            % 更新时间滑动范围 - Time
            time_max = floor(tmp_time(end)) + 1;
            app.Slider_time.Limits = [0, time_max];
            major_ticks = linspace(0, time_max, 9);
            major_ticks_labels = cell(1, length(major_ticks));
            for i = 1:length(major_ticks)
                major_ticks_labels{i} = num2str(major_ticks(i), '%.0f');
            end
            app.Slider_time.MajorTicks = major_ticks;
            app.Slider_time.MajorTickLabels = major_ticks_labels;
            app.Slider_time.MinorTicks = linspace(0, time_max, 41);
            app.Slider_time.Value = [0, time_max];
            % 更新时间滑动范围 - Position
            app.Slider_position.Limits = [0, time_max];
            app.Slider_position.MajorTicks = major_ticks;
            app.Slider_position.MajorTickLabels = major_ticks_labels;
            app.Slider_position.MinorTicks = linspace(0, time_max, 41);
            app.Slider_position.Value = [0, time_max];
            % 更新时间滑动范围 - User Define
            app.Slider_user_define.Limits = [0, time_max];
            app.Slider_user_define.MajorTicks = major_ticks;
            app.Slider_user_define.MajorTickLabels = major_ticks_labels;
            app.Slider_user_define.MinorTicks = linspace(0, time_max, 41);
            app.Slider_user_define.Value = [0, time_max];
            % 更新无人机树节点
            for i = app.agent_time.Children
                delete(i);
            end
            for i = app.agent_time_2.Children
                delete(i);
            end
            for i = app.agent_position.Children
                delete(i);
            end
            for i = app.agent_user_define.Children
                delete(i);
            end
            for i = app.agent_user_define_2.Children
                delete(i);
            end
            for i = 1:agent_count
                txt = sprintf("无人机%d", i);
                uitreenode(app.agent_time, "Text", txt, "NodeData", i);
                uitreenode(app.agent_time_2, "Text", txt, "NodeData", i);
                uitreenode(app.agent_position, "Text", txt, "NodeData", i);
                uitreenode(app.agent_user_define, "Text", txt, "NodeData", i);
                uitreenode(app.agent_user_define_2, "Text", txt, "NodeData", i);
            end
            app.agent_time.expand();
            app.agent_time_2.expand();
            app.agent_position.expand();
            app.agent_user_define.expand();
            app.agent_user_define_2.expand();
        end
        
        % 更新时间序列图像 - 1
        function update_time_figure(app, time_range)
            if (~app.running)
                return;
            end
            % 初始化
            cla(app.UIAxes_time); 
            agent_nodes = app.Tree_time_agent.CheckedNodes;
            data_nodes = app.Tree_time_data.CheckedNodes;

            % 检查是否为空
            if isempty(agent_nodes) || isempty(data_nodes)
                return;
            end

            % 绘图
            lgd = {};
            hold(app.UIAxes_time, "on");
            for i = 1:length(agent_nodes)
                agent = agent_nodes(i).NodeData;
                if isempty(agent)
                    continue;
                end
                for j = 1:length(data_nodes)
                    data_node = data_nodes(j).Text;
                    if length(data_node) > 2
                        continue;
                    end
                    tmp_data = eval(sprintf("app.data(%d).%s", agent, data_node));
                    tmp_data = tmp_data(all([app.time < time_range(2), app.time > time_range(1)], 2));
                    tmp_time = app.time(all([app.time < time_range(2), app.time > time_range(1)], 2));
                    if data_node == "x" || data_node == "y" || data_node == "z"
                        plot(app.UIAxes_time, tmp_time, tmp_data, "LineWidth", 2);
                    end
                    if data_node == "vx" || data_node == "vy" || data_node == "vz"
                        plot(app.UIAxes_time, tmp_time, tmp_data, "LineWidth", 2);
                    end
                    if data_node == "ux" || data_node == "uy" || data_node == "uz"
                        plot(app.UIAxes_time, tmp_time, tmp_data, "--", "LineWidth", 2);
                    end
                    lgd = [lgd, sprintf("%d - %s", agent, data_node)];
                end
                if ~isempty(lgd)
                    legend(app.UIAxes_time, lgd, "FontName", "Times New Roman", 'NumColumns', length(agent_nodes), 'Location', 'best');
                end
            end
            xlim(app.UIAxes_time, time_range);
        end

        % 更新时间序列图像 - 2
        function update_time_figure_2(app, time_range)
            if (~app.running)
                return;
            end
            % 初始化
            cla(app.UIAxes_time_2); 
            agent_nodes = app.Tree_time_agent_2.CheckedNodes;
            data_nodes = app.Tree_time_data_2.CheckedNodes;

            % 检查是否为空
            if isempty(agent_nodes) || isempty(data_nodes)
                return;
            end

            % 绘图
            lgd = {};
            hold(app.UIAxes_time_2, "on");
            for i = 1:length(agent_nodes)
                agent = agent_nodes(i).NodeData;
                if isempty(agent)
                    continue;
                end
                for j = 1:length(data_nodes)
                    data_node = data_nodes(j).Text;
                    if length(data_node) > 2
                        continue;
                    end
                    tmp_data = eval(sprintf("app.data(%d).%s", agent, data_node));
                    tmp_data = tmp_data(all([app.time < time_range(2), app.time > time_range(1)], 2));
                    tmp_time = app.time(all([app.time < time_range(2), app.time > time_range(1)], 2));
                    if data_node == "x" || data_node == "y" || data_node == "z"
                        plot(app.UIAxes_time_2, tmp_time, tmp_data, "LineWidth", 2);
                    end
                    if data_node == "vx" || data_node == "vy" || data_node == "vz"
                        plot(app.UIAxes_time_2, tmp_time, tmp_data, "LineWidth", 2);
                    end
                    if data_node == "ux" || data_node == "uy" || data_node == "uz"
                        plot(app.UIAxes_time_2, tmp_time, tmp_data, "--", "LineWidth", 2);
                    end
                    lgd = [lgd, sprintf("%d - %s", agent, data_node)];
                end
                if ~isempty(lgd)
                    legend(app.UIAxes_time_2, lgd, "FontName", "Times New Roman", 'NumColumns', length(agent_nodes), 'Location', 'best');
                end
            end
            xlim(app.UIAxes_time_2, time_range);
        end
        
        function update_position_figure(app, time_range)
            if (~app.running)
                return;
            end
            % 初始化
            cla(app.UIAxes_position); 
            % view(app.UIAxes_position, 37.5, 30);
            agent_nodes = app.Tree_position.CheckedNodes;

            % 检查是否为空
            if isempty(agent_nodes)
                return;
            end

            % 绘图
            lgd = {};
            fig = [];
            hold(app.UIAxes_position, "on");
            for i = 1:length(agent_nodes)
                agent = agent_nodes(i).NodeData;
                if isempty(agent)
                    continue;
                end
                xdata = app.data(agent).x;
                ydata = app.data(agent).y;
                zdata = app.data(agent).z;
                xdata = xdata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                ydata = ydata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                zdata = zdata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                zdata(end) = NaN;
                p = plot3(app.UIAxes_position, xdata, ydata, zdata, 'LineWidth', 2);
                fig = [fig, p];
                lgd = [lgd, sprintf("%d", agent)];
                plot3(app.UIAxes_position, xdata(end), ydata(end), zdata(end-1), '.', 'Color', p.Color, "MarkerSize", 25);
            end
            if ~isempty(lgd)
                legend(app.UIAxes_position, fig, lgd, "FontName", "Times New Roman", 'NumColumns', 1, 'Location', 'northeast');
            end
            % colorbar(app.UIAxes_position);
        end
        
        % 更新自定义图像
        function update_user_define_figure(app, time_range)
            if (~app.running)
                return;
            end
            % 初始化
            cla(app.UIAxes_user_define);
            agent_nodes = app.Tree_user_define.CheckedNodes;

            % 检查是否为空
            if isempty(agent_nodes)
                return;
            end

            % 绘图
            lgd = {};
            fig = [];
            hold(app.UIAxes_user_define, "on");
            x_selected = app.XButtonGroup_user_define.SelectedObject.Text;
            y_selected = app.YButtonGroup_user_define.SelectedObject.Text;
            xmin = zeros(1, length(agent_nodes));
            xmax = zeros(1, length(agent_nodes));
            for i = 1:length(agent_nodes)
                agent = agent_nodes(i).NodeData;
                xdata = eval(sprintf("app.data(%d).%s", agent, x_selected));
                ydata = eval(sprintf("app.data(%d).%s", agent, y_selected));
                xdata = xdata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                ydata = ydata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                if isempty(agent)
                    continue;
                end
                xmin(i) = min(xdata);
                xmax(i) = max(xdata);
                p = plot(app.UIAxes_user_define, xdata, ydata, 'LineWidth', 2);
                fig = [fig, p];
                plot(app.UIAxes_user_define, xdata(end), ydata(end), '.', 'MarkerSize', 25, 'Color', p.Color);
                lgd = [lgd, sprintf("%d", agent)];
            end
            % 图例
            if ~isempty(lgd)
                legend(app.UIAxes_user_define, fig, lgd, "FontName", "Times New Roman", 'NumColumns', 1, 'Location', 'best');
            end
            % 坐标轴标签
            if x_selected == "time"
                xlabel(app.UIAxes_user_define, "Time");
            else
                xlabel(app.UIAxes_user_define, x_selected);
            end
            if y_selected == "time"
                ylabel(app.UIAxes_user_define, "Time");
            else
                ylabel(app.UIAxes_user_define, y_selected);
            end
            % x轴范围
            xlim(app.UIAxes_user_define, [min(xmin), max(xmax)]);
        end
        
        % 更新自定义图像 - 2
        function update_user_define_figure_2(app, time_range)
            if (~app.running)
                return;
            end
            % 初始化
            cla(app.UIAxes_user_define_2);
            agent_nodes = app.Tree_user_define_2.CheckedNodes;

            % 检查是否为空
            if isempty(agent_nodes)
                return;
            end

            % 绘图
            lgd = {};
            fig = [];
            hold(app.UIAxes_user_define_2, "on");
            x_selected = app.XButtonGroup_user_define_2.SelectedObject.Text;
            y_selected = app.YButtonGroup_user_define_2.SelectedObject.Text;
            xmin = zeros(1, length(agent_nodes));
            xmax = zeros(1, length(agent_nodes));
            for i = 1:length(agent_nodes)
                agent = agent_nodes(i).NodeData;
                xdata = eval(sprintf("app.data(%d).%s", agent, x_selected));
                ydata = eval(sprintf("app.data(%d).%s", agent, y_selected));
                xdata = xdata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                ydata = ydata(all([app.time < time_range(2), app.time > time_range(1)], 2));
                if isempty(agent)
                    continue;
                end
                xmin(i) = min(xdata);
                xmax(i) = max(xdata);
                p = plot(app.UIAxes_user_define_2, xdata, ydata, 'LineWidth', 2);
                fig = [fig, p];
                plot(app.UIAxes_user_define_2, xdata(end), ydata(end), '.', 'MarkerSize', 25, 'Color', p.Color);
                lgd = [lgd, sprintf("%d", agent)];
            end
            % 图例
            if ~isempty(lgd)
                legend(app.UIAxes_user_define_2, fig, lgd, "FontName", "Times New Roman", 'NumColumns', 1, 'Location', 'best');
            end
            % 坐标轴标签
            if x_selected == "time"
                xlabel(app.UIAxes_user_define_2, "Time");
            else
                xlabel(app.UIAxes_user_define_2, x_selected);
            end
            if y_selected == "time"
                ylabel(app.UIAxes_user_define_2, "Time");
            else
                ylabel(app.UIAxes_user_define_2, y_selected);
            end
            % x轴范围
            xlim(app.UIAxes_user_define_2, [min(xmin), max(xmax)]);
        end
    end
    

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
            % 坐标轴设置
            grid(app.UIAxes_position, "on"); 
            grid(app.UIAxes_time, "on");
            grid(app.UIAxes_time_2, "on");
            grid(app.UIAxes_user_define, "on");
            grid(app.UIAxes_user_define_2, "on");
            view(app.UIAxes_position, -37.5, 30);
            % 导出设置关闭
            app.Button_export.Enable = "off";
            % 节点树全展开
            app.Tree_time_data.expand();
            app.Tree_time_data_2.expand();
        end

        % Button pushed function: read_file
        function read_fileButtonPushed(app, event)
            [file, path] = uigetfile('*.csv','Select Data File','');
            % user cancel operation
            if path == 0
                app.Button_export.Enable = "off";
                app.running = false;
                app.Lamp.Color = [1, 0, 0];
                return;
            end
            filepath = [path file];
            if (~app.read_csv(filepath))
                uialert(app.UIFigure, ['打开的文件 [' filepath '] 不是导出的数据格式文件！'], "打开数据文件错误");
                app.running = false;
                app.Lamp.Color = [1, 0, 0];
                app.Button_export.Enable = "off";
                return;
            end
            app.Button_export.Enable = "on";
            app.running = true;
            app.Lamp.Color = [0, 1, 0];
        end

        % Callback function: Tree_time_agent
        function Tree_time_agentCheckedNodesChanged(app, event)
            app.update_time_figure(app.Slider_time.Value);
        end

        % Callback function: Tree_time_data
        function Tree_time_dataCheckedNodesChanged(app, event)
            app.update_time_figure(app.Slider_time.Value);
        end

        % Callback function: Tree_time_agent_2
        function Tree_time_agent_2CheckedNodesChanged(app, event)
            app.update_time_figure_2(app.Slider_user_define.Value);
        end

        % Callback function: Tree_time_data_2
        function Tree_time_data_2CheckedNodesChanged(app, event)
            app.update_time_figure_2(app.Slider_user_define.Value);
        end

        % Value changed function: Slider_time
        function Slider_timeValueChanged(app, event)
            app.update_time_figure(app.Slider_time.Value);
            app.update_time_figure_2(app.Slider_time.Value);
        end

        % Value changing function: Slider_time
        function Slider_timeValueChanging(app, event)
            changingValue = event.Value;
            app.update_time_figure(changingValue);
            app.update_time_figure_2(changingValue);
        end

        % Callback function: Tree_position
        function Tree_positionCheckedNodesChanged(app, event)
            app.update_position_figure(app.Slider_position.Value);
        end

        % Value changed function: Slider_position
        function Slider_positionValueChanged(app, event)
            app.update_position_figure(app.Slider_position.Value);
        end

        % Value changing function: Slider_position
        function Slider_positionValueChanging(app, event)
            changingValue = event.Value;
            app.update_position_figure(changingValue);
        end

        % Selection changed function: XButtonGroup_user_define
        function XButtonGroup_user_defineSelectionChanged(app, event)
            app.update_user_define_figure(app.Slider_user_define.Value);
        end

        % Selection changed function: YButtonGroup_user_define
        function YButtonGroup_user_defineSelectionChanged(app, event)
            app.update_user_define_figure(app.Slider_user_define.Value);
        end

        % Callback function: Tree_user_define
        function Tree_user_defineCheckedNodesChanged(app, event)
            app.update_user_define_figure(app.Slider_user_define.Value);
        end

        % Selection changed function: XButtonGroup_user_define_2
        function XButtonGroup_user_define_2SelectionChanged(app, event)
            app.update_user_define_figure_2(app.Slider_user_define.Value);
        end

        % Selection changed function: YButtonGroup_user_define_2
        function YButtonGroup_user_define_2SelectionChanged(app, event)
            app.update_user_define_figure_2(app.Slider_user_define.Value);
        end

        % Callback function: Tree_user_define_2
        function Tree_user_define_2CheckedNodesChanged(app, event)
            app.update_user_define_figure_2(app.Slider_user_define.Value);
        end

        % Button pushed function: Button_export
        function Button_exportPushed(app, event)
            [outfile, outpath_] = uiputfile({'*.pdf'; '*.png'}, 'Save Figure', 'results.pdf');
            % user cancel operation
            if outpath_ == 0
                return;
            end
            if (app.TabGroup.SelectedTab.Title == "时间序列图")
                fig_objs = [app.UIAxes_time, app.UIAxes_time_2];
            end
            if (app.TabGroup.SelectedTab.Title == "三维位置图")
                fig_objs = app.UIAxes_position;
            end
            if (app.TabGroup.SelectedTab.Title == "自定义二维图")
                fig_objs = [app.UIAxes_user_define, app.UIAxes_user_define_2];
            end
            % show progress bar
            progress = uiprogressdlg(app.UIFigure, "Message", "正在准备导出 ...");
            [~, filename, extension] = fileparts(outfile);
            outpath = cell(1, length(fig_objs));
            for i = 1:length(fig_objs)
                outpath{i} = [outpath_, filename, sprintf('_%d', i), extension];
            end
            pause(1);
            try
                if extension == ".png"
                    progress.Message = "正在导出图片 ...";
                    progress.Value = 0.2;
                    pause(0.5);
                    progress.Value = 0.4;
                    pause(0.5);
                    progress.Value = 0.6;
                    for i = 1:length(fig_objs)
                        exportgraphics(fig_objs(i), outpath{i}, "ContentType", "image", 'Resolution', 600);
                    end
                    progress.Value = 0.8;
                    pause(0.5);
                    progress.Value = 1;
                else
                    progress.Message = "正在导出图片 ...";
                    progress.Value = 0.2;
                    pause(0.5);
                    progress.Value = 0.4;
                    pause(0.5);
                    progress.Value = 0.6;
                    for i = 1:length(fig_objs)
                        exportgraphics(fig_objs(i), outpath{i}, "ContentType", "vector", 'BackgroundColor','none');
                    end
                    progress.Value = 0.8;
                    pause(0.5);
                    progress.Value = 1;
                end
            catch exception
                uialert(app.UIFigure, exception.message, "导出结果图片错误");
                return;
            end
            all_outpath = '';
            for i = 1:length(fig_objs)
                all_outpath = [all_outpath, outpath{i}, newline];
            end
            uialert(app.UIFigure, sprintf('成功导出结果到文件:\n%s', all_outpath), '结果导出成功', 'Icon', 'success');
        end

        % Value changed function: Slider_user_define
        function Slider_user_defineValueChanged(app, event)
            app.update_user_define_figure(app.Slider_user_define.Value);
            app.update_user_define_figure_2(app.Slider_user_define.Value);
        end

        % Value changing function: Slider_user_define
        function Slider_user_defineValueChanging(app, event)
            changingValue = event.Value;
            app.update_user_define_figure(changingValue);
            app.update_user_define_figure_2(changingValue);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [1 1 1];
            app.UIFigure.Position = [100 100 1036 789];
            app.UIFigure.Name = 'MATLAB App';

            % Create GUILabel
            app.GUILabel = uilabel(app.UIFigure);
            app.GUILabel.HorizontalAlignment = 'center';
            app.GUILabel.FontSize = 24;
            app.GUILabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.GUILabel.Position = [374 749 280 31];
            app.GUILabel.Text = '地面站数据读取 GUI 程序';

            % Create TabGroup
            app.TabGroup = uitabgroup(app.UIFigure);
            app.TabGroup.Position = [1 1 1036 695];

            % Create Tab_time
            app.Tab_time = uitab(app.TabGroup);
            app.Tab_time.Title = '时间序列图';
            app.Tab_time.BackgroundColor = [1 1 1];
            app.Tab_time.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];

            % Create UIAxes_time
            app.UIAxes_time = uiaxes(app.Tab_time);
            xlabel(app.UIAxes_time, 'Time')
            ylabel(app.UIAxes_time, 'Variable')
            zlabel(app.UIAxes_time, 'Z')
            app.UIAxes_time.FontName = 'Times New Roman';
            app.UIAxes_time.FontSize = 14;
            app.UIAxes_time.Position = [315 335 721 287];

            % Create UIAxes_time_2
            app.UIAxes_time_2 = uiaxes(app.Tab_time);
            xlabel(app.UIAxes_time_2, 'Time')
            ylabel(app.UIAxes_time_2, 'Variable')
            zlabel(app.UIAxes_time_2, 'Z')
            app.UIAxes_time_2.FontName = 'Times New Roman';
            app.UIAxes_time_2.FontSize = 14;
            app.UIAxes_time_2.Position = [314 11 721 313];

            % Create Tree_time_agent
            app.Tree_time_agent = uitree(app.Tab_time, 'checkbox');
            app.Tree_time_agent.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_time_agent.Position = [16 344 137 315];

            % Create agent_time
            app.agent_time = uitreenode(app.Tree_time_agent);
            app.agent_time.Text = '无人机';

            % Assign Checked Nodes
            app.Tree_time_agent.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_time_agentCheckedNodesChanged, true);

            % Create Tree_time_data
            app.Tree_time_data = uitree(app.Tab_time, 'checkbox');
            app.Tree_time_data.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_time_data.Position = [167 344 140 315];

            % Create time_data_position
            app.time_data_position = uitreenode(app.Tree_time_data);
            app.time_data_position.Text = '位置数据';

            % Create xNode
            app.xNode = uitreenode(app.time_data_position);
            app.xNode.Text = 'x';

            % Create yNode
            app.yNode = uitreenode(app.time_data_position);
            app.yNode.Text = 'y';

            % Create zNode
            app.zNode = uitreenode(app.time_data_position);
            app.zNode.Text = 'z';

            % Create time_data_velocity
            app.time_data_velocity = uitreenode(app.Tree_time_data);
            app.time_data_velocity.Text = '速度数据';

            % Create vxNode
            app.vxNode = uitreenode(app.time_data_velocity);
            app.vxNode.Text = 'vx';

            % Create vyNode
            app.vyNode = uitreenode(app.time_data_velocity);
            app.vyNode.Text = 'vy';

            % Create vzNode
            app.vzNode = uitreenode(app.time_data_velocity);
            app.vzNode.Text = 'vz';

            % Create time_data_command
            app.time_data_command = uitreenode(app.Tree_time_data);
            app.time_data_command.Text = '指令数据';

            % Create uxNode
            app.uxNode = uitreenode(app.time_data_command);
            app.uxNode.Text = 'ux';

            % Create uyNode
            app.uyNode = uitreenode(app.time_data_command);
            app.uyNode.Text = 'uy';

            % Create uzNode
            app.uzNode = uitreenode(app.time_data_command);
            app.uzNode.Text = 'uz';

            % Assign Checked Nodes
            app.Tree_time_data.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_time_dataCheckedNodesChanged, true);

            % Create Slider_time
            app.Slider_time = uislider(app.Tab_time, 'range');
            app.Slider_time.Limits = [0 0.1];
            app.Slider_time.ValueChangedFcn = createCallbackFcn(app, @Slider_timeValueChanged, true);
            app.Slider_time.ValueChangingFcn = createCallbackFcn(app, @Slider_timeValueChanging, true);
            app.Slider_time.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Slider_time.Position = [362 657 658 3];
            app.Slider_time.Value = [0 0.1];

            % Create Tree_time_agent_2
            app.Tree_time_agent_2 = uitree(app.Tab_time, 'checkbox');
            app.Tree_time_agent_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_time_agent_2.Position = [15 11 137 315];

            % Create agent_time_2
            app.agent_time_2 = uitreenode(app.Tree_time_agent_2);
            app.agent_time_2.Text = '无人机';

            % Assign Checked Nodes
            app.Tree_time_agent_2.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_time_agent_2CheckedNodesChanged, true);

            % Create Tree_time_data_2
            app.Tree_time_data_2 = uitree(app.Tab_time, 'checkbox');
            app.Tree_time_data_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_time_data_2.Position = [166 11 140 315];

            % Create time_data_position_2
            app.time_data_position_2 = uitreenode(app.Tree_time_data_2);
            app.time_data_position_2.Text = '位置数据';

            % Create xNode_2
            app.xNode_2 = uitreenode(app.time_data_position_2);
            app.xNode_2.Text = 'x';

            % Create yNode_2
            app.yNode_2 = uitreenode(app.time_data_position_2);
            app.yNode_2.Text = 'y';

            % Create zNode_2
            app.zNode_2 = uitreenode(app.time_data_position_2);
            app.zNode_2.Text = 'z';

            % Create time_data_velocity_2
            app.time_data_velocity_2 = uitreenode(app.Tree_time_data_2);
            app.time_data_velocity_2.Text = '速度数据';

            % Create vxNode_2
            app.vxNode_2 = uitreenode(app.time_data_velocity_2);
            app.vxNode_2.Text = 'vx';

            % Create vyNode_2
            app.vyNode_2 = uitreenode(app.time_data_velocity_2);
            app.vyNode_2.Text = 'vy';

            % Create vzNode_2
            app.vzNode_2 = uitreenode(app.time_data_velocity_2);
            app.vzNode_2.Text = 'vz';

            % Create time_data_command_2
            app.time_data_command_2 = uitreenode(app.Tree_time_data_2);
            app.time_data_command_2.Text = '指令数据';

            % Create uxNode_2
            app.uxNode_2 = uitreenode(app.time_data_command_2);
            app.uxNode_2.Text = 'ux';

            % Create uyNode_2
            app.uyNode_2 = uitreenode(app.time_data_command_2);
            app.uyNode_2.Text = 'uy';

            % Create uzNode_2
            app.uzNode_2 = uitreenode(app.time_data_command_2);
            app.uzNode_2.Text = 'uz';

            % Assign Checked Nodes
            app.Tree_time_data_2.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_time_data_2CheckedNodesChanged, true);

            % Create Label_8
            app.Label_8 = uilabel(app.Tab_time);
            app.Label_8.HorizontalAlignment = 'center';
            app.Label_8.FontSize = 14;
            app.Label_8.Position = [308 643 47 22];
            app.Label_8.Text = '时间轴';

            % Create Tab_position
            app.Tab_position = uitab(app.TabGroup);
            app.Tab_position.Title = '三维位置图';
            app.Tab_position.BackgroundColor = [1 1 1];
            app.Tab_position.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];

            % Create UIAxes_position
            app.UIAxes_position = uiaxes(app.Tab_position);
            xlabel(app.UIAxes_position, 'X')
            ylabel(app.UIAxes_position, 'Y')
            zlabel(app.UIAxes_position, 'Z')
            app.UIAxes_position.FontName = 'Times New Roman';
            app.UIAxes_position.FontSize = 14;
            app.UIAxes_position.Position = [295 16 739 606];

            % Create Tree_position
            app.Tree_position = uitree(app.Tab_position, 'checkbox');
            app.Tree_position.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_position.Position = [16 16 262 646];

            % Create agent_position
            app.agent_position = uitreenode(app.Tree_position);
            app.agent_position.Text = '无人机';

            % Assign Checked Nodes
            app.Tree_position.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_positionCheckedNodesChanged, true);

            % Create Slider_position
            app.Slider_position = uislider(app.Tab_position, 'range');
            app.Slider_position.Limits = [0 0.1];
            app.Slider_position.ValueChangedFcn = createCallbackFcn(app, @Slider_positionValueChanged, true);
            app.Slider_position.ValueChangingFcn = createCallbackFcn(app, @Slider_positionValueChanging, true);
            app.Slider_position.Position = [344 657 681 3];
            app.Slider_position.Value = [0 0.1];

            % Create Label_9
            app.Label_9 = uilabel(app.Tab_position);
            app.Label_9.HorizontalAlignment = 'center';
            app.Label_9.FontSize = 14;
            app.Label_9.Position = [283 643 47 22];
            app.Label_9.Text = '时间轴';

            % Create Tab_user_define
            app.Tab_user_define = uitab(app.TabGroup);
            app.Tab_user_define.Title = '自定义二维图';
            app.Tab_user_define.BackgroundColor = [1 1 1];
            app.Tab_user_define.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];

            % Create UIAxes_user_define
            app.UIAxes_user_define = uiaxes(app.Tab_user_define);
            xlabel(app.UIAxes_user_define, 'X')
            ylabel(app.UIAxes_user_define, 'Y')
            zlabel(app.UIAxes_user_define, 'Z')
            app.UIAxes_user_define.FontName = 'Times New Roman';
            app.UIAxes_user_define.FontSize = 14;
            app.UIAxes_user_define.Position = [334 327 701 301];

            % Create UIAxes_user_define_2
            app.UIAxes_user_define_2 = uiaxes(app.Tab_user_define);
            xlabel(app.UIAxes_user_define_2, 'X')
            ylabel(app.UIAxes_user_define_2, 'Y')
            zlabel(app.UIAxes_user_define_2, 'Z')
            app.UIAxes_user_define_2.FontName = 'Times New Roman';
            app.UIAxes_user_define_2.FontSize = 14;
            app.UIAxes_user_define_2.Position = [335 16 701 308];

            % Create XButtonGroup_user_define
            app.XButtonGroup_user_define = uibuttongroup(app.Tab_user_define);
            app.XButtonGroup_user_define.SelectionChangedFcn = createCallbackFcn(app, @XButtonGroup_user_defineSelectionChanged, true);
            app.XButtonGroup_user_define.Title = 'X轴数据';
            app.XButtonGroup_user_define.BackgroundColor = [1 1 1];
            app.XButtonGroup_user_define.Position = [125 349 100 313];

            % Create xButton_x
            app.xButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.xButton_x.Text = 'x';
            app.xButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.xButton_x.Position = [8 264 65 22];
            app.xButton_x.Value = true;

            % Create yButton_x
            app.yButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.yButton_x.Text = 'y';
            app.yButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yButton_x.Position = [8 231 65 22];

            % Create zButton_x
            app.zButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.zButton_x.Text = 'z';
            app.zButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.zButton_x.Position = [8 199 65 22];

            % Create vxButton_x
            app.vxButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.vxButton_x.Text = 'vx';
            app.vxButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vxButton_x.Position = [8 167 65 22];

            % Create vyButton_x
            app.vyButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.vyButton_x.Text = 'vy';
            app.vyButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vyButton_x.Position = [8 135 65 22];

            % Create vzButton_x
            app.vzButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.vzButton_x.Text = 'vz';
            app.vzButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vzButton_x.Position = [8 103 65 22];

            % Create uxButton_x
            app.uxButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.uxButton_x.Text = 'ux';
            app.uxButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uxButton_x.Position = [8 71 65 22];

            % Create uyButton_x
            app.uyButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.uyButton_x.Text = 'uy';
            app.uyButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uyButton_x.Position = [8 39 65 22];

            % Create uzButton_x
            app.uzButton_x = uiradiobutton(app.XButtonGroup_user_define);
            app.uzButton_x.Text = 'uz';
            app.uzButton_x.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uzButton_x.Position = [8 7 65 22];

            % Create Tree_user_define
            app.Tree_user_define = uitree(app.Tab_user_define, 'checkbox');
            app.Tree_user_define.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_user_define.Position = [6 349 115 313];

            % Create agent_user_define
            app.agent_user_define = uitreenode(app.Tree_user_define);
            app.agent_user_define.Text = '无人机';

            % Assign Checked Nodes
            app.Tree_user_define.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_user_defineCheckedNodesChanged, true);

            % Create YButtonGroup_user_define
            app.YButtonGroup_user_define = uibuttongroup(app.Tab_user_define);
            app.YButtonGroup_user_define.SelectionChangedFcn = createCallbackFcn(app, @YButtonGroup_user_defineSelectionChanged, true);
            app.YButtonGroup_user_define.Title = 'Y轴数据';
            app.YButtonGroup_user_define.BackgroundColor = [1 1 1];
            app.YButtonGroup_user_define.Position = [230 349 100 313];

            % Create xButton_y
            app.xButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.xButton_y.Text = 'x';
            app.xButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.xButton_y.Position = [8 264 65 22];
            app.xButton_y.Value = true;

            % Create yButton_y
            app.yButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.yButton_y.Text = 'y';
            app.yButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yButton_y.Position = [8 231 65 22];

            % Create zButton_y
            app.zButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.zButton_y.Text = 'z';
            app.zButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.zButton_y.Position = [8 199 65 22];

            % Create vxButton_y
            app.vxButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.vxButton_y.Text = 'vx';
            app.vxButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vxButton_y.Position = [8 167 65 22];

            % Create vyButton_y
            app.vyButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.vyButton_y.Text = 'vy';
            app.vyButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vyButton_y.Position = [8 135 65 22];

            % Create vzButton_y
            app.vzButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.vzButton_y.Text = 'vz';
            app.vzButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vzButton_y.Position = [8 103 65 22];

            % Create uxButton_y
            app.uxButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.uxButton_y.Text = 'ux';
            app.uxButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uxButton_y.Position = [8 71 65 22];

            % Create uyButton_y
            app.uyButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.uyButton_y.Text = 'uy';
            app.uyButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uyButton_y.Position = [8 39 65 22];

            % Create uzButton_y
            app.uzButton_y = uiradiobutton(app.YButtonGroup_user_define);
            app.uzButton_y.Text = 'uz';
            app.uzButton_y.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uzButton_y.Position = [8 7 65 22];

            % Create XButtonGroup_user_define_2
            app.XButtonGroup_user_define_2 = uibuttongroup(app.Tab_user_define);
            app.XButtonGroup_user_define_2.SelectionChangedFcn = createCallbackFcn(app, @XButtonGroup_user_define_2SelectionChanged, true);
            app.XButtonGroup_user_define_2.Title = 'X轴数据';
            app.XButtonGroup_user_define_2.BackgroundColor = [1 1 1];
            app.XButtonGroup_user_define_2.Position = [125 17 100 313];

            % Create xButton_x_2
            app.xButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.xButton_x_2.Text = 'x';
            app.xButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.xButton_x_2.Position = [8 265 65 22];
            app.xButton_x_2.Value = true;

            % Create yButton_x_2
            app.yButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.yButton_x_2.Text = 'y';
            app.yButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yButton_x_2.Position = [8 232 65 22];

            % Create zButton_x_2
            app.zButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.zButton_x_2.Text = 'z';
            app.zButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.zButton_x_2.Position = [8 199 65 22];

            % Create vxButton_x_2
            app.vxButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.vxButton_x_2.Text = 'vx';
            app.vxButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vxButton_x_2.Position = [8 167 65 22];

            % Create vyButton_x_2
            app.vyButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.vyButton_x_2.Text = 'vy';
            app.vyButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vyButton_x_2.Position = [8 135 65 22];

            % Create vzButton_x_2
            app.vzButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.vzButton_x_2.Text = 'vz';
            app.vzButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vzButton_x_2.Position = [8 103 65 22];

            % Create uxButton_x_2
            app.uxButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.uxButton_x_2.Text = 'ux';
            app.uxButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uxButton_x_2.Position = [8 71 65 22];

            % Create uyButton_x_2
            app.uyButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.uyButton_x_2.Text = 'uy';
            app.uyButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uyButton_x_2.Position = [8 39 65 22];

            % Create uzButton_x_2
            app.uzButton_x_2 = uiradiobutton(app.XButtonGroup_user_define_2);
            app.uzButton_x_2.Text = 'uz';
            app.uzButton_x_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uzButton_x_2.Position = [8 7 65 22];

            % Create Tree_user_define_2
            app.Tree_user_define_2 = uitree(app.Tab_user_define, 'checkbox');
            app.Tree_user_define_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Tree_user_define_2.Position = [6 17 115 313];

            % Create agent_user_define_2
            app.agent_user_define_2 = uitreenode(app.Tree_user_define_2);
            app.agent_user_define_2.Text = '无人机';

            % Assign Checked Nodes
            app.Tree_user_define_2.CheckedNodesChangedFcn = createCallbackFcn(app, @Tree_user_define_2CheckedNodesChanged, true);

            % Create YButtonGroup_user_define_2
            app.YButtonGroup_user_define_2 = uibuttongroup(app.Tab_user_define);
            app.YButtonGroup_user_define_2.SelectionChangedFcn = createCallbackFcn(app, @YButtonGroup_user_define_2SelectionChanged, true);
            app.YButtonGroup_user_define_2.Title = 'Y轴数据';
            app.YButtonGroup_user_define_2.BackgroundColor = [1 1 1];
            app.YButtonGroup_user_define_2.Position = [232 17 100 313];

            % Create xButton_y_2
            app.xButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.xButton_y_2.Text = 'x';
            app.xButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.xButton_y_2.Position = [8 265 65 22];
            app.xButton_y_2.Value = true;

            % Create yButton_y_2
            app.yButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.yButton_y_2.Text = 'y';
            app.yButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yButton_y_2.Position = [8 232 65 22];

            % Create zButton_y_2
            app.zButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.zButton_y_2.Text = 'z';
            app.zButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.zButton_y_2.Position = [8 199 65 22];

            % Create vxButton_y_2
            app.vxButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.vxButton_y_2.Text = 'vx';
            app.vxButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vxButton_y_2.Position = [8 167 65 22];

            % Create vyButton_y_2
            app.vyButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.vyButton_y_2.Text = 'vy';
            app.vyButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vyButton_y_2.Position = [8 135 65 22];

            % Create vzButton_y_2
            app.vzButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.vzButton_y_2.Text = 'vz';
            app.vzButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.vzButton_y_2.Position = [8 103 65 22];

            % Create uxButton_y_2
            app.uxButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.uxButton_y_2.Text = 'ux';
            app.uxButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uxButton_y_2.Position = [8 71 65 22];

            % Create uyButton_y_2
            app.uyButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.uyButton_y_2.Text = 'uy';
            app.uyButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uyButton_y_2.Position = [8 39 65 22];

            % Create uzButton_y_2
            app.uzButton_y_2 = uiradiobutton(app.YButtonGroup_user_define_2);
            app.uzButton_y_2.Text = 'uz';
            app.uzButton_y_2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.uzButton_y_2.Position = [6 7 65 22];

            % Create Slider_user_define
            app.Slider_user_define = uislider(app.Tab_user_define, 'range');
            app.Slider_user_define.Limits = [0 0.1];
            app.Slider_user_define.ValueChangedFcn = createCallbackFcn(app, @Slider_user_defineValueChanged, true);
            app.Slider_user_define.ValueChangingFcn = createCallbackFcn(app, @Slider_user_defineValueChanging, true);
            app.Slider_user_define.Position = [385 657 640 3];
            app.Slider_user_define.Value = [0 0.1];

            % Create Label_7
            app.Label_7 = uilabel(app.Tab_user_define);
            app.Label_7.HorizontalAlignment = 'center';
            app.Label_7.FontSize = 14;
            app.Label_7.Position = [331 644 47 22];
            app.Label_7.Text = '时间轴';

            % Create read_file
            app.read_file = uibutton(app.UIFigure, 'push');
            app.read_file.ButtonPushedFcn = createCallbackFcn(app, @read_fileButtonPushed, true);
            app.read_file.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.read_file.FontSize = 14;
            app.read_file.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.read_file.Position = [816 713 97 24];
            app.read_file.Text = '读取文件';

            % Create Label_4
            app.Label_4 = uilabel(app.UIFigure);
            app.Label_4.HorizontalAlignment = 'right';
            app.Label_4.FontSize = 14;
            app.Label_4.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Label_4.Position = [115 714 89 22];
            app.Label_4.Text = '当前数据文件';

            % Create current_file
            app.current_file = uieditfield(app.UIFigure, 'text');
            app.current_file.FontSize = 14;
            app.current_file.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.current_file.Position = [219 714 590 22];

            % Create Lamp
            app.Lamp = uilamp(app.UIFigure);
            app.Lamp.Position = [84 715 20 20];
            app.Lamp.Color = [1 0 0];

            % Create Label_6
            app.Label_6 = uilabel(app.UIFigure);
            app.Label_6.HorizontalAlignment = 'center';
            app.Label_6.FontSize = 14;
            app.Label_6.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Label_6.Position = [17 714 61 22];
            app.Label_6.Text = '当前状态';

            % Create Button_export
            app.Button_export = uibutton(app.UIFigure, 'push');
            app.Button_export.ButtonPushedFcn = createCallbackFcn(app, @Button_exportPushed, true);
            app.Button_export.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.Button_export.FontSize = 14;
            app.Button_export.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.Button_export.Position = [920 712 110 25];
            app.Button_export.Text = '导出当前图片';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = readData_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end