Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D5F606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AqfoUx5Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTS3Bo0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=; b=AqfoUx5YFJwKDI
	nNopTet1iVgPcfeFiEYG0jHqTghljbDxYxL71gmmY2edVawmBPojQE4oSxEDNHTXOnm3kWchYNx6P
	aKTx3Ha5nhoFOXKnODEScfOOBlsSFUigmDqqsofYa2ybO/g+smnSx1MQDpzw31QAbctRgX284NXiW
	pYm4g7STs5wZ0xpOFLb+XQhYbMAE9GwbJfeBUbqh7SRKkKoOzWFh1UwP/bJixrwTS4OnFV8QK72Gm
	3VdkD+cDzH1jThi6s7QHW66TBdgjMgORaFgfCrSkinHuq4usaRYSp7rXvoO4SYU4PMOE2tI5L3x+j
	UWqR1S6TkFz49qS+3trg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5A-00000001T7j-31KB;
	Sun, 29 Nov 2026 01:52:00 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2L-00000001RDT-2LAN
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:13 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3282db206d3so8728349eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916945; x=1796521745; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=;
        b=iTS3Bo0msPBEQDB0q88KW61w4lKs7mvsx0wr7kz9HuQFwNkM43g0tvqKTenTjWtbOh
         hcrq67QjvIWu7bazFRVNocAfLX1WSQrXXh0rZeZptLiZ82eg5U1orM5BO6dyp81NetFP
         ZDE11+XPvjhzGK+TBXWyXTtlZGuqdAP9CuUN1UUzp27He/VJpoae0nxda8Q5s7Crj4uL
         N1IDxUllNSy2NZJi23kOp038yLNzF00hGM0hTxscqM76L9bf4b04q7KiGcbX7bjQ5+9o
         0ehNnKjXlT/+TscBcX8x1IPsobvnZouB05Ao3ezFXYaNOYYNzU18gFdkgSH0a+QW0i2m
         J7bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916945; x=1796521745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=;
        b=Pq1ubKDB9qHrOLDk2k8BX+IYjdXWCBhp0lU4ggnRxiYBkXYDGkak1TphhVt8hGQ5sW
         1OvGEa/LE+wpkHjpg3nGasHgs/u1v7hnaCwUnMmkPq7+kYmxF29bBj1ZZZfW4kitlFkB
         TenBM+YRQYuAZodQJuEI+0uSDJvZlzmTukZDrvYokiE2E88HuAsqu4YL6/h5feuxOfEl
         hE0xExolrOBLke4WlyC6poJzSuzOdD/YnBzWJk+ZSdD/uWaKDJyOfSI7TbAmJwNtUb4F
         PIpv7qzza95C6ycQpBRUbKjW2x8E18/ItDBkAG3jjn9oGmZ90Z5G6jOBNtVzNQhN7Mig
         53KQ==
X-Forwarded-Encrypted: i=1; AL+hErFLzbKwlfxo3HkOEc2uQb9L+s+EtsTxIW4mKSY3Wad/0fyIiHq18Rw9Zv45pASNn5rb/Gbug7r0Sx9zKZ9MgA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9WEALykwS1ssaxQIELW+eAXxCwwKy3u8iSkOvI71AVsddewOxo
	1oe9vCUfP6+XjAfEDmEIub6EitAMEGu/A95Z9yBgcCs9odkltUyg/5wv
X-Gm-Gg: AZFdTZeNvPeBTzSnqICv8D45mAOIMfXXT0a0sl5jrt0JvItTPAabpXxcOyqM5j5jtC1
	Nj/ItVhPeo5KyzhFsDOgBlAXkOlIBFAroUbeF1qkXIJQby2/hN7i9+Y3yokQTjiNLE2yqSDCTmm
	T7gCdGTMIEDwAQVa9Jr1XF/Tqe5jxYsOd7KILW4f+iyeAaydIH1MsM6ThHFB1wpzvhkC1rRvICS
	WIRF4LJHSMq2Gq/aXQ4WwDzCEKwfogoeQQmi6csTju521CSRUqMEXGYT7x4qKcIAUX5FFpm7qgO
	7IhJ9WhmREqJdVuvXJELMHira8hNhnn9QFcyNNR/+wbZA4zWlU49LR3H95wMNKxkR25LHHEXiRd
	OR33X7yzv1AC+nZekxezOzrceOeypOf7SAlT8r107JasATTHA3kfGXDVtJNYMuF+eBfnqXmmG7m
	su042KCVBJx+i7SBW/nAmNS0OTuQE4TdpSLitiG5nEX+jtC5db8IljgPDd3zDdvkKZhqRVAahQg
	Z0L8P5qT4LpLF85BOzS9LKAsf7ddJ07HXBDvas0nebrQiiY2IEG7698c+ozwIdvtYjbk24cQEf/
	cCf2BT7FKV3D6kmFnnn28+Asomp8PF8RX+zCKORwiQ==
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr31543646eec.0.1795916944933;
        Sat, 28 Nov 2026 17:49:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:04 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 31/33] dt-bindings: clock: mt8195: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:43 +0900
