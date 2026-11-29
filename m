Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6900E606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gc/IMZSa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+w0CYcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=; b=gc/IMZSajgjocG
	OnMbbFFgd9bhvjw8wPDsQw5xElfhZ5o5tL2cMbQ8NZRFk/r9Yi0kCAxO6mEXjdp2v8CpXauziVNDx
	SFtUtsxCNPerUE4eNQ6oq0hD7IXpKq87UMrEEigL9exrzu9oyn+mXq9FEx+43q8vBipgYJJgNDhkk
	2k/1nP0So1kJJ2K/gPukOBKM0Py+/IzZN0EtVjgQ/hbcFcn4wS2wlsj2WlEhEzlwwwXx7J04uQHFR
	o1A2XhKpP4/oqSbD+4mMVZ8MJg9r1h6iBty8CDA+hWfU8uDUKYcQKdb3pYHxsDYD9XjcOB1+hNZXl
	bGVF5z7sN6gkJLUD0LOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3A-00000001RkL-0AL0;
	Sun, 29 Nov 2026 01:49:56 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1l-00000001QZj-3L3c
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:30 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386c336eab8so5971426eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916909; x=1796521709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=S+w0CYcUvpOklQTfk7U2j6do+7WHkTB8L3r3Ws1RF0ksSvbwfw2mcOGq4fCH2NxOHw
         xymDMrNwTnDEbwzbtnIormEwtAe+dWvmBWk38l4VLn15XbAqTcVGjJVI9abm94VpXtEv
         t5lH7SLQv8nxIQEZlAaFjtW342psIRyG3iW1V3XyjgA71z4NQZ0lYAaqC1UThTAszYHg
         2MBdF3/etlZjERjART4CEplzbxnCr6FZ9Pu0KpHW2CL/ln6SEQoMYf1trG2qaAXjZ3vP
         ulZMiuBVdusa93wl9hYOoDQrrLVyMj7Lkx0iBkPTpF0F9DgAUpZF0h5UwCegWCb6U78p
         4ACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916909; x=1796521709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=yiSewaI29P5gQ4CEJuDvX5yIb194N8hKEuGXNT01R7FoQsjEO/NYCzVvOysyeFjzy0
         iGNDCT9Bz/Nx/alfh6X8n5ApBwO0JHzEpnjjdesY2XUirum9J+rwwzDMfpNt4mZSQXUO
         ImPt+f30fLfiir41bas7gT8xNg2XB4ZojsbibcM/ek7vBv0awXAy7KpVPdlJagd6A3tW
         0NDY3WRJ+actXDqzA/uPTSfvpPGHanBvqWf0QjQRSlvCwww6BAvjp4x65j6VWp3RqoKl
         qRFQiFC8HTNLV25y37HXJT09drTUbv+5pM8yb9UHTjai2BTVj9auP4QsLiQLJPyRQesI
         e51w==
X-Forwarded-Encrypted: i=1; AL+hErFQzwsAa7RCvK47RnWbLlSFF6LKK4TrkTZ742EUtTwrlZub4OSuVTlv99qi6WqvLSvjj1mIsdY8iueIhDqA+A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+++cl68ZAvyYvUeSnTtsOoYkCsmdtwDA5SxRQ3AKKmjfdXqgTr
	j8f8F9FWKvoKsBQ8AgIDZI0frKotCwEMeSTtP4h5FALChRzZOLwlLGjj
X-Gm-Gg: AZFdTZd/uhJrewdUfXP163HLAXDhMVjYmgpeWT0P/NJz6XWM21hWYF5OAkmca48jyuj
	wITrWXynP3EuLjeIVnaMPyAYLN6YWNX+vMQVs2WDjjEYb+PEeZv5G9sSC2xxwcBcEKc3uyCjAVT
	FixRZyiq9UZ+dii27racBIQBSGvHD5u9ElxbV/h262r6maKSnsbrfdUdt6IcZhaZwB/pMdrXq8D
	pAwxleXF23UIsQweQ5gz/La3BqjJr5JnOLqBtP6FWIuM1pIkyzNxfW8ejqQh+81/IQTJdDX4fmT
	Q7Xon7UWw+C9QC98QGORHNEccKy89aIgzPDBzq/cRiePUQZSJCawffFD6Mhj4o9sXDGfr1XNUIx
	/0rj4fvbFdW3e6j+4tE2qWcYhudlxoTHhcGhyLCGMrVrrPxw+SxkxEaWjzZs5PX6vhTXu14agMJ
	Tr6OeUnJWGmjutA2VVaRKGjy6PvIFtFpk3sAkR3HeklfK2QcqItS+RR0XCh3BRS+fhfFvr/qYSt
	H6LOIEtLhhrjczNSMKdA+T3aX+930uaDLMeQuY5BQ+QyZJ6OG2/BzYO/5EpJuhTo+4hot/fsRBn
	QG/Kjk3KUeSFxTMztchiehrx9hawEtNSnX+ZNjLgIA==
X-Received: by 2002:a05:693c:884d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-386d9ab6c21mr8890374eec.3.1795916909176;
        Sat, 28 Nov 2026 17:48:29 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:28 -0800 (PST)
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
Subject: [PATCH linux-next 18/33] dt-bindings: clock: mt6779: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:30 +0900
Message-ID: <20261129014745.3375923-19-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174829_838090_A76F4D70 
X-CRM114-Status: UNSURE (   8.10  )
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
- CLK_APMIXED_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_GCON_NR_CLK
- CLK_VENC_GCON_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6779-clk.h | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
-- 
2.56.0


