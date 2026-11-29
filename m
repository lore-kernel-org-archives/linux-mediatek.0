Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A440A606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iz9HitTG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hewjDe1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=; b=iz9HitTGHBWy8z
	k9KXweMR6yZISZzAT0T/3/dFBt5QUfh5ZEtBxlBWO+0dhNDQPdxuOnaBAJZJ4/TBFE8cUEz7q7L6/
	hvgZaL08g2lKX5jA2GVsp9k5oWBM+NMON88gHcptQ5gWflpy+bf+wGGx5iFmLiUtiSsUyXVGUfa6p
	6XWSu9VdSHV5zk2r+B1jIqUeCeVEznxYk83kAoKQ/xkbPGy8qaqIs7mZWC86YH/hDtyIsD7ju0gH8
	vrVrHYlrJ1HtBUb1umgp+byj+dhKbyaKnVXmoJr+3IH/n0RUyzrMZUpZS/PnSz5C5VeTyQRXgvGVH
	85bi3XCu4GJZcWkiBD7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU50-00000001Szp-12vm;
	Sun, 29 Nov 2026 01:51:50 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2J-00000001RAV-0ieu
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:08 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-15ea896ddc8so15238502c88.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916942; x=1796521742; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=hewjDe1OoPBf/LTWcEeejfhxOVFa/oFayxfN/wR6MCb1NbOHKhQqvs0yEpevaCW5Ag
         R2+FlbuTlZhcu1INiQ7yiHTXnFSj58Vsi1S5zgYUf0JCkV7NEayL1taEdxEx/S5FKD6j
         ineRXzbYP5jQ6jxkzUxEcHvB2ZczLxPaDQlzT3cYjg6fjm8AVDAeRZoxZT5nTn5NrZwW
         BS6LQt+/vvY5cpNelq4V3WnlYVMZ0ww6N9ZZEUxW5R2f0lqjkqU1YjAsxQzwaBK3vkaO
         VukSroPBbAWvjB6hbHrBMcS3YNx6YZDFqC+1+1e/clJmTv+CQJB/CWQdlB0+eFpERh9h
         EDMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916942; x=1796521742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=eo0HjI50fNsO5pi3sJaO8guTrrb9cLaQR8iT7503oNFBm8U1l4vrkV0jzty7J/1OrE
         tdpgCcRauuIJ7d4+cPm4IyKB1vjrD6xnanj74LVP5ZCkAUH3ywEPjznxCeyYF7zQRq69
         ceLlrDUyZsq1hIfn7se32KM/XdjHQBaab1FWfdCuKUzAoOWC4LMNXTXIarku+t4K4w6z
         JVUSGmqgrLdT+y/T/dzGtGuiHSS1BTkp3Z5+XN8hbEOmY93HfXcEZpynT4lPtcY+WcuV
         IzZXQvcincIN0SCgTErTfTLdLKAW0i0tbAvnh/M5xe7GvXrb5JISllQzufSrAa0EFEGl
         QheQ==
X-Forwarded-Encrypted: i=1; AL+hErHnsswjYcT8upUeSZEFmz/4JpucC9q9pXtjfZZLZJ0pXSHDwd+gN9cjNCSBGxlOdQAnFCHIXGwxgDGBEr+96g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8EmlStzkg0KKS8lB4/9XAwaLi+Lo32SKP9gBd4av7jW8imzQ/Z
	K454Fz6xSjzUV6krJBguvNWkZW0I9XTyusZ1H5exnuDxRKEkJHal1o6u
X-Gm-Gg: AZFdTZeY03zWRI4r/SH/kOzaN64H2Eaer9PP+Ki9CLfO91wCebx9XeVvRhJGqHkX4b3
	d7BZJawk0fStADmwU1p6pfLyLxeDpY1LUmgeUOhw/l3/DGUeX4tr+853oOMqmzoE2jwc5faBY2J
	/jskpzSyzcgb3g3G0HxSFEtjLDPFj/Uejpm6U3rSXORCjR+ggd+Yns44PTR7R559A45+G0d5AQo
	LU6K3z3Il8nd1ia8Nsz/zW1eBrZmhVIYzy053PYBLIAdSVlbv0PS9Fjtu6tt6wZq6uBfAsU9CBx
	bcIxMxHZGpmT7XTjRDOaoupGQRmdd61yocair8Cxm8uW/LjXo4i58ZlT5WSAScIPx9r+HnOFBqt
	rtqT2DnmmZVmHI4VH2N0aMm79VIzRpzUz1P0K4hIL3op2oshuV0aVMqwnqYE1E8t8phhU1sgbOS
	3HkywAK7GSu+bUiOX24X80e97sta1XCZNR4nxaMLHt/hPIK5LPoBwiEAV/DiZ7VZQgsamj1aBGC
	V7ZYUI8gXOZ99g9x76E2yWHnk279+OiG32xda61EJ9dZrks1I+NS8KVjhNTseNenzvhtysaSEPF
	hVNP95Tg3jnm5UBORdjFrfLYwv3NHaCXeqDpjnJ87g==
