Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A961606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzb43uhP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfyWX553
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=; b=kzb43uhP7LpkZn
	lDth6mSoQt6TBIwJqUTLNY5pXrGGxCBqz6myn5EnpeZIXDZobYoWuupoWtc2IQz3yd3fFJlOI3pAY
	YqtLh3Qtoniu3HThtnZp3rgqEtLCYb40X8X7tzG0c4ixn6jihDRYKKcCzmYWmf1LVCgH4mHkM/ifW
	kRpvW709K5Lsi5UYjayY8VoZd4bedFiV0V/CtTTP9swsFj04leIRtB0OCpt2ihhspGNLxH5zmXIDz
	60BgglON5VdrcfDMenti4YFXV9lc4rB5eCGnhIy4AtKPGdPC1KbdSCWUqKZ9Gdb0sEQtWo06iAZy4
	1eqz0/dPgHDPM7mYFskg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4Y-00000001SlC-0yaX;
	Sun, 29 Nov 2026 01:51:22 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU27-00000001R0C-41A2
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:00 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3863db981d4so13184919eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916931; x=1796521731; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=ZfyWX553I+rw9L/BxqQNJ5UXra3yxscyO+zGQCeJp2pTxVwEfyqjbW6k6CHxowIFdk
         3RhJxwAbN0xkQBOaDzKTNmjrpb4Crz4UT+9KYYZa4u542tO4S9f3Y1HmqLdhe668O5WC
         pr7PHZ8oAc+bHIh7/YBZ52iUxEYVYpy2wolcHQkFXKKdiVaI4OHkSknMcSj26bEjBIJG
         xOBczOJQyhcRt2E47djJhKmYsyqb8bjAlu+s3q+MZ2ECrZNs37jmS9zYU83UOX7u8fMG
         dYUISHnrYIk5belBk5dK8wOtisDW8Gh2dFnfeoXD8wwEUn771hPzI5+mHKeePQscn6D4
         2Drg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916931; x=1796521731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=L4mH40NzTmaZMpDnuwh/1vBTi6PVEQXMPqYKBWtbyVMgPS78NJnEB7lWzESR+KCOR5
         cSKfDbVoqS2InbkUFkPnfW4U1SAuk/TCLErJc1YyIv8JKerCW9aaxH9GJVEDzkT5gg+k
         of4wzB/xaJx6XpQC2o3JdANtXlY+vDUf+E8vNvIZpFqplvo/rcsZLycPHuPbdA/nWdED
         KIcRiLutPCML31ADeQoyh3L4raBZ+UFJXwuzIJYiW03nvVTWNvzyrGLG2lfkEzaLzzNS
         /j1uY5E/cVOl5RHM1r7zkibagjl8i9bX/plfMOP9Gclr97u8CInQHvDbdjiWI59vD5rm
         faNw==
X-Forwarded-Encrypted: i=1; AL+hErHZgmG8lMqLL9H+xxDfw4crAbZFYoeTmJr2vMk3aSQKjzRVJr12RHjt8tL2Z2ijDRLvvGPsCNj6DPMQtNukFA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9uxxg2Rs/2bSggwEeIM5uRgtqmy0/OtV2zyhS5MaFNu/53fkAV
	oJZL9SJGtbkFn0lsHmgcA/NkxHx/isAXC8Zn2OLaKZbXsvunrNEnf13h
X-Gm-Gg: AZFdTZd0dNrx0IZ3gFTXV9MN0iyUBC6k7gq73NaFsKpPPwlBXl30K7fbRSln+vjZf+a
	7N+rFNBCv6TagUo9q2aNQlmy0HC3YNcEGoTeTNfPo8IRTCZCjceb7VBp2iNP4UIwBdYPpSZbsDE
	VTt+VljUZ/GX7ZsJwgjkJ69CgvcVK6xccbhARJ7FgyzVdr2gqgsQwUcmLKtYDtjYC+1bECrKS2X
	te90Un/djQU8E/ChNeFE5/XGbo2B20adQk2nSTAei2sZHsan7XMSpXhmdKhnPYBR5kK6u4dQCoY
	KxTGC2GgVsF5glbHGnr4t9Ols2as87/LtTuyesObR3CEU8B4oZZePx942c93adsRXfMy8mXBqjn
	EFeyB0fvSiC47C3BX0leeNnUb+mh4l1GwpoNbpGEyLyTZ9mo5s2Wp6927UuffTW73fWlu5Qguv4
	VDQy98DmfDUE3qKNBnUCRAOqHFm6Xm2qSYTrnj97ypxveYRTCmxPWu9wluDknSO5re0RzdwRWLS
	ktIt5wlMsS1poI3Gve+4lOM7+7kTs4DvSsdbNWbXsYD0vaorxmrqzt3WtmLVqblTzPgYYN+3uh4
	UnGzBDJFq9EyZixFf6R2mNiu/5B/oWcw5aUp4Luj5Q==
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr19889077eec.35.1795916931181;
        Sat, 28 Nov 2026 17:48:51 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:50 -0800 (PST)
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
Subject: [PATCH linux-next 26/33] dt-bindings: clock: mt8173: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:38 +0900
Message-ID: <20261129014745.3375923-27-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174852_052571_B2AFB98B 
X-CRM114-Status: UNSURE (   8.68  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_VENCLT_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8173-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt8173-clk.h b/include/dt-bindings/clock/mt8173-clk.h
index 89e982f771db..4fd3181122dc 100644
--- a/include/dt-bindings/clock/mt8173-clk.h
+++ b/include/dt-bindings/clock/mt8173-clk.h
@@ -149,7 +149,6 @@
 #define CLK_TOP_DSI1_DIG		139
 #define CLK_TOP_LVDS_PXL		140
 #define CLK_TOP_LVDS_CTS		141
-#define CLK_TOP_NR_CLK			142
 
 /* APMIXED_SYS */
 
@@ -187,7 +186,6 @@
 #define CLK_INFRA_CLK_13M		12
 #define CLK_INFRA_CA53SEL               13
 #define CLK_INFRA_CA72SEL               14
-#define CLK_INFRA_NR_CLK                15
 
 /* PERI_SYS */
 
@@ -230,7 +228,6 @@
 #define CLK_PERI_UART1_SEL		37
 #define CLK_PERI_UART2_SEL		38
 #define CLK_PERI_UART3_SEL		39
-#define CLK_PERI_NR_CLK			40
 
 /* IMG_SYS */
 
@@ -241,7 +238,6 @@
 #define CLK_IMG_SEN_CAM			5
 #define CLK_IMG_CAM_SV			6
 #define CLK_IMG_FD			7
-#define CLK_IMG_NR_CLK			8
 
 /* MFG_SYS */
 
@@ -304,13 +300,11 @@
 #define CLK_MM_SMI_LARB4		50
 #define CLK_MM_HDMI_HDCP		51
 #define CLK_MM_HDMI_HDCP24M		52
-#define CLK_MM_NR_CLK			53
 
 /* VDEC_SYS */
 
 #define CLK_VDEC_CKEN			1
 #define CLK_VDEC_LARB_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENC_SYS */
 
@@ -318,12 +312,10 @@
 #define CLK_VENC_CKE1			2
 #define CLK_VENC_CKE2			3
 #define CLK_VENC_CKE3			4
-#define CLK_VENC_NR_CLK			5
 
 /* VENCLT_SYS */
 
 #define CLK_VENCLT_CKE0			1
 #define CLK_VENCLT_CKE1			2
-#define CLK_VENCLT_NR_CLK		3
 
 #endif /* _DT_BINDINGS_CLK_MT8173_H */
-- 
2.56.0


