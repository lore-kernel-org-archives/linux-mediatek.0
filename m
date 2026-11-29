Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4C0606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0SK1p+rW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjLCDrun
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=; b=0SK1p+rWtLOZ1/
	LkGAOiAqTYg5siesX7mQ66xezC4IFYjsnfRBEbbdBZBZeiULbvNziQ/XZcsXsUYebURd6rneTFmaQ
	Mv6RLx91AuAtdXssiLwRY7RJImtxB5D9ruyHB18XFqAtwbOLVYRbERJypt1ebfMJDBB+6gNPhElZq
	LvlzL+xNvAi5xvR2fLnEHzVOVkp2VFDHZeKMqDI7bIoCRWKHklf6EZQE7Lxi/nocfraWzDONGqfKN
	EB6bIF0hkeTXHW/sB1WHTebafyWTaXE4PyWdh/auqv56mw4oqiMo7pI2SZhTJ+eEsR2E70HHKeH9I
	4cxLtKSt4pr1lOdOekzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3J-00000001Rt1-2uam;
	Sun, 29 Nov 2026 01:50:05 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1r-00000001QgP-0sHY
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:36 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-386c336eab8so5971470eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916915; x=1796521715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=TjLCDrunkiS7AfZbeuqzlTS2CDXaOsalp/KVKU3nLisB7xhA1F/lh9/AsW6aXgie1G
         RR6dtnPiiO4XGqi9Jxw83ITM8LqObTjpi/o14QMLNGTli3mdM5fdsi1zv/seCq41P/Vq
         oSnnBXHZ0/H100cCzo6/w/WuOlnYyk2MiE5lO8trgD9R352q7ERmt3FURzNLq/HuiPF+
         58E6z2iwtDK9aPhR/8YPU8KOxSg88sptNlZYZTeKQdEcxIwsXZ5j5YFhyNHvg1Leyvfc
         OQ57UPT+nigRf5UcR71APWjyilZwbpQn0g+wlCVfP8oGcM1LaGr/upeUrX0q3PytV2WY
         nW8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916915; x=1796521715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=bqdozkb4jrhrQh8Gk0I/11cr7CROj6nysbRSzCnFyKUN9ypdQkDjz0Qojr119mroPs
         Kqj3JX71r30g5AXy/vo9oDWi68xh1XhDRt3E42tRDqa8kH8pQxn7Ev4amy4BQekByMZ8
         r0xLz7spiEm05gi5Tut2uS0o5jHzbxD2kBbAt//PCTUu79manZKFq2WeBGKfM888AnNe
         vNmOTvcAPyQ1h2vy0rkxP9HAc6m7A2jz5Q89c+8V/E2AJdBg/oS2erQbtDx5hx2bjQkX
         tTYVP+6w0f0py3M1UvieWwY7lyvvFK7p2GntHqb0IYzVjMbJYsJxQC3ePd7ldBUls/G0
         9GHg==
X-Forwarded-Encrypted: i=1; AL+hErG0LOQznm3ZftWK5WLD8JB0sV2QtYYGpg0HBDcLoDhOJ3zNNagUEdm4FhPILsMlAPIOVfHd4c5Rb9J/BJ8obg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+LJOwOxft85OcbFqjl9qloELmn6Kq6NV+c1Xb9I9YBoeIyqeJD
	UTPZ/3952BPCsbGWjSRDv45bOYe8ZEMGe7hc5Izdespp7DtH/jJwFwqE
