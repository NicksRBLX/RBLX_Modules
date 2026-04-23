local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

local Utility = loadstring(game:HttpGet("https://raw.githubusercontent.com/NicksRBLX/RBLX_Modules/refs/heads/master/UtilityModule.lua"))();
local Interface = {
    Unloaded = false
};

do
    function Interface:Notify(Title, Text, Duration, Error)
        local Error = Error or false;
        local NotificationGUI;
        if PlayerGui:FindFirstChild("KeySystemNotification") then
            NotificationGUI = PlayerGui:FindFirstChild("KeySystemNotification");
        else
            NotificationGUI = Utility:Instance("ScreenGui", {
                Name = "KeySystemNotification";
                Parent = PlayerGui;
                DisplayOrder = 999;
                ResetOnSpawn = false;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                Utility:Instance("Frame", {
                    Name = "List";
                    AnchorPoint = Vector2.new(1, 1);
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundTransparency = 1;
                    Position = UDim2.new(1, -10, 1, -10);
                    Utility:Instance("UIListLayout", {
                        Padding = UDim.new(0, 10);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                    });
                });
            });
        end

        local Notification = Utility:Instance("CanvasGroup", {
            Name = "Notification";
            Parent = NotificationGUI["List"];
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Size = UDim2.fromOffset(260, 75);
            Utility:Instance("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5);
                BackgroundColor3 = Color3.fromRGB(16, 16, 16);
                BorderSizePixel = 0;
                Position = UDim2.new(1.5, 0, 0.5, 0);
                Size = UDim2.new(1, -10, 1, -10);
                Utility:Instance("TextLabel", {
                    Name = "Title";
                    AnchorPoint = Vector2.new(0.5, 0);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    Position = UDim2.fromScale(0.5, 0);
                    Size = UDim2.new(1, -20, 0, 20);
                    FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
                    Text = (Title or "NOTIFICATION"):upper();
                    TextColor3 = (Error and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255));
                    TextSize = 15;
                });
                Utility:Instance("TextLabel", {
                    Name = "Content";
                    AnchorPoint = Vector2.new(0.5, 0);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    Position = UDim2.new(0.5, 0, 0, 20);
                    Size = UDim2.new(1, -20, 0, 40);
                    FontFace = Font.fromName("Jura", Enum.FontWeight.Regular, Enum.FontStyle.Normal);
                    Text = Text or "";
                    TextColor3 = Color3.fromRGB(255, 255, 255);
                    TextSize = 12;
                    TextWrapped = true;
                });
                Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 6); });
                Utility:Instance("UIStroke", { Color = Color3.fromRGB(32, 32, 32); Thickness = 3; });
            });
        });

        TweenService:Create(Notification["Frame"], TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 0);
        }):Play();

        task.delay(Duration, function()
            local OUT = TweenService:Create(Notification, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                GroupTransparency = 1;
            });
            OUT:Play();
            OUT.Completed:Wait();
            Notification:Destroy();
        end)
    end

    function Interface:Load(Title, Icon, Prefix)
        local Window = Utility:Instance("ScreenGui", {
            Name = "KeySystemUI";
            Parent = PlayerGui;
            ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
            ResetOnSpawn = false;
            IgnoreGuiInset = true;
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
            Utility:Instance("CanvasGroup", {
                Name = "Canvas";
                AnchorPoint = Vector2.new(0.5, 0.5);
                BackgroundTransparency = 1;
                BorderSizePixel = 0;
                Position = UDim2.fromScale(0.5, -0.5);
                Size = UDim2.fromOffset(500, 300);
                Utility:Instance("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5);
                    BackgroundColor3 = Color3.fromRGB(16, 16, 16);
                    BorderSizePixel = 0;
                    Position = UDim2.fromScale(0.5, 0.5);
                    Size = UDim2.fromOffset(400, 200);
                    Utility:Instance("Frame", {
                        Name = "Form";
                        AnchorPoint = Vector2.new(0.5, 0.5);
                        BackgroundTransparency = 1;
                        BorderSizePixel = 0;
                        Position = UDim2.fromScale(0.5, 0.5);
                        Size = UDim2.new(1, -20, 1, -20);
                        Utility:Instance("Frame", {
                            Name = "Header";
                            AutomaticSize = Enum.AutomaticSize.Y;
                            BackgroundTransparency = 1;
                            BorderSizePixel = 0;
                            Interactable = false;
                            Size = UDim2.fromScale(1, 0);
                            Utility:Instance("ImageLabel", {
                                Name = "Icon";
                                AutomaticSize = Enum.AutomaticSize.X;
                                BackgroundTransparency = 1;
                                BorderSizePixel = 0;
                                Size = UDim2.fromOffset(50, 50);
                                Image = ("http://www.roblox.com/asset/?id="..Icon) or "rbxassetid://0";
                            });
                            Utility:Instance("TextLabel", {
                                Name = "Title";
                                AutomaticSize = Enum.AutomaticSize.X;
                                BackgroundTransparency = 1;
                                BorderSizePixel = 0;
                                Size = UDim2.fromOffset(0, 50);
                                FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
                                Text = Title or "Key System";
                                TextColor3 = Color3.fromRGB(255, 255, 255);
                                TextSize = 25;
                            });
                            Utility:Instance("UIListLayout", {
                                Padding = UDim.new(0, 10);
                                FillDirection = Enum.FillDirection.Horizontal;
                                SortOrder = Enum.SortOrder.LayoutOrder;
                                HorizontalAlignment = Enum.HorizontalAlignment.Center;
                                VerticalAlignment = Enum.VerticalAlignment.Center;
                            });
                        });
                        Utility:Instance("Frame", {
                            Name = "Input";
                            BackgroundColor3 = Color3.fromRGB(5, 5, 5);
                            BorderSizePixel = 0;
                            Size = UDim2.new(1, -6, 0, 44);
                            Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 8); });
                            Utility:Instance("UIStroke", { Color = Color3.fromRGB(32, 32, 32); Thickness = 3; });
                        });
                        Utility:Instance("Frame", {
                            Name = "Buttons";
                            BackgroundTransparency = 1;
                            BorderSizePixel = 0;
                            Size = UDim2.new(1, 0, 0, 35);
                            Utility:Instance("UIListLayout", {
                                Padding = UDim.new(0, 5);
                                FillDirection = Enum.FillDirection.Horizontal;
                                SortOrder = Enum.SortOrder.LayoutOrder;
                                HorizontalAlignment = Enum.HorizontalAlignment.Center;
                                VerticalAlignment = Enum.VerticalAlignment.Center;
                            });
                        });
                        Utility:Instance("Frame", {
                            Name = "Footer";
                            BackgroundTransparency = 1;
                            BorderSizePixel = 0;
                            Interactable = false;
                            Size = UDim2.new(1, 0, 0, 20);
                        });
                        Utility:Instance("UIListLayout", {
                            Padding = UDim.new(0, 10);
                            FillDirection = Enum.FillDirection.Vertical;
                            SortOrder = Enum.SortOrder.LayoutOrder;
                            HorizontalAlignment = Enum.HorizontalAlignment.Center;
                            VerticalAlignment = Enum.VerticalAlignment.Center;
                        });
                    });
                    Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 8); });
                    Utility:Instance("UIStroke", { Color = Color3.fromRGB(32, 32, 32); Thickness = 4; });
                });
                Utility:Instance("UIScale", { Scale = 1; });
            });
        });

        local CloseButton = Utility:Instance("TextButton", {
            Name = "CloseBtn";
            Parent = Window["Canvas"]["Frame"];
            AnchorPoint = Vector2.new(1, 0);
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Position = UDim2.fromScale(1, 0);
            Size = UDim2.fromOffset(25, 25);
            FontFace = Font.fromId(26, Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            Text = "x";
            TextColor3 = Color3.fromRGB(255, 255, 255);
            TextSize = 20;
            TextYAlignment = Enum.TextYAlignment.Top;
        });

        CloseButton.MouseButton1Click:Connect(function()
            self.Unloaded = true;
            local OUT = TweenService:Create(Window["Canvas"], TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                GroupTransparency = 1,
            });
            OUT:Play()
            OUT.Completed:Wait()
            Window:Destroy();
        end);

        local KeyField = Utility:Instance("TextBox", {
            Name = "KeyField";
            Parent = Window["Canvas"]["Frame"]["Form"]["Input"];
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Size = UDim2.fromScale(0.9, 1);
            ZIndex = 2;
            FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            PlaceholderText = Prefix and (Prefix.."-XXXX-XXXX-XXXX-XXXX") or "Enter Key Here...";
            Text = "";
            TextColor3 = Color3.fromRGB(255, 255, 255);
            TextSize = 20;
            Utility:Instance("Frame", {
                AnchorPoint = Vector2.new(0.5, 0);
                BackgroundColor3 = Color3.fromRGB(5, 5, 5);
                BorderSizePixel = 0;
                Position = UDim2.fromScale(1, 0);
                Size = UDim2.new(0, 7, 1, 0);
                ZIndex = 2;
            })
        });

        local ValidateButton = Utility:Instance("TextButton", {
            Name = "ValidateBtn";
            Parent = Window["Canvas"]["Frame"]["Form"]["Input"];
            AnchorPoint = Vector2.new(1, 0);
            BackgroundColor3 = Color3.fromRGB(0, 125, 255);
            BorderSizePixel = 0;
            Position = UDim2.fromScale(1, 0);
            Size = UDim2.new(0.1, 3, 1, 0);
            Text = "";
            Utility:Instance("ImageLabel", {
                Name = "Icon";
                AnchorPoint = Vector2.new(1, 0);
                BackgroundTransparency = 1;
                BorderSizePixel = 0;
                Position = UDim2.fromScale(1, 0);
                Size = UDim2.new(1, -6, 1, 0);
                Image = "http://www.roblox.com/asset/?id=1921781866";
                ScaleType = Enum.ScaleType.Fit;
            });
            Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 6); });
        });

        local DiscordButton = Utility:Instance("TextButton", {
            Name = "Discord";
            Parent = Window["Canvas"]["Frame"]["Form"]["Buttons"];
            BackgroundColor3 = Color3.fromRGB(85, 85, 255);
            BorderSizePixel = 0;
            Size = UDim2.fromScale(0.5, 1);
            FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            Text = "JOIN DISCORD";
            TextColor3 = Color3.fromRGB(255, 255, 255);
            TextSize = 16;
            Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 4); });
        });

        local GetKeyButton = Utility:Instance("TextButton", {
            Name = "GetKey";
            Parent = Window["Canvas"]["Frame"]["Form"]["Buttons"];
            BackgroundColor3 = Color3.fromRGB(64, 64, 64);
            BorderSizePixel = 0;
            Size = UDim2.fromScale(0.5, 1);
            FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            Text = "GET KEY";
            TextColor3 = Color3.fromRGB(255, 255, 255);
            TextSize = 16;
            Utility:Instance("UICorner", { CornerRadius = UDim.new(0, 4); });
        });

        local HWIDRef = Utility:Instance("TextLabel", {
            Name = "HWIDRef";
            Parent = Window["Canvas"]["Frame"]["Form"]["Footer"];
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Size = UDim2.new(0, 200, 1, 0);
            FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            Text = "HWID: ";
            TextColor3 = Color3.fromRGB(180, 180, 180);
            TextSize = 14;
            TextTruncate = Enum.TextTruncate.AtEnd;
            TextXAlignment = Enum.TextXAlignment.Left;
        });

        local KeySysRef = Utility:Instance("TextLabel", {
            Name = "KeySysRef";
            Parent = Window["Canvas"]["Frame"]["Form"]["Footer"];
            AnchorPoint = Vector2.new(1, 0);
            AutomaticSize = Enum.AutomaticSize.X;
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Position = UDim2.fromScale(1, 0);
            Size = UDim2.fromScale(0, 1);
            FontFace = Font.fromName("Jura", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
            RichText = true;
            Text = "";
            TextColor3 = Color3.fromRGB(180, 180, 180);
            TextSize = 14;
        });

        task.spawn(function()
            TweenService:Create(Window["Canvas"], TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = UDim2.fromScale(0.5, 0.5);
            }):Play();
        end);

        return setmetatable({
            Window = Window;
            KeyField = KeyField;
            ValidateButton = ValidateButton;
            DiscordButton = DiscordButton;
            GetKeyButton = GetKeyButton;
            HWIDRef = HWIDRef;
            KeySysRef = KeySysRef;
            Unload = function()
                self.Unloaded = true;
                local OUT = TweenService:Create(Window["Canvas"], TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                    GroupTransparency = 1,
                });
                OUT:Play()
                OUT.Completed:Wait()
                Window:Destroy();
            end;
        }, {})
    end
end

return Interface