Message-ID: <20261129014745.3375923-32-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174905_623729_94293816 
X-CRM114-Status: UNSURE (   7.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_INFRA_AO_NR_CLK
- CLK_SCP_ADSP_NR_CLK
- CLK_PERI_AO_NR_CLK
- CLK_IMP_IIC_WRAP_S_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_MFG_NR_CLK
- CLK_VPP0_NR_CLK
- CLK_WPE_NR_CLK
- CLK_WPE_VPP0_NR_CLK
- CLK_WPE_VPP1_NR_CLK
- CLK_VPP1_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IMG1_DIP_TOP_NR_CLK
- CLK_IMG1_DIP_NR_NR_CLK
- CLK_IMG1_WPE_NR_CLK
- CLK_IPE_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_YUVA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_YUVB_NR_CLK
- CLK_CAM_MRAW_NR_CLK
- CLK_CCU_NR_CLK
- CLK_VDEC_SOC_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VDEC_CORE1_NR_CLK
- CLK_VENC_NR_CLK
- CLK_VENC_CORE1_NR_CLK
- CLK_VDO0_NR_CLK
- CLK_VDO1_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8195-clk.h | 30 --------------------------
 1 file changed, 30 deletions(-)

diff --git a/include/dt-bindings/clock/mt8195-clk.h b/include/dt-bindings/clock/mt8195-clk.h
index d70d017ad69c..01a511625ae3 100644
--- a/include/dt-bindings/clock/mt8195-clk.h
+++ b/include/dt-bindings/clock/mt8195-clk.h
@@ -352,7 +352,6 @@
 #define CLK_INFRA_AO_UFS_RX_SYMBOL	91
 #define CLK_INFRA_AO_UFS_RX_SYMBOL1	92
 #define CLK_INFRA_AO_PERI_UFS_MEM_SUB	93
-#define CLK_INFRA_AO_NR_CLK		94
 
 /* APMIXEDSYS */
 
@@ -385,7 +384,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* PERICFG_AO */
 
@@ -405,14 +403,12 @@
 #define CLK_PERI_AO_FNFI1X		13
 #define CLK_PERI_AO_PCIE_P0_MEM		14
 #define CLK_PERI_AO_PCIE_P1_MEM		15
-#define CLK_PERI_AO_NR_CLK		16
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C5		0
 #define CLK_IMP_IIC_WRAP_S_I2C6		1
 #define CLK_IMP_IIC_WRAP_S_I2C7		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
@@ -421,12 +417,10 @@
 #define CLK_IMP_IIC_WRAP_W_I2C2		2
 #define CLK_IMP_IIC_WRAP_W_I2C3		3
 #define CLK_IMP_IIC_WRAP_W_I2C4		4
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	5
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* VPPSYS0 */
 
@@ -472,7 +466,6 @@
 #define CLK_VPP0_WARP0_MDP_DL_ASYNC		39
 #define CLK_VPP0_WARP1_RELAY			40
 #define CLK_VPP0_WARP1_MDP_DL_ASYNC		41
-#define CLK_VPP0_NR_CLK				42
 
 /* WPESYS */
 
@@ -483,7 +476,6 @@
 #define CLK_WPE_EVENT_TX		4
 #define CLK_WPE_SMI_LARB7_P		5
 #define CLK_WPE_SMI_LARB8_P		6
-#define CLK_WPE_NR_CLK			7
 
 /* WPESYS_VPP0 */
 
@@ -510,7 +502,6 @@
 #define CLK_WPE_VPP0_MDP_CROP		20
 #define CLK_WPE_VPP0_ISP_CROP		21
 #define CLK_WPE_VPP0_TOP		22
-#define CLK_WPE_VPP0_NR_CLK		23
 
 /* WPESYS_VPP1 */
 
@@ -537,7 +528,6 @@
 #define CLK_WPE_VPP1_MDP_CROP		20
 #define CLK_WPE_VPP1_ISP_CROP		21
 #define CLK_WPE_VPP1_TOP		22
-#define CLK_WPE_VPP1_NR_CLK		23
 
 /* VPPSYS1 */
 
@@ -592,7 +582,6 @@
 #define CLK_VPP1_VPP0_DL_ASYNC		48
 #define CLK_VPP1_VPP0_DL_RELAY		49
 #define CLK_VPP1_VPP_SPLIT_26M		50
-#define CLK_VPP1_NR_CLK			51
 
 /* IMGSYS */
 
@@ -607,25 +596,21 @@
 #define CLK_IMG_DIP1			8
 #define CLK_IMG_WPE1			9
 #define CLK_IMG_GALS			10
-#define CLK_IMG_NR_CLK			11
 
 /* IMGSYS1_DIP_TOP */
 
 #define CLK_IMG1_DIP_TOP_LARB10		0
 #define CLK_IMG1_DIP_TOP_DIP_TOP	1
-#define CLK_IMG1_DIP_TOP_NR_CLK		2
 
 /* IMGSYS1_DIP_NR */
 
 #define CLK_IMG1_DIP_NR_RESERVE		0
 #define CLK_IMG1_DIP_NR_DIP_NR		1
-#define CLK_IMG1_DIP_NR_NR_CLK		2
 
 /* IMGSYS1_WPE */
 
 #define CLK_IMG1_WPE_LARB11		0
 #define CLK_IMG1_WPE_WPE		1
-#define CLK_IMG1_WPE_NR_CLK		2
 
 /* IPESYS */
 
@@ -634,7 +619,6 @@
 #define CLK_IPE_ME			2
 #define CLK_IPE_TOP			3
 #define CLK_IPE_SMI_LARB12		4
-#define CLK_IPE_NR_CLK			5
 
 /* CAMSYS */
 
@@ -661,35 +645,30 @@
 #define CLK_CAM_CAM2MM0_GALS		20
 #define CLK_CAM_CAM2MM1_GALS		21
 #define CLK_CAM_CAM2SYS_GALS		22
-#define CLK_CAM_NR_CLK			23
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_YUVA */
 
 #define CLK_CAM_YUVA_LARBX		0
 #define CLK_CAM_YUVA_CAM		1
 #define CLK_CAM_YUVA_CAMTG		2
-#define CLK_CAM_YUVA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_YUVB */
 
 #define CLK_CAM_YUVB_LARBX		0
 #define CLK_CAM_YUVB_CAM		1
 #define CLK_CAM_YUVB_CAMTG		2
-#define CLK_CAM_YUVB_NR_CLK		3
 
 /* CAMSYS_MRAW */
 
@@ -699,7 +678,6 @@
 #define CLK_CAM_MRAW_MRAW1		3
 #define CLK_CAM_MRAW_MRAW2		4
 #define CLK_CAM_MRAW_MRAW3		5
-#define CLK_CAM_MRAW_NR_CLK		6
 
 /* CCUSYS */
 
@@ -707,28 +685,24 @@
 #define CLK_CCU_AHB			1
 #define CLK_CCU_CCU0			2
 #define CLK_CCU_CCU1			3
-#define CLK_CCU_NR_CLK			4
 
 /* VDECSYS_SOC */
 
 #define CLK_VDEC_SOC_LARB1		0
 #define CLK_VDEC_SOC_LAT		1
 #define CLK_VDEC_SOC_VDEC		2
-#define CLK_VDEC_SOC_NR_CLK		3
 
 /* VDECSYS */
 
 #define CLK_VDEC_LARB1			0
 #define CLK_VDEC_LAT			1
 #define CLK_VDEC_VDEC			2
-#define CLK_VDEC_NR_CLK			3
 
 /* VDECSYS_CORE1 */
 
 #define CLK_VDEC_CORE1_LARB1		0
 #define CLK_VDEC_CORE1_LAT		1
 #define CLK_VDEC_CORE1_VDEC		2
-#define CLK_VDEC_CORE1_NR_CLK		3
 
 /* APUSYS_PLL */
 
@@ -746,7 +720,6 @@
 #define CLK_VENC_JPGDEC			3
 #define CLK_VENC_JPGDEC_C1		4
 #define CLK_VENC_GALS			5
-#define CLK_VENC_NR_CLK			6
 
 /* VENCSYS_CORE1 */
 
@@ -756,7 +729,6 @@
 #define CLK_VENC_CORE1_JPGDEC		3
 #define CLK_VENC_CORE1_JPGDEC_C1	4
 #define CLK_VENC_CORE1_GALS		5
-#define CLK_VENC_CORE1_NR_CLK		6
 
 /* VDOSYS0 */
 
@@ -805,7 +777,6 @@
 #define CLK_VDO0_DSI0_DSI		42
 #define CLK_VDO0_DSI1_DSI		43
 #define CLK_VDO0_DP_INTF0_DP_INTF	44
-#define CLK_VDO0_NR_CLK			45
 
 /* VDOSYS1 */
 
@@ -860,7 +831,6 @@
 #define CLK_VDO1_DISP_MONITOR_DPINTF		48
 #define CLK_VDO1_26M_SLOW			49
 #define CLK_VDO1_DPI1_HDMI			50
-#define CLK_VDO1_NR_CLK				51
 
 
 #endif /* _DT_BINDINGS_CLK_MT8195_H */
-- 
2.56.0


