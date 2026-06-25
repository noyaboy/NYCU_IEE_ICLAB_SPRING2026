修完把整學期的東西做個整理。
 
這門課除了爬天梯（第一名滿分、最後一名零分）、每週demo（沒過分數打五折或七折），主要熟悉完整的數位IC設計流程：   
 
RTL，synthesis，CDC，clock/power gating，System Verilog，SVA，APR，IR drop，signoff，從頭到尾走遍。期中期末書面考很細，但能逼自己把每階段細節弄懂。
 
Lab1 做組合邏輯，刻 DRC check 加速器，要在一個 cycle 內把 layout 轉成 grid，再用差分 pass 配合 pop count tree 做歸約。
 
Lab2 進到 sequential logic，題目是 ISP，重點在怎麼把資料 streaming 出去，並儘量把 buffer 縮小，用 shift and add 取代乘法省面積。
 
Lab3 是 DRAM controller 配 AXI4 協定，這個 lab 很慘，1st demo 通過率只有 27%，面積跟合成時間不壓下來就過不了 demo。￼
 
Lab4 做 convolution 跟 deconvolution 浮點數加速器，要弄懂 DesignWare 怎麼用，再借 CNN receptive field 的特性設計 line buffer，盡量讓 buffer 小的情況下把資料 streaming 過去。
 
Lab5 做 Diffusion Model，而且需要設計迭代，過程要使用 SRAM compiler 生 behavioral model 跟 _WC.lib，再用 library compiler 編成 db 餵給 DC 讀，題目本身還要懂怎麼拆 SRAM bank，電路效能會比較好。
 
到 Lab6 做 Huffman encoding，要自己寫 design compiler 的合成 script，講義變得很重要，因為期中期末的書面考試會針對所有指令考得很細。￼
 
要弄清 link library 怎麼 resolve reference，target library 怎麼做 tech mapping，analysis 跟 elaborate 階段怎麼傳參數進去。
 
整體 translation、mapping、optimization 這些 stage 怎麼串，generic netlist 加上製程檔怎麼map 成 netlist ，lib 裡 NLDM 二維查表怎麼讀，soft，firm，hard IP 各自用途。
 
期中可分成書面考加上機考，分兩批人互換考場，從中午十二點考到晚上七點，考完虛脫了，幸好有助教請的韓國零嘴，好吃。
 
開學選課共一百四十人，期中只剩九十幾人來考試，上機考三小時，不能用任何AI工具，1st demo 過的只有五個人（我其中一個炫耀一下）。
 
過了期中的 Lab7 是 timing 的部分。重點是 STA，Arrival Time 跟 Required Time 要根據 sdc 跟 db file，沿著 fan-in 跟 fan-out 做 forward 跟 backward pass 推出來。￼
 
並把 Lab3 的 design 拿來做 CDC，要懂 setup 跟 hold violation 怎麼來怎麼修，各種 synchronizer 跟 async FIFO 的用法，還有 metastability 的問題。
 
sdc 上要設 false path 跟 multicycle path 才送去合成，合成完用 PrimeTime 做 annotated check 生出更動後的 sdf，再跑 gatesim 才能把 timing violation 擋掉，最後還要跑 JasperGold check CDC。
 
Lab8 接著做 clock gating，從 and-or latch 為基礎的 ICG 講優缺點，再到 MVFS，power gating，isolation cell retention register。
 
Lab9 跟 Lab10 是語言跟驗證，Lab9 把 SystemVerilog 的語法全走一遍，Lab10 做 SVA，寫各種 cover group，assertion，assume 跟 cross。￼
 
Lab11 做 APR，是我整學期懂最多的一個 lab，之前修清大只有按按鈕，但交大有期末考所以需要逼自己懂所有檔案與流程的用途才能拿分數。
 
這個 lab 是 pad-based design。流程從改 sdc 開始：合成的 sdc 要改成 pre-CTS 的 sdc，裡頭有 clock rate，io delay，false path，multicycle path，CTS 之後又是另一份 post-CTS sdc。
 
