for _, name in ipairs(peripheral.getNames()) do
    if peripheral.getType(name) == "monitor" then
        monitor = peripheral.wrap(name)
        break
    end
end

-- モニターが見つからなかった場合の対処
if not monitor then
    error("monitor not found")
end

monitor.clear()
monitor.setTextScale(1)

-- モニターのサイズを取得
local width, height = monitor.getSize()

-- タイトルを表示
monitor.setCursorPos((width - #"Music Player") / 2, 1)
monitor.write("Music Player")

-- 区切り線を表示
monitor.setCursorPos(1, 2)
monitor.write(string.rep("-", width))

-- 曲名を表示
local songs = {
    "1. zeelered",
    "2. sikanoko",
    "3. okayu",
    "4. touhou",
    "5. heartwave",
    "6. Fubuki",
    "7. Gura",
    "8. Kobo",
    "9. Flandre"
}

for i, song in ipairs(songs) do
    monitor.setCursorPos((width - #song) / 2, 2 + i)
    monitor.write(song)
end

-- タッチイベントの処理
while true do
    local event, _, x, y = os.pullEvent("monitor_touch")

    print("kazukazu")

    -- yの値から正しいインデックスを計算
    if y >= 3 and y <= 2 + #songs then
        local songIndex = y - 2 -- y=3は1番目の曲、y=4は2番目の曲、...
        local songName = songs[songIndex]:sub(4) -- 番号を除いた曲名を取得

        -- URLは前のまま
        local url = {
            "https://www.dropbox.com/scl/fi/ncti6hacbytpfu5nvsyxm/zeelered.dfpwm?rlkey=8pfbaj5tz38hnw4jwr2oifgwd&st=vona1hot&dl=1",
            "https://www.dropbox.com/scl/fi/w8ai5wtnz9k73gudqtqxj/sikanoko.dfpwm?rlkey=3dwfmh1cf1x8oib9rps2vs2de&st=v28gcmgx&dl=1",
            "https://www.dropbox.com/scl/fi/hlmbvyft7r9mhj7zmugbo/okayu.dfpwm?rlkey=bt9svsrimuwltlrme13tg0jme&st=9i4wa2rd&dl=1",
            "https://www.dropbox.com/scl/fi/zpc2m6hsscmv4oyjrjdzw/touhou.dfpwm?rlkey=efa61pprjodg2w7hp07obihs3&st=sols4aky&dl=1",
            "https://www.dropbox.com/scl/fi/ji7x955a3l7e8gvpi0l9g/heartwave.dfpwm?rlkey=3whs960rchbpl2c1zuvdmuyer&st=lzf8bxfi&dl=1",
            "https://www.dropbox.com/scl/fi/2g9ic5z27p50vh9dwe2i3/Fubuki.dfpwm?rlkey=t9qseg20mcb5o7mgtz4l6gssv&st=sq4xhurg&dl=1",
            "https://www.dropbox.com/scl/fi/m004d28u25t29a0tesusu/Gura.dfpwm?rlkey=3db9jj0c0pc77b6qagab4aubr&st=2n2jlltt&dl=1",
            "https://www.dropbox.com/scl/fi/emumvk0xkbtq0x7l3pv0h/Kobo.dfpwm?rlkey=h8d1qkxeh8gl1sztlcunfhbzd&st=luk238hh&dl=1",
            "https://www.dropbox.com/scl/fi/lw8w1lqxzyiqzixywvqr0/Flandre.dfpwm?rlkey=vbksongidant0tj808s4xf66x&st=8dkjwbzw&dl=1"
        }

        -- 曲名とURLを対応させる
        if songIndex >= 1 and songIndex <= #url then
            shell.run("/save " .. songName .. " " .. url[songIndex])
            shell.run("/play")
        else
            print("Invalid song index!")
        end
    end
end