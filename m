Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741D3606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHJjwXLe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzPpQtC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=; b=CHJjwXLeWGEPrs
	RoDYESoVLQVL2Ibxfw9Ilzx07+1rPRZz2Zi8e/fv7wtxtgmxVrauTjgvJ4mBOArcvFAd7jm4TdYWx
	DFQrncYhy3Bi2UJOcYd/Yw84tqaYTSZYRQn04nk/kIqtB2xDgs7sbkGulfKciAKz0Mtw175M9RXy3
	Kp40Lm7Nz1vbONSoVQEG5EHdXGdD2HQXiBbS5dMoTw+yRfv3kdBevP2HxbrH6F5JgDHe5GGk1PHCm
	iLdns2DWh0qnDDkUoMEoc7j+t6fh00PFJsBz35B2W+elDiozKvt1upmEm5J3Z9liHtY+dmWCrhHwp
	ypzaH64UIE5tugwITjYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5N-00000001TFL-0ZZI;
	Sun, 29 Nov 2026 01:52:13 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2O-00000001RGL-1jLt
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:17 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38699cf08dfso12196366eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916948; x=1796521748; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=;
        b=yzPpQtC9VWBFO0xD4LzyC8XVnxPYAf1HUgylvYYpwjxfyyzY4JGdmf3J6YVT8ODFbI
         NV9crTC0PwlcPT+d5II0bOZ8f2JJOh16YvJR2YOlSbXk4acKiBnnswwmlDPz0ciGVPev
         kw9B7etq/drbXBtVAq1SSEJPKFClK/tUFMlAfkMmIACGpc4CfBXJ1SVWp8+BqPsO+miA
         qSrcKv1AoFgpGbjTvVUJmp4VRa3JwnDhpYGCV+v/M0hB9HoxFLtoNLVGDXQbffVCSix3
         vCg+rjudSbC60/2b89ztJOMfxbzxVilwlpNbwKSYSOQL/52NbcVA21jrvVjjmeQoNr7A
         iZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916948; x=1796521748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=;
        b=RVD83N2YgDroUSP+67VOycp/zJcJiB1Q5wpU5TvEhFI0Xo3QvEYoSrQAByDTd7IYpY
         7QzCtzVA+lpwLL2FoleOIUqrdy52tImb6OwWbawClcD4JWIr8LUnJbkpaPjk35TqB+dx
         8p2voveI6efa2GHnXQrO+zbD3QxlEcUqbDiDvHZAssez2hb92RbAJO3WpFsg3AdeYhxx
         IGEt0o2Sr3NdejeftF/yCCrCjGgf1O302W42MC7ywILvqCQauXpIopXdaJCWqSQ+Xg7X
         WvfElDSb0YVhPuw9tz+S4icBASsib5NKYvzO8gKDh/HQNaXh5gLgV1UDBjkUPgSzYtCS
         5asA==
X-Forwarded-Encrypted: i=1; AL+hErH/Zrvk9n12WdhVLAFxfQQ/1lpGE1YYx3A5fcs0DTDAmLIqtKcbH9RvCQhyb0fSgI1jZuXFWYomge6Q7ua0Lg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+lAG8tz1hKEMvKAxGCwBIRzhCZiVKma0uAhdukUpPJ+AsVZY6+
	SqH/ttILb67ZirK4uunAVwyDWFBzaDbqLGp7CCgKdZe5PBhonUPsJZQnS+2M46ls
X-Gm-Gg: AZFdTZfKf8Fc33H0HUImBcdxCkYpoOijh+cAeI7FRW1/NENDpe/+e/DgFDHdRyv+yjh
	2kS8YBA3gBJvGKHsyKxwTda9zxQ2L9TNc/qdwonJvthSCM4yrLWHRB1p5UjLqXtj3fSEiuUJvAV
	V8Hfs2Fm69jD691RKMn8UT9S5a6IoV50wrQTGq6JjG1yhM0wUUjIQnqAC657C3IvjnbJgAZTIuf
	VHT9S6H0CKjkQkD2BnrylabcT5jAMrfLUCrDJo/+GJKSpNKHfI9QHPsQ/NWza8vmWBNE2/qYfy2
	jkjBW8sIi5pf/MR/iuHyFBPd1x42KwoxKPHoKgvHD+dYQAH/9jOt/cZQ1KX66lgMAO3BJnOEAV/
	4ZpRAqjRF1DO/MmEk9aZ7Kvi/UqqWnk4UxFNloDMSSomHIv1Evu9pWpFP/4raR43QQrqqKUX05o
	82ApFjdqpSRAHfHgYsevPLNNfoautiDQldSz32aT6ZadUlibEuOlxxgQ3ZL4X/kiMjut85YNRpz
	fteU/a0olAdGOdE7eDBy0ZnSGm/P7u8OEAQvVXf8hBeZO6dlw2+kcm/R0iXYZj7h6n+yUP1mEfq
	VkERtwM7+GxvYe186+jNaDNFke716SpLrQNYpVCExQ==