合成出來的 netlist 要補上 signal io pad跟 core 和 io 的 power pad，再寫 io file 指定每根 pin 的位置，讓 clk 跟 rst 落在邊的正中央。
 
接著備齊 lef file：製程，std cell，pad，sram ，並有antenna 的 lef 在順序上緊隨其後，再加上各種 lib與gds2與lef間的layer map，以及抽 rc 用的 QRC tech file，把這些排列組合成 multi mode multi corner。￼
 
進 floorplan 先調 core utilization 跟 core 到 io 的距離，留出 power ring 的空間，並把 sram 擺好後加 placement halo，一方面避免pin側 congestion，另一方面在沒有 pin 的那側是要保留 detour 用的 buffer insertion，順帶避免macro 內 crosstalk。
 
再來是 power plan：先做 global net 的 pin connect 跟 tiehi、tielow，接著擺 power ring，指定 bit 數，其中bit 數要高到避免峰值電流所導致的高電流密度讓 metal 產生Electrol Migration 。
 
並用 wire group 產生製程的冗余、降電阻以及平衡電流密度避免 EM，以及 interleaving 用來降低迴路電感，同時產生寄生電容去穩 dynamic IR drop，這些連接都走 via array，sram 還會再加一圈 block power ring。￼
 
special route 把 pad 跟 block 的 pin 接到 power ring 跟 block ring 後，從 power ring 拉 stripe，設好 width 跟 set distance，若接觸 block ring 時也會上電，多出一段要用 shift + t 修掉。
 
之後對每個 grid 的 follow pin 連上 power rail，垂直的 stripe 接觸也會上電。跑完 DRC 跟 special connectivity check 後，設好 placement blockage 避免 placement 跟 PDN 壅塞，才開始 placement。
 
placement 後做 STA，由於沒繞線方法是 trial route。結果顯示 DRV violation 包含 max transition、capacitance跟fanout ，這種 violation 會讓 lib 的 NLDM 查表落在範圍外，外插會導致 STA 不準，slew rate 太高也有 noise margin SI 問題，要全修。￼
 
setup 違規用 ECO 修掉再進 CTS 跑 ccopt，從 clock tree 可以得到 debug skew 資訊，盡量要把 STA、DRC、connectivity 都修好再進 nanoRoute。
 
繞線考慮 SI-driven 跟 antenna：避免蝕刻時整層金屬把電荷累積到 gate 上把 gate 擊穿，解法是 switch layer、反向 diode 或補 dummy MOS。
 
最後掛 coupleRC 跟 On chip variation 跑STA+DRC+Connectivity跑完就存出 netlist，並把 ideal clock 取消生出 sdf，再用 PrimeTime 做 annotated check 改出 sdf 後跑 postsim。
 
過程有各種physical cell：io filler 確保 pad power ring 連接跟 pad ring 封閉性，boundary pad 是避免光罩邊界的繞射問題，core filler 是把密度補足，避免蝕刻過度或打磨應力影響良率，well tap接body避免latch-up。￼
 
Lab12 做 IR drop analysis，分 power 跟 rail 兩部分。先用 layermap 跟 QRC tech file 生出 power grid，裡面有 tap location、capacitance、current。
 
接著跑 VCD，SAIF 或 vector-less 的 power analysis，生出每個 instance 的電流檔跟 power report，可得到平均功耗甚至峰值功耗（vcd）。
 
把電流檔餵回 power grid，就能算出靜態 IR drop，drop 太高的話，局部 timing 會變，noise margin 會掉，訊號完整性會出問題。
 
期中跟期末的專題都是做 dual core CPU，前面學的東西大部分會用到。￼
 
bonus lab 做 formal，重點在 formal 怎麼做 setup、structure 跟 function check。CEC/LEC裡有 fan-in cone 的 check point comparison、SEC則搭 miter circuit 跑 formal。
.
ADFP lab 多了 flip chip 流程，包含RDL、AP layer、bump ，以及 RVE 階段要補 FEOL 跟 BEOL 的 dummy，跑 v2spi 做含 P/G 的 DRC+LVS check。
.
期末考好像剩80幾人。整學期的感想是我要利用接下來的暑假來補眠。￼