X-Received: by 2002:a05:7300:89:b0:386:c880:19b1 with SMTP id 5a478bee46e88-386c880248emr14240710eec.10.1795916942208;
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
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
Subject: [PATCH linux-next 30/33] dt-bindings: clock: mt8192: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:42 +0900
Message-ID: <20261129014745.3375923-31-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174903_244358_94B34020 
X-CRM114-Status: UNSURE (   7.89  )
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
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_SCP_ADSP_NR_CLK
- CLK_IMP_IIC_WRAP_C_NR_CLK
- CLK_AUD_NR_CLK
- CLK_IMP_IIC_WRAP_E_NR_CLK
- CLK_IMP_IIC_WRAP_S_NR_CLK
- CLK_IMP_IIC_WRAP_WS_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_IMP_IIC_WRAP_N_NR_CLK
- CLK_MSDC_TOP_NR_CLK
- CLK_MSDC_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_SOC_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_RAWC_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MDP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8192-clk.h | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/include/dt-bindings/clock/mt8192-clk.h b/include/dt-bindings/clock/mt8192-clk.h
index 5ab68f15a256..e9d4711f37c7 100644
--- a/include/dt-bindings/clock/mt8192-clk.h
+++ b/include/dt-bindings/clock/mt8192-clk.h
@@ -164,7 +164,6 @@
 #define CLK_TOP_APLL12_DIV9		152
 #define CLK_TOP_SSUSB_TOP_REF		153
 #define CLK_TOP_SSUSB_PHY_REF		154
-#define CLK_TOP_NR_CLK			155
 
 /* INFRACFG */
 
@@ -289,12 +288,10 @@
 #define CLK_INFRA_FLASHIF_PERI_26M	118
 #define CLK_INFRA_FLASHIF_SFLASH	119
 #define CLK_INFRA_AP_DMA		120
-#define CLK_INFRA_NR_CLK		121
 
 /* PERICFG */
 
 #define CLK_PERI_PERIAXI		0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 
@@ -314,7 +311,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* IMP_IIC_WRAP_C */
 
@@ -322,7 +318,6 @@
 #define CLK_IMP_IIC_WRAP_C_I2C11	1
 #define CLK_IMP_IIC_WRAP_C_I2C12	2
 #define CLK_IMP_IIC_WRAP_C_I2C13	3
-#define CLK_IMP_IIC_WRAP_C_NR_CLK	4
 
 /* AUDSYS */
 
@@ -358,37 +353,31 @@
 #define CLK_AUD_I2S7_B			29
 #define CLK_AUD_I2S8_B			30
 #define CLK_AUD_I2S9_B			31
-#define CLK_AUD_NR_CLK			32
 
 /* IMP_IIC_WRAP_E */
 
 #define CLK_IMP_IIC_WRAP_E_I2C3		0
-#define CLK_IMP_IIC_WRAP_E_NR_CLK	1
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C7		0
 #define CLK_IMP_IIC_WRAP_S_I2C8		1
 #define CLK_IMP_IIC_WRAP_S_I2C9		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_WS */
 
 #define CLK_IMP_IIC_WRAP_WS_I2C1	0
 #define CLK_IMP_IIC_WRAP_WS_I2C2	1
 #define CLK_IMP_IIC_WRAP_WS_I2C4	2
-#define CLK_IMP_IIC_WRAP_WS_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
 #define CLK_IMP_IIC_WRAP_W_I2C5		0
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	1
 
 /* IMP_IIC_WRAP_N */
 
 #define CLK_IMP_IIC_WRAP_N_I2C0		0
 #define CLK_IMP_IIC_WRAP_N_I2C6		1
-#define CLK_IMP_IIC_WRAP_N_NR_CLK	2
 
 /* MSDC_TOP */
 
@@ -407,17 +396,14 @@
 #define CLK_MSDC_TOP_MEM_OFF_DLY_26M	12
 #define CLK_MSDC_TOP_32K		13
 #define CLK_MSDC_TOP_AHB2AXI_BRG_AXI	14
-#define CLK_MSDC_TOP_NR_CLK		15
 
 /* MSDC */
 
 #define CLK_MSDC_AXI_WRAP		0
-#define CLK_MSDC_NR_CLK			1
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -457,7 +443,6 @@
 #define CLK_MM_DPI_DPI0			33
 #define CLK_MM_26MHZ			34
 #define CLK_MM_32KHZ			35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 
@@ -465,7 +450,6 @@
 #define CLK_IMG_LARB10			1
 #define CLK_IMG_DIP			2
 #define CLK_IMG_GALS			3
-#define CLK_IMG_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -475,7 +459,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS			5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS_SOC */
 
@@ -484,7 +467,6 @@
 #define CLK_VDEC_SOC_LAT_ACTIVE		2
 #define CLK_VDEC_SOC_VDEC		3
 #define CLK_VDEC_SOC_VDEC_ACTIVE	4
-#define CLK_VDEC_SOC_NR_CLK		5
 
 /* VDECSYS */
 
@@ -493,7 +475,6 @@
 #define CLK_VDEC_LAT_ACTIVE		2
 #define CLK_VDEC_VDEC			3
 #define CLK_VDEC_ACTIVE			4
-#define CLK_VDEC_NR_CLK			5
 
 /* VENCSYS */
 
@@ -501,7 +482,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -521,28 +501,24 @@
 #define CLK_CAM_FAKE_ENG		13
 #define CLK_CAM_CCU_GALS		14
 #define CLK_CAM_CAM2MM_GALS		15
-#define CLK_CAM_NR_CLK			16
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_RAWC */
 
 #define CLK_CAM_RAWC_LARBX		0
 #define CLK_CAM_RAWC_CAM		1
 #define CLK_CAM_RAWC_CAMTG		2
-#define CLK_CAM_RAWC_NR_CLK		3
 
 /* IPESYS */
 
@@ -554,7 +530,6 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS			7
-#define CLK_IPE_NR_CLK			8
 
 /* MDPSYS */
 
@@ -580,6 +555,5 @@
 #define CLK_MDP_COLOR1			19
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	20
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	21
-#define CLK_MDP_NR_CLK			22
 
 #endif /* _DT_BINDINGS_CLK_MT8192_H */
-- 
2.56.0


