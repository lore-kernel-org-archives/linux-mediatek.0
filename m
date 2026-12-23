Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A458A606A680
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 09:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4sDmwCo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/GCG7Ut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=; b=u4sDmwCo5qt/5t
	He6JuSA1VwCqNLY+L9PRbH3nTDytyBSSiV8ca6Kv6zcVXaXfKtWhBYMdgrWlfiy/YXJ7vr7T6W31y
	LYleU9f83yYhbvMtkJE+fD7HjJz5vM1Hq1UZVFaOHkbGgDNxZ30twTaex4VofB2a4JLkbGEhwHHc5
	TCItc/ZcuEdUdLfWDjIXcakZLTd/AnjEnVQouSLyfYxlSrOMtwK5yyg8Jnqd81UQZ6qKWPX21JeBK
	ddeCu0Ig4s7iHy1DbnyoCHVNW32MsRB6k7NkRmPDYDP119N3DB2NJlUQBxsQKTgBTc8MGUq0NnjOk
	V3ClHOVZgL5sTDkePIQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5h-0000000CvqF-09SK;
	Wed, 23 Dec 2026 09:57:01 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5e-0000000Cvon-3Bsr
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 09:56:59 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8dfd7870927so977005b3a.1
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019818; x=1798624618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=J/GCG7UtFQUBjP12FnDGjFLw+1Oi/6zOOhvl5ib2+XPzqB+J8bJXv/oIYiqjvH/WZx
         6CgqdoqXX18QTacIsNgML38wXRfzockwVzLG4ywCgQGLOczmqhlqk3/q5zF6pRDzkZ4Z
         xwwtC1KonwI2rpLWUOv2FtxYOpesjMQ5XfUcR7gmhFdmlQQq/Y1FMa3ST8pmK+YYos9O
         x7rDoNRLcRG4cIpJCftlYNkBy4FwoxEhjffvM/PG0CBjC4hvEdY1MHMWqEPD9cuv+GG8
         Y7H2ChkXCJJZ7GGedExZArl+vm1/c84oAQJdwTsHOylJcmhTM097vNYQnjEza01aqO7l
         8d7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019818; x=1798624618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=C/OdUYsZEDBDDrkZB/WhGA78totCIcXpExX5Hjz4DLaqer8GxhxDWYWFbShJwNvUPe
         /L2DI7E1HJ1amzuHGdJem7Ushbj2aVaSVIA2bHoCOX8vHRvQx7YFJfzlcaorr3WJrgvF
         TUHFwT7Y6I15oaQOPSIqfJgMAQxnQBtzH3HdyhTSoXGAPlz6nn36D9K9KJf/2JhWVHgY
         /HfA4VI37coe2K0ml/LKwRZxIhzVQoDL8WewsqBEvOdgqR3WA0sps7EF4/l3AIBkDjNb
         rsXPEgexNw0t0mDw/d4Rfv7hABtd23/Rq2iR7H6tB+CmAJBl2tkRXDfdKQn5wCpAtGv2
         dnCA==
X-Forwarded-Encrypted: i=1; AL+hErHXXZQCRIhUYNlcsG7xAOd+97v05vepvEj6U9R8FyqZSz76lvUQyWKn+/Xfd++3uck5wLcPSyk2Ngh3eLcARA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGBxaVm1+frRlqycs6S00WQ3LnJizPpUM7mFh0q1oVpj3Mcv3as
	nfr050X8CMOzPtO9Li8S6K3vqqZl1gPrvj18TH1DsO+AIxfQtkyEolF2
X-Gm-Gg: AZFdTZdMcEKW3kMEodiaYQ2Ebqihi3iFBmpXqCL6oGLlkBllTlqJbxnRTJ8mcURpXQ5
	+3YtM8vtpMFm8YaSVdi627u46L2FSKnriFfLKYlluEYCywL4ntNOeov3d7hVg+a/Mbv8kpj2ucr
	FaEMfXEeliNjeEDsp4ngIiFFLmUCgrB6kY81dQvR4PwngyD7+QgMa4bc1XSh0Rfn1JBBrigYMMY
	F7aTqFYK6k4T6FeS6oOXd3NEbOR79iHWNctRlsT85c82eWRyjXcUy+5qywgTOk2C+uuUyEIHRU2
	jMdEt1Smt0I1UZl/xgIAT29LPYHAOqm6II8MiiDPIF1ZhvsNE9x8s3j8IMQtuwu0XYmwLFlvbgr
	V9Aa9Y3VkbaUEYJgLxJd3BoUCS1GAKFWOEUT7GS1buf7uOyadkugQK82VKkDzaSGRgpe48sX8lZ
	WYSc+T6aGoQM9rRHxcBCfey/R+D2g4f/jpcsTCSIgqG1id9THOMU7pxcYUiLiD9tODgtWg0PmLN
	UjVHr3W6IhkWFFKTHx96tQdYcEKYMKIVhTdWv12GD+QfhRcyhG1M/VWhU0mvs3Ts9W4BGs5He2G
	8DZsysMJWOgpLVLj7Qydq9IR6l2BJ67DV1bzvn+8I3LsrUQDWf65x1iCRxlinXJB
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr4602082b3a.11.1798019817663;
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
Date: Wed, 23 Dec 2026 18:55:28 +0900
Message-ID: <20261223095529.953352-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015658_802510_EE5C7CF9 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since MT7629's TOPRGU reset layout is not compatible with that of
MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
controller support") added dedicated reset support for MT7629.
As a result, `mediatek,mt7629-wdt` is no longer compatible with
`mediatek,mt6589-wdt`.

Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
fallback as deprecated.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..7bd7838faeca 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt
@@ -44,7 +45,6 @@ properties:
               - mediatek,mt6582-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
@@ -53,7 +53,9 @@ properties:
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
       - items:
-          - const: mediatek,mt6797-wdt
+          - enum:
+              - mediatek,mt6797-wdt
+              - mediatek,mt7629-wdt
           - const: mediatek,mt6589-wdt
         deprecated: true
 
-- 
2.56.1


