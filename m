Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F514606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fYn2wQi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSyuK3+F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=; b=3fYn2wQiz2yvk4
	Nh4/tgPqbOGsn+mRyE8qVaiPEGqTuvVihsFoT3/mdzE5QlhtPd0dAQViEeoYk5rHMC/FeCIg16rk5
	+4z/gasc7w94yC4VWVrL8gPESTr3GlkkYdXhJmFmRdAls4+6yB1K6Ycvdz5vRYK4X56sAgL5gZ6qh
	4jf1VYZ/+yjLQelo5FSRBYnbGQMlHUq+bIEBjcIZ1Z6jH+W1vf3XLBM+DxtWyPCJFcX2dQPgmUQfi
	FQXYe/QjDdIB/nHXQsXp3L3JD8QfmsvHSnRnwaKbcKjg6qHyIfEqp9+LLH/t/otm0qcMkIN5gWKJG
	tx4jWmnPWeblPka2w6mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU37-00000001Rj2-1vOR;
	Sun, 29 Nov 2026 01:49:55 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1j-00000001QW5-0Wsr
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:28 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38644aedba1so15130612eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916906; x=1796521706; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=WSyuK3+FqfTPUroQNbsMVFw4MmoDqkfRXhajRffeklE8a2ZVEpEnQ8+4Xpu9rkorCb
         gE78KpLCDdc/Flo3NTXZrKGiwt480DmmRye3yWVxuTgf1p660B/tIPcQLoIQtQdMCuNd
         epna9o2nbhAramHccUgaJLkNiif9lWxvQLFBIzfaksC/7w0CI9QvhRAWyS6XaqKO3JIm
         ojT+CObTBP499cZLNXdIxTM4g5G9w11gmiLrrUGs4FcA4CSLEOYM5XRItaN4jch3IXcu
         OPWjNBBu3ByXP/GVdiOBJQNFsCKmaMdJObxZSt7jZ60Z7LbEGRcZm9AIBk2Ns2ErqnBr
         y5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916906; x=1796521706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=NkVbN3iGyFhBSx2quhu7ul8liae7zf66r9yIFSRSjqW3qY8meVhjMFmP67ne2EQ5FE
         Xkd+NfT+UPzNwWpEHe+nba6hGlkY8aSH31oglh9ICDO9OMbZ+auhZotmUaUb3IVis8DO
         O7VOMVcD1IuHSzHtc1oNCaEP8uXNxYUEYHGIXr4cwdEMcFisLOG6W+CW3JBKofkR+d+5
         Rcqb71mecWFXBCIY6OGHBCdPxyJ0o/nPjItCzb6OXuoFtFMvp/yAEMa2p4w708T6SDul
         IVDHdBuKRq6gF0A19G2FXLsLyRHAjhcXggPs3bEbnT0uoME3Fl8kP1Kdevd72xLcplKN
         Nu9g==
X-Forwarded-Encrypted: i=1; AL+hErGdqzh3WjwKDlWNKIAua17Rg4ZIJl2H/PWpgASDMY/rdV0li0PsAfGrYd4eIQsGEUrJV61ADfcsOkZv+bCIOg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bZY0vhUGJKXMCkwA3eCXxmrkZBhym6Dj4FVESa49r1tvGTF6z
	55fIF8L+uRHwfI2FO/siGohWCaY8Nv052Pu7ngyggQRchPAViuU5B8IY
X-Gm-Gg: AZFdTZcA7UCCkJr10woIy16NbVs8uuntBWhFXyIrxq5LX4iVAlpqInqff/vLOElnPqn
	PKd78uQfWdZyTDjRoqFsxZHa5rp3D1Dtg7QEayPCuuTksCplBmwt1IAKFfw3fud5bfvfCDrED0C
	xwAonND6UqPwlQeMblwvVluZ0tLgynnL54btvnX/y2LvZMSm1ItQywRNGvBfwUCEnmgvCWrU1VH
	8N/hZ4z+d65FqXkDXf0f5ysPVTcAOaiaSFKmT6taBGDB9FZcHjnKVuVmPAyiGVXKDVCSI6gnQX7
	rOGJLPbOiik0g3SFPQpT6oWyQprYyr3JRKSJKuUiZNL/RKv3kYDXhtPyRsRULKUrNnEmeo9jd/O
	rs00nbLpvznYFkHMhkwbGWpcSM7/WT6jde8Xm9H2xdphNJ5/BX+zBv/GO6xkN0UhFCyaNUtP3ws
	q8v1bZKdd73tFaBIV7RBiWG+dUFWJYZr42AwiBsP8z9e3zKq+v78mT+aOqkLdpCG7XRdHWh4LAt
	5PlE3uyJtuUgLmoz6Hk7Sbswlv53AVyoUznZd+tvwqL+qnluvidRMJuonmqtvevByubdjgKu3Iu
	J9O635IlfbgbkZbYa6hniicdDR5aKKm5KhMQVObDriE=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417506eec.4.1795916906369;
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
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
Subject: [PATCH linux-next 17/33] dt-bindings: clock: mt6765: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:29 +0900
Message-ID: <20261129014745.3375923-18-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174827_204629_CE44AEE7 
X-CRM114-Status: UNSURE (   7.95  )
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
- CLK_AUDIO_NR_CLK
- CLK_MIPI0A_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6765-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
-- 
2.56.0