X-Received: by 2002:a05:693c:864c:10b0:386:964d:45d2 with SMTP id 5a478bee46e88-38705a988e5mr211574eec.11.1795916947689;
        Sat, 28 Nov 2026 17:49:07 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:07 -0800 (PST)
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
Subject: [PATCH linux-next 32/33] dt-bindings: clock: mt8365: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:44 +0900
Message-ID: <20261129014745.3375923-33-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174908_507414_A6A06558 
X-CRM114-Status: UNSURE (   8.29  )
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
- CLK_TOP_NR_CLK
- CLK_IFR_NR_CLK
- CLK_PERI_NR_CLK
- CLK_GCE_NR_CLK
- CLK_AUD_NR_CLK
- CLK_MIPI_RX_ANA_CSI0A_NR_CLK
- CLK_MIPI_RX_ANA_CSI0B_NR_CLK
- CLK_MIPI_RX_ANA_CSI1A_NR_CLK
- CLK_MIPI_RX_ANA_CSI1B_NR_CLK
- CLK_MIPI_RX_ANA_CSI2A_NR_CLK
- CLK_MIPI_RX_ANA_CSI2B_NR_CLK
- CLK_MCU_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_CAM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_APU_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../dt-bindings/clock/mediatek,mt8365-clk.h    | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt8365-clk.h b/include/dt-bindings/clock/mediatek,mt8365-clk.h
index f9aff1775810..0a1f02a7d0d2 100644
--- a/include/dt-bindings/clock/mediatek,mt8365-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt8365-clk.h
@@ -147,7 +147,6 @@
 #define CLK_TOP_CONN_26M		137
 #define CLK_TOP_DSP_32K			138
 #define CLK_TOP_DSP_26M			139
-#define CLK_TOP_NR_CLK			140
 
 /* INFRACFG */
 #define CLK_IFR_PMIC_TMR		0
@@ -221,11 +220,9 @@
 #define CLK_IFR_SSUSB_SYS		68
 #define CLK_IFR_SSUSB_REF		69
 #define CLK_IFR_SSUSB_XHCI		70
-#define CLK_IFR_NR_CLK			71
 
 /* PERICFG */
 #define CLK_PERIAXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_ARMPLL		0
@@ -245,7 +242,6 @@
 
 /* GCE */
 #define CLK_GCE_FAXI			0
-#define CLK_GCE_NR_CLK			1
 
 /* AUDIOTOP */
 #define CLK_AUD_AFE			0
@@ -266,40 +262,31 @@
 #define CLK_AUD_I2S2_BK			15
 #define CLK_AUD_I2S3_BK			16
 #define CLK_AUD_I2S4_BK			17
-#define CLK_AUD_NR_CLK			18
 
 /* MIPI_CSI0A */
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI_RX_ANA_CSI0A_NR_CLK	1
 
 /* MIPI_CSI0B */
 #define CLK_MIPI0B_CSR_CSI_EN_0B	0
-#define CLK_MIPI_RX_ANA_CSI0B_NR_CLK	1
 
 /* MIPI_CSI1A */
 #define CLK_MIPI1A_CSR_CSI_EN_1A	0
-#define CLK_MIPI_RX_ANA_CSI1A_NR_CLK	1
 
 /* MIPI_CSI1B */
 #define CLK_MIPI1B_CSR_CSI_EN_1B	0
-#define CLK_MIPI_RX_ANA_CSI1B_NR_CLK	1
 
 /* MIPI_CSI2A */
 #define CLK_MIPI2A_CSR_CSI_EN_2A	0
-#define CLK_MIPI_RX_ANA_CSI2A_NR_CLK	1
 
 /* MIPI_CSI2B */
 #define CLK_MIPI2B_CSR_CSI_EN_2B	0
-#define CLK_MIPI_RX_ANA_CSI2B_NR_CLK	1
 
 /* MCUCFG */
 #define CLK_MCU_BUS_SEL			0
-#define CLK_MCU_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
 #define CLK_MFG_MBIST_DIAG		1
-#define CLK_MFG_NR_CLK			2
 
 /* MMSYS */
 #define CLK_MM_MM_MDP_RDMA0		0
@@ -338,7 +325,6 @@
 #define CLK_MM_MM_DPI0			33
 #define CLK_MM_LVDSTX_PXL		34
 #define CLK_MM_LVDSTX_CTS		35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 #define CLK_CAM_LARB2			0
@@ -349,17 +335,14 @@
 #define CLK_CAMSV1			5
 #define CLK_CAM_FDVT			6
 #define CLK_CAM_WPE			7
-#define CLK_CAM_NR_CLK			8
 
 /* VDECSYS */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENCSYS */
 #define CLK_VENC			0
 #define CLK_VENC_JPGENC			1
-#define CLK_VENC_NR_CLK			2
 
 /* APUSYS */
 #define CLK_APU_IPU_CK			0
@@ -368,6 +351,5 @@
 #define CLK_APU_IF_CK			3
 #define CLK_APU_EDMA			4
 #define CLK_APU_AHB			5
-#define CLK_APU_NR_CLK			6
 
 #endif /* _DT_BINDINGS_CLK_MT8365_H */
-- 
2.56.0


