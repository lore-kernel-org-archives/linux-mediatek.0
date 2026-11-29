Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA49D606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0t59V8eR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnU8poaw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=; b=0t59V8eRUxneEA
	TLQ9PyUqiWDeyc3Jmgg5ARsr2c4EZxzuuMpV5dVBY//HE0frWoShBsYJE8BGCiEKTuSTFblCwHnE1
	H5HqyETOh2Y8jdOLeCncllzRA/oM2A/qKlZDJlc2BwaUUWpnmMvHjl6uAV8zNpiJMZq5iGZJj6e1R
	CoU46zk2oZEmpDdyNzVirCJU6oubuzab1kMIrJg3M2sbRUt11OdfmVoLwHdg06z5wOYVpeypm+mVN
	KsrF7SXkLCDTZYF+v0tlC2OVHm2IPNSJg0cI4tzRVTT+ewIUDU7LW1yFtpvnvYlfBTHEG5ZEs+v6H
	khDmX2OjvaKSxXJ1KRbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3J-00000001Rsu-2WfB;
	Sun, 29 Nov 2026 01:50:05 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1o-00000001Qdc-2MKH
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:34 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393429eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916912; x=1796521712; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=wnU8poawqKMjokN3Fb7gF5vt6KimHJ7Exx7/zyUcFFehBeJDMqYtZ+6xnCwQ3pTKs5
         BVALII4JpAk944IDXHk6BNQeQtjkcuYpmO21JWtV5pohRDHVrcOa6ITAp/tYfFSs6S3O
         hZh2omMPqOY3al4NH5jAbHw5Gm365QzkJIcmqaj54l+HQ4JF5P6mXkzp0SmjGm/BI1/R
         Amtlj0A7CqT0XORKBh9iCgUXfELxQQsMkKjTeECls2nLRluABDUL/qewh9yGIp+7/rTQ
         8tVVxeNCvw3q4D3oI5tS0rgggRmU6cmQw2pNemC/7a6d1PTwmcPnXcke25tMt6FrDsL6
         GZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916912; x=1796521712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=d+IlQF+KeusXq9PWrd4xFasMkNeuSRM+ekeVNro3Ndk8UMzMY2CGVULPsSM8rtXnp7
         DUGX4WwMgST0pp2HCtFiUOr+c9AZmMRQ3M0JdZyS3oRAxtNNFl8am+TI1E0sk+1FwUSy
         W0SHsxzDc2fvYAUs7+T7CNFuw1oEn7J+EFvRxJrLB7vN9ct9wqSFfGH9SnHQfmhKSczB
         S1VUho8roMSLWkVykqOPFeeTVn5i7DIGJt1y9kvXu4P5ZYkvEnBIMjaQNM7LOXbytm3s
         em7hhH0glfyTdNQuS3jnU7J31lV7KQ8l3Nh1Xy7yz7LM0lKR39nDESOvd7ezImAeVacJ
         m1Sw==
X-Forwarded-Encrypted: i=1; AL+hErFImzACxMDGzvYFQzSHF9MyD1XbiTQycVL3aoiVv05DE9mmdxEURTlHkudvHxcjyIGFMXHmWfsdY9nP2kMgIw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8At7cWvRbnEc5WlBIolFARGsc7/QiQ0e8P1aBu2nmYXVC3ZF+N
	0bUt5CHkIzpXevwwa3+dPLSldTdurhnihci1x8tFROlwu7zwu0zbMLcD
X-Gm-Gg: AZFdTZc/5GszF89S2WFbDZYSiYgLKt376DXBbMBl2Us5uFa7292c8/EFkq5hwgKKuCI
	dPaqLDvMf3qMQdzWY9zT25okGmz2fVn0vug730Wsl8Ys3dZ2GRja7KNd7JEOCaii+xrdDqfdfQP
	SEYpu7MYMot44QP9NE3i8m8ATPgEvzcAFnmjFJ+Oewm6L6shYC6Z8HRi646xeGdNYlipB1kiRCo
	YVwUQ+wfAz4TQc12YtVGLmxP15jfGDwLlRC7ylHDktqNd3opUZ5+jD1QmqkiZ2ATOII/WCqbgwE
	yYYGsQsrDaxyamVw3GZdaPIllkrEbICs9TULPp3GelX/tBUYLb+VcUtmvIYPeLqJn8H2tfki8mU
	eZd8VDUC2iFwjq5t4xzxW0K1PrZQ4j+3f5WbZkN2eWYKiyNbYciQDsEJf5BES5A0IYxWJTZyOUR
	F4l7A/3VA8a7GvGOEsOFlZFmGrqkjEPmqPjTVmRB14WCmwh1ZWk6FzadgbU2OORSKeCZhsnjhEm
	8mAXVqDcpPRmSFboLS43MDmSZezIm0akatJDC/ILqKHHoxs+XDlZMxZI65feB1GBfLw6IJONs/C
	8FR+sSz8nNFTibTTDfWoj2eCnkoCJxVmtibI42do1Q==
X-Received: by 2002:a05:693c:88d0:10b0:386:b894:f6dc with SMTP id 5a478bee46e88-386b894f8c8mr17926877eec.2.1795916911922;
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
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
Subject: [PATCH linux-next 19/33] dt-bindings: clock: mt6795: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:31 +0900
Message-ID: <20261129014745.3375923-20-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174832_631571_053321A1 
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt6795-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt6795-clk.h b/include/dt-bindings/clock/mediatek,mt6795-clk.h
index 9902906ac902..b35ae3c27d61 100644
--- a/include/dt-bindings/clock/mediatek,mt6795-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt6795-clk.h
@@ -135,7 +135,6 @@
 #define CLK_TOP_APLL2_DIV3		124
 #define CLK_TOP_APLL2_DIV4		125
 #define CLK_TOP_APLL2_DIV5		126
-#define CLK_TOP_NR_CLK			127
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_ARMCA53PLL		0
@@ -169,7 +168,6 @@
 #define CLK_INFRA_KP			13
 #define CLK_INFRA_CA53_C0_SEL		14
 #define CLK_INFRA_CA53_C1_SEL		15
-#define CLK_INFRA_NR_CLK		16
 
 /* PERI_SYS */
 #define CLK_PERI_NFI			0
@@ -206,14 +204,12 @@
 #define CLK_PERI_UART1_SEL		31
 #define CLK_PERI_UART2_SEL		32
 #define CLK_PERI_UART3_SEL		33
-#define CLK_PERI_NR_CLK			34
 
 /* MFG */
 #define CLK_MFG_BAXI			0
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MM_SYS */
 #define CLK_MM_SMI_COMMON		0
@@ -258,18 +254,15 @@
 #define CLK_MM_DSI1_DIGITAL		39
 #define CLK_MM_DPI_PIXEL		40
 #define CLK_MM_DPI_ENGINE		41
-#define CLK_MM_NR_CLK			42
 
 /* VDEC_SYS */
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_SYS */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
 #define CLK_VENC_JPGDEC			3
-#define CLK_VENC_NR_CLK			4
 
 #endif /* _DT_BINDINGS_CLK_MT6795_H */
-- 
2.56.0


