Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BC7606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MhlNGNwS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeQRyfTb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=; b=MhlNGNwSTyfmHx
	4PhRlSTnWj0lu/PAviPjWqTcpKvHDJnL5irVX3qSDp7eZNRB8qFIjxsCocsrv1JiPZLaUB2ylfXgj
	Du897eNORIYxlI5mNDWDPBypODD/GZ1ShSQcScHmSiKU5j2SXXIBETjEoE/uAZAiVOVYTh+h8uS0q
	Vzsc42qm+ZJcztAxoMgXwgHeVrgrya8BCu5i+YYvVu3tWpbwCxABWvtfHWbobvndVWgHpeG8Gbu8L
	9ZmuOnEsvXSf7sXDQKRvzgfV2gxoADU0mBQme7j/n4i1MwxckodwztU5pVyU77Mt2YreeJapQi0oD
	SOq/yI6Rlp0JNJcLyoPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4M-00000001Sdk-3wCU;
	Sun, 29 Nov 2026 01:51:10 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU25-00000001Qx6-0EhN
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:53 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38692f62b22so13295054eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916928; x=1796521728; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=SeQRyfTbOLZdkOyFfVOq5qXeifh2DRTF4ybPQFFoFi+LyVj+QsPEUMIhJ6YCZPR/5X
         g/mnPgyn6gEgucgBp8iyrtLJ0+xMR1XPM4pJtxyMU/Y5XAYtPnNDBXH/eqPZce6lvluI
         qXGfofeaMzGtRG76frn2nHifDEZRHvOyp09c9ktBhntA/6wo87KGy5OPHUEusmVC0HiB
         hjg4QxJVjN+aluAPLmKNUlJkInobdaVVeG0qRk6ne3TujC+aNIhxukvCiT3ubaruQWCK
         timA9h4quXVW1Cd7thwAjAIsiznus0qI03BfH6JbcUBt9/2clJXoiBTGPbdnylPWZunA
         BpIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916928; x=1796521728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=dy+xdVzqe/DPBAYjcIa7JS+7M8c4KH3Augj6oXTrtlStP/WeeJdbrOWEBNGU0+tNvy
         CYbtzbzO3rZATCQW3doonO8QYX0iE8sLQjc4vYS49ciiW/gz7OXN7Z0YwfNuAobCqDUw
         /mHLNBDAbotchMRsZqyIjHA/KYdMeB3KaZmoT9EPp+va85G0CaAoag65h69Te1popWAC
         2VsZ75utvnHtfBQ7v2GwWZRoUrhvmhyWA/HCNPg2rpUbiTxEdY7zMxx4ykMIC0+9UPD5
         5fXAk+sxe3b6xLFqz6lcThZ3+J+yJ5mPOi/MyNB/Hv8TqVAUoUBH5QQYz6eprogpYoxe
         7DGQ==
X-Forwarded-Encrypted: i=1; AL+hErGNjYe7IrMvgCQIN6OqC38ATFzZr2QA2MyAML3CEqW5nXzMzyZa/i9NpXbiMTSPr5x4nO8sxRu/z/SDnbBRHA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/GW0NdXROIV6peG2wMBWnQrONpq2S7KYyc2E0eK3JmXd5yfF/4
	WSjx6C0By7I6xCymjBP8QrC+BkAAPvZEi68MvtjulN+O+wRB30/sJdIw
X-Gm-Gg: AZFdTZcv7/GC85Fqq/J4gyWUfPQueAW5I2w68XCInfK7P6EqvTTGU2w7UVWE7tz3Gqw
	CFnnqJ2rpLsDr7BN3QI9q33pkStJZ74JwmKIJJCD/ip7o+KBq3/ehDyBM/yp1/qVuWIVW10W6Ph
	/ohcJlr5QJZTnIyGn6vwzN9d7sG8uzGPist096RQ+ZfQdBOy1s95YwdZxssLAvc5hbuC4WYswYC
	yzt+RVk3pj0UpVkEEYiQEgzReJlcSnzzfq0u5QjbN7p6/m1VysEBsb7ZrB97vs2QldvAYZdlroJ
	7TLrXjOrxN04vr0nVu06hStSTA9jp3qEAWNWQykRbHdoHl28JtEMCh+vWXoJhoMxGwNrge8ty4f
	tasiG2jhCadK1NC56XsCQo2uxDXiCg8VXu+gqevCWKIfawK6y6Tv1Zfu1YUbovHAY3bQ3DPqnnD
	IOrMc/v7gBWXZzxHNib3dkaCslIsqoX0zxG66y+Aqpw2pFWB9TL3Xoy6x5bnhj+o3+Vu6MIq9Ux
	9HGZlWUkH+zF6O7UJKIS0cGwY1V73US7vVIqvk+PRGHvyw1UV2kAPfNY77JVBdOqtcmTkNkJW98
	bn29HD1fWIOKjpyForo80HVwYVHDyWbQymprJra0+LQI4XtX/uq8Wugol6pieG0=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr32141325eec.35.1795916928419;
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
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
Subject: [PATCH linux-next 25/33] dt-bindings: clock: mt8167: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:37 +0900
Message-ID: <20261129014745.3375923-26-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174849_123617_FA7A9616 
X-CRM114-Status: UNSURE (   8.20  )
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
- MT8167_CLK_APMIXED_NR_CLK
- MT8167_CLK_TOP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8167-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
-- 
2.56.0


