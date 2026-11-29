Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD552606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fk1Q8B/H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsW+zT2q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=; b=Fk1Q8B/HMu/LdX
	Ptn6fc4Uo+f1sKT7gmVKV1MLeZ9PlLY++d5hjyuKnpmd52uTrHXXl7GFAGlg0jR0Hc2RT41DQX8tQ
	4zh6tlepR6Bm59kG5xGB3eE5SvyCvEKVSKDoz59oW3etdspGbaPkhkxIo8XAdOQ/Y7ZDMMvAoQHg8
	5utBjM38sZq11LOtgut+P/69z2ZprmHUmHlLfFB6SLUpSRG0bUh/wfcXQmOxj+NdDN2iIj5Er9nUd
	q6utfkGx1E3T11HlN288pcXDqk/ELsSyQuP+VS8axenFYZjVSNqRf6SmGXGsBHJ4L6xp5egPZWkpd
	uIc7glmsLX2SzIhhjwcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4i-00000001SrU-2C1C;
	Sun, 29 Nov 2026 01:51:32 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2A-00000001R2l-3XRi
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:00 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b50a4bd2f3so9525968c88.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916934; x=1796521734; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=xsW+zT2qhlqK56f5nCBCv0jXFtmRxpDSag/iac2wfty9a8mJT+fnzBGFBKalSWuF+V
         Gji0REnd5W3XxEAdGsFkhmco8Ks0ISLqYBv19Rpc/MJ1buelS4488xL+xowOZqcXrypW
         pEO6hxIVCnrHA6fKOHWJLLjxfu6+gvI6bYdRRXDHGPfQ1p/Khcj5i/t23QLcPe8r5Xah
         tXwF0tsUd5IYGtwAxeLFejy7N6rbuJStswTd8+XqxqV6JYMShfN0ukbjNB/fdhFeaqEa
         D3PruCoICoU9I3u0iiYgN1tYMyEXRkV8JlWlC6CMIQHJMyQW3CWmBgAAJjKTHOp3n+uy
         oLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916934; x=1796521734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=QXLq6nKkw5OdDPHt4EWUQXrQn4d4K0AxeQureYQrODLdgruT63e9WdhWIcyDn58rU4
         USZl2seR2+Kb1YTgHvAr+mPRxW+hhcRD53McEJmXnjKciVj/Q57khSM1GLfRq/bjpgEQ
         jZNn9YibZXnYix16f5UZ9wJaMSknMKXczXEMixpCxbOQG3Obz65ZuL3AI+ZLrYbySsrt
         8t1Vm3Qvo487xny1u44cEpLvNsgcHAsIAijFwin75bkPx9Pf6bGX56ai9rq02f4Dt8xs
         MyMNBeLTvVX6ceSyGLyfwbhczzgnx7kWxnEy7S/meJsQFTTv6X+xWnO+vsmshToRegh+
         FXfQ==
X-Forwarded-Encrypted: i=1; AL+hErHq5Cmiwett5Jh75bmZPIUgbTyGC1f6Ls24BOoGa6idlpCEq7pUl4XtcC0DeSvvk8LmEovn8w5f/lFPKDsH2g==@lists.infradead.org
X-Gm-Message-State: APuU4Z/7ywjYHZe6qxHFE+D1sJxWUm5HrgTrdSP+C7AZKv+/y7v+qhjK
	JZGh3MAoyZdVzk3Ar445DDeSx2x81Shah+hqvDdKkrgFlEbDYRX7PPRt
X-Gm-Gg: AZFdTZfzkvsqDFQoSrvU1wQXRUWHoRjgxBd3q6JmXdvOhOC2o3uX6pbnzjBB0rlNfOj
	Fhf0AjE1dX3g0diJdWZ1uYKS4jcikReGUJ/luLhwe9MvTrtzJtG6NqSxV9iX0t54BKbsKPbhXQ0
	azWR4gaCzHnWQG1b3PqR6WF/fhIcxfGThQtVZ9hH9W1MwruTnzjBA1NUxeaJiVnLA95Qs+fjq/j
	tWTMYvFIhSwKlX+hRNKXQLqCpcuTxLN/R3rqPdyl0fIITOTjdHD33pjvuDH173wO8GQ0KLuyj/C
	jfleAqe4xtoWkM2WOeneyZ9hm40Zmlj5q2l5vR7lGjwZg+m9udMRqGmBxZwe047w5m1rtkPReIY
	3HKHoWMJxkbALd3TBdI+nAZgHT77njjneLJf2yoeW165R8/xL1kGlIcaPu01KTDJQrSeNpVbX2N
	P5MiASdMma9pHWK/W9dW39q59gkCBp3Hs/XnWcc3j//bPMOjO/bHZUk4wsQNjgxZgapgPg8pqR1
	uJsBLe1pq81cgYBmXsbjaVgEFfp8EXgbCjEK2PDc4LBOsJesFJFKiB7MpHi6knkdtWUPPkVPaJ6
	BV5eZG5m4ESY0JvMJ3r3pxE4V11TtE0AUjFrJFL38PqUaI+fg6ROTe+SVYG8w6s=