X-Gm-Gg: AZFdTZcmBYZ4hESifPzdplPfenBcMpAX5HuTiivN0VHhs8L25zfOVznuDzuDu57MTiR
	T41Y/5uIE+LH8EcZyb7ufjH0Dof7uDrOcDNjytvPO7+dj2mPku4FYnaQv9BdVR5IA3emYq3y/89
	zS/C9w3+NNV4wNPzxZ9Axf/nboaOS/SpxYoHDK1YBm/eaFK/XJoGXQhvgnDcqcCKTonkYfbfH+O
	Yz2U76dPg5E9pOijbajzGfl8FmYGAVapDuXKRd2sSdi3Dta1bEXTp8YC3XMJF8kCEZE2s3IEP4D
	jNlWZ0/9j5junH8OY4duB/SIv4QN8NUKpoL0PLwieReWMM5TXnc193xFas1IzJfjzk596Bba2yf
	AV8EsUwzuBBRDZqUFSuvsJqJA1onSP3oxxKIA1OM5PU6xZwJhKhUsee9t1ikfZxp6Q4ROIcoxK8
	gB+WJJ38Lwb9Aa01McSrr1tOdJeGXgIqi1oNz6AWFfZMipQInJZTpEXvrfSDC3/MwE6PixwaqLg
	edBcsXB78vXkDlCU8eykXFUc6f6u7vK28l+SalRVSUr9Rn8cJNuIRI7DfksIu/8l/QPkpZZpGnd
	RAKVGBswW+B/Z0SUHwMoWwLuDk9tTGyos3E97kDOtA==
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr19731186eec.26.1795916914657;
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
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
Subject: [PATCH linux-next 20/33] dt-bindings: clock: mt6797: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:32 +0900
Message-ID: <20261129014745.3375923-21-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174835_248648_883DE54F 
X-CRM114-Status: UNSURE (   7.63  )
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
- CLK_TOP_NR
- CLK_APMIXED_NR
- CLK_INFRA_NR
- CLK_IMG_NR
- CLK_MM_NR
- CLK_VDEC_NR
- CLK_VENC_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6797-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mt6797-clk.h b/include/dt-bindings/clock/mt6797-clk.h
index dc23ddb754b1..195456c132c0 100644
--- a/include/dt-bindings/clock/mt6797-clk.h
+++ b/include/dt-bindings/clock/mt6797-clk.h
@@ -102,7 +102,6 @@
 #define	CLK_TOP_MSDCPLL_D2			92
 #define	CLK_TOP_MSDCPLL_D4			93
 #define	CLK_TOP_MSDCPLL_D8			94
-#define	CLK_TOP_NR				95
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_MAINPLL			1
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_VDECPLL			8
 #define CLK_APMIXED_APLL1			9
 #define CLK_APMIXED_APLL2			10
-#define CLK_APMIXED_NR				11
 
 /* INFRA_SYS */
 #define	CLK_INFRA_PMIC_TMR			1
@@ -202,14 +200,12 @@
 #define	CLK_INFRA_DRAMC_B_CONF			82
 #define	CLK_INFRA_MFG_VCG			83
 #define	CLK_INFRA_13M				84
-#define	CLK_INFRA_NR				85
 
 /* IMG_SYS */
 #define	CLK_IMG_FDVT				1
 #define	CLK_IMG_DPE				2
 #define	CLK_IMG_DIP				3
 #define	CLK_IMG_LARB6				4
-#define	CLK_IMG_NR				5
 
 /* MM_SYS */
 #define	CLK_MM_SMI_COMMON			1
@@ -254,20 +250,17 @@
 #define	CLK_MM_FAKE_ENG2			40
 #define	CLK_MM_DSI0_INTERFACE_CLOCK		41
 #define	CLK_MM_DSI1_INTERFACE_CLOCK		42
-#define	CLK_MM_NR				43
 
 /* VDEC_SYS */
 #define	CLK_VDEC_CKEN_ENG			1
 #define	CLK_VDEC_ACTIVE				2
 #define	CLK_VDEC_CKEN				3
 #define	CLK_VDEC_LARB1_CKEN			4
-#define	CLK_VDEC_NR				5
 
 /* VENC_SYS */
 #define	CLK_VENC_0				1
 #define	CLK_VENC_1				2
 #define	CLK_VENC_2				3
 #define	CLK_VENC_3				4
-#define	CLK_VENC_NR				5
 
 #endif /* _DT_BINDINGS_CLK_MT6797_H */
-- 
2.56.0