X-Received: by 2002:a05:7022:287:20b0:1a1:47b2:5512 with SMTP id a92af1059eb24-1b5568d3d0cmr28590308c88.26.1795916933933;
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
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
Subject: [PATCH linux-next 27/33] dt-bindings: clock: mt8183: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:39 +0900
Message-ID: <20261129014745.3375923-28-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174854_913709_0F12F36D 
X-CRM114-Status: UNSURE (   8.13  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_APMIXED_NR_CLK
- CLK_TOP_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_AUDIO_NR_CLK
- CLK_IPU_CONN_NR_CLK
- CLK_IPU_ADL_NR_CLK
- CLK_IPU_CORE0_NR_CLK
- CLK_IPU_CORE1_NR_CLK
- CLK_MCU_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8183-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8183-clk.h b/include/dt-bindings/clock/mt8183-clk.h
index a7b470b0ec8a..e5813611bc12 100644
--- a/include/dt-bindings/clock/mt8183-clk.h
+++ b/include/dt-bindings/clock/mt8183-clk.h
@@ -30,7 +30,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	19
 #define CLK_APMIXED_MIPID0_26M		20
 #define CLK_APMIXED_MIPID1_26M		21
-#define CLK_APMIXED_NR_CLK		22
 
 /* TOPCKGEN */
 #define CLK_TOP_MUX_AXI			0
@@ -165,7 +164,6 @@
 #define CLK_TOP_ARMPLL_DIV_PLL1		129
 #define CLK_TOP_ARMPLL_DIV_PLL2		130
 #define CLK_TOP_UNIVPLL_D3_D16		131
-#define CLK_TOP_NR_CLK			132
 
 /* CAMSYS */
 #define CLK_CAM_LARB6			0
@@ -178,7 +176,6 @@
 #define CLK_CAM_CAMSV2			7
 #define CLK_CAM_CCU			8
 #define CLK_CAM_LARB3			9
-#define CLK_CAM_NR_CLK			10
 
 /* INFRACFG_AO */
 #define CLK_INFRA_PMIC_TMR		0
@@ -282,15 +279,12 @@
 #define CLK_INFRA_I2C7			98
 #define CLK_INFRA_I2C8			99
 #define CLK_INFRA_FBIST2FPC		100
-#define CLK_INFRA_NR_CLK		101
 
 /* PERICFG */
 #define CLK_PERI_AXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* IMG */
 #define CLK_IMG_OWE			0
@@ -303,7 +297,6 @@
 #define CLK_IMG_DIP			7
 #define CLK_IMG_LARB2			8
 #define CLK_IMG_LARB5			9
-#define CLK_IMG_NR_CLK			10
 
 /* MMSYS_CONFIG */
 #define CLK_MM_SMI_COMMON		0
@@ -352,18 +345,15 @@
 #define CLK_MM_MDP_CCORR		43
 #define CLK_MM_DBI_MM			44
 #define CLK_MM_DBI_IF			45
-#define CLK_MM_NR_CLK			46
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_GCON */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
-#define CLK_VENC_NR_CLK			3
 
 /* AUDIO */
 #define CLK_AUDIO_TML			0
@@ -381,7 +371,6 @@
 #define CLK_AUDIO_I2S1			12
 #define CLK_AUDIO_PDN_ADDA6_ADC		13
 #define CLK_AUDIO_TDM			14
-#define CLK_AUDIO_NR_CLK		15
 
 /* IPU_CONN */
 #define CLK_IPU_CONN_IPU		0
@@ -399,28 +388,23 @@
 #define CLK_IPU_CONN_CAB3TO3		12
 #define CLK_IPU_CONN_CAB2TO1		13
 #define CLK_IPU_CONN_CAB3TO1_SLICE	14
-#define CLK_IPU_CONN_NR_CLK		15
 
 /* IPU_ADL */
 #define CLK_IPU_ADL_CABGEN		0
-#define CLK_IPU_ADL_NR_CLK		1
 
 /* IPU_CORE0 */
 #define CLK_IPU_CORE0_JTAG		0
 #define CLK_IPU_CORE0_AXI		1
 #define CLK_IPU_CORE0_IPU		2
-#define CLK_IPU_CORE0_NR_CLK		3
 
 /* IPU_CORE1 */
 #define CLK_IPU_CORE1_JTAG		0
 #define CLK_IPU_CORE1_AXI		1
 #define CLK_IPU_CORE1_IPU		2
-#define CLK_IPU_CORE1_NR_CLK		3
 
 /* MCUCFG */
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 #endif /* _DT_BINDINGS_CLK_MT8183_H */
-- 
2.56.0


