Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9459606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ji8i2rCy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5wJOUNy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=; b=ji8i2rCy8UNGtB
	8vDmmNyZET62R6EcWvKTBy+Jlh88Y+aZHaXn6HabmIXsRhFEnTR1Nk9/VXcO2fG01eEdxiGUkgo2q
	wuZACUl0L2EhdJbhyqIFONQjePNx0fjL5sZNKzrDr7iMohKJ0YBCufSYALJTLeZbRFAajPXijoR23
	e+QpW1Ht214DPGLtMV/wP/DQTkaASkWTQu2KW/HrhRsP7vnuV8V6wXndWWWXRjBROU2EiFk4AC3IY
	LA5K+RCPpIg/a03vLneMw8rOTY0IFm5/KlYktRkRWpYUx/9dSfo7dNxsxN7Bqa5PnLcxXIUqHY9vE
	Evevb5gIGAzFniOtruug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3V-00000001S2s-1nIy;
	Sun, 29 Nov 2026 01:50:17 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1u-00000001QiU-0cxq
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:39 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-385c497bf94so10914595eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916917; x=1796521717; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=A5wJOUNyYpmH7TM0U0zDmNwvpfFZP6VlZ1/AIm5kdh6ciDCwrZY/QQ/s7uh+6Qf6/r
         kwJlZR4GqdItWP2gKOxQluNq2mIp7gI5yrIlSsgv0d/JwiVZdW08SuOc38QfeXYjAGik
         GaJnXyh0L3rzepPROXACAMj5z08yUpw7lfM7WD85JGxBdXkaqfA5AJ0nl7VQsnohaywM
         2dTkcv6PE/9wR9Srh+WgY5WS1oSnc4X+DLnMVuPo5QMY++fk9tBuodVYOlJKmBtbbaIr
         85xL0ltKvnfW1FzJggngOni0hxG/FJAZ5DU9ccjE4CobeHzG+L8TLh04y2OmpEnvOOOE
         Df4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916917; x=1796521717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=DkbaCPGxtix7MgOUtjALWxj9OIx83abCctyZqkcxLhBDuR4a4OTNL7LIlw7Bntwwhq
         nFN+bYPp4BFYv1/E1GsE0JEXJd82uDqZu0RERj6C68k7iQ2K1ZfOFMuvVluTVnJb4rtz
         Zup7Ue7GevC77IeShMKiLgqkoA9KKSLTmdsRG7GO8OK6MhPWFmKkfwF8+kEA9e3vmPhJ
         IBb5edf6zTvxvznPnFm/0J0NSQVex8q8Z1e11DP6ynMGkgUh/2AWK8EJGZhKX3TrTtc4
         135FDcOUzhwXL6P93Adpsh2PHnsi6Tb7jdZuptCrrAksJaowsq8rEU0+PBsQnen4igsS
         BZbg==
X-Forwarded-Encrypted: i=1; AL+hErGjkH3lxTRS2xWHaXvtI+u8j5UOrrnnI/nP+/7t5TyRTCGkZYBYj1OQdk3hlETYyEaqR/05oU4Pac/QmafAqw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9BH0AyWbF0i/Vje6E3Cy7jeNWrLmIWaY8ChoKoA2ujdoSj1Tg7
	MrhJT4sNqkgLE8/aznNeNRgQZc1gFdATWYk1mj8JVGiWnc+IPD800g+6
X-Gm-Gg: AZFdTZcmddJnjM1YP/vbl45rZ0/CCgZzkXey9kj+XpdbEUtIcMG2HKLcADXzS3TLDjB
	axcoMRoCDOW25UqOWdUgB94CFnbGHaDPlyvuFUcfY9J3ix+iFTyO2xRypJaoIRVOLeuDD3i+4jz
	7M81/n216/g3h6iKOkgDjr7MmCFmxYCWodDtR31XNyBQfk5NBrulMkmZ7QSWLaah92Egnmt7pAw
	yPgHxIJoZxlRCCPLcgLyBnCR7THyipTTpsptd3wATGKxh2Ydqrc7w3OHcu6o31dETHvNshn95/+
	MzoR7SlvPCGM8Cv6D2vcRvP1D4Wa4gbSqad473gxDspXqLtyJLTklhxH/m/P8pBuoTBVnrAVReK
	mtaU4q6aBc2PhsXnLqUcVgohL40d8VhLnr1DmcmA7/TrMDjNVOeF9cqopdX64gPg2V/Qr9qMRKv
	+9QkwbiAMWvt8tH/HhylPpkZVBJaIkaNzdUkrwe3x2zYy/VZE6Wp7pCgAW0KTL4J/hkQshVO+uV
	19rcIt75yDhT0IcOVNF/6I1ypaH836YW1bwmjRTo6ePWFu/VHFtNk2OvPyNj8RQJJrWJxQV8eM3
	vv20NdMcVVlWpAIlWhdgs/7qP6GZa2WgQSp1XK5t1Q==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr40449982eec.1.1795916917428;
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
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
Subject: [PATCH linux-next 21/33] dt-bindings: clock: mt7622: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:33 +0900
Message-ID: <20261129014745.3375923-22-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174838_213179_0CFDCE49 
X-CRM114-Status: UNSURE (   8.01  )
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
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK
- CLK_ETH_NR_CLK
- CLK_SGMII_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7622-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt7622-clk.h b/include/dt-bindings/clock/mt7622-clk.h
index a173eb132892..4756cb752a09 100644
--- a/include/dt-bindings/clock/mt7622-clk.h
+++ b/include/dt-bindings/clock/mt7622-clk.h
@@ -118,7 +118,6 @@
 #define CLK_TOP_I2S3_MCK_DIV_PD		106
 #define CLK_TOP_A1SYS_HP_DIV_PD		107
 #define CLK_TOP_A2SYS_HP_DIV_PD		108
-#define CLK_TOP_NR_CLK			109
 
 /* INFRACFG */
 
@@ -129,7 +128,6 @@
 #define CLK_INFRA_APXGPT_PD		4
 #define CLK_INFRA_PMIC_PD		5
 #define CLK_INFRA_TRNG			6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -163,7 +161,6 @@
 #define CLK_PERI_NFIECC_PD		27
 #define CLK_PERI_FLASH_PD		28
 #define CLK_PERI_IRTX_PD		29
-#define CLK_PERI_NR_CLK			30
 
 /* APMIXEDSYS */
 
@@ -177,7 +174,6 @@
 #define CLK_APMIXED_TRGPLL		7
 #define CLK_APMIXED_SGMIPLL		8
 #define CLK_APMIXED_MAIN_CORE_EN	9
-#define CLK_APMIXED_NR_CLK		10
 
 /* AUDIOSYS */
 
@@ -238,7 +234,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 
@@ -259,7 +254,6 @@
 #define CLK_SATA_ASIC_EN		14
 #define CLK_SATA_RBC_EN			15
 #define CLK_SATA_PM_EN			16
-#define CLK_PCIE_NR_CLK			17
 
 /* ETHSYS */
 
@@ -268,7 +262,6 @@
 #define CLK_ETH_GP2_EN			2
 #define CLK_ETH_GP1_EN			3
 #define CLK_ETH_GP0_EN			4
-#define CLK_ETH_NR_CLK			5
 
 /* SGMIISYS */
 
@@ -276,7 +269,6 @@
 #define CLK_SGMII_RX250M_EN		1
 #define CLK_SGMII_CDR_REF		2
 #define CLK_SGMII_CDR_FB		3
-#define CLK_SGMII_NR_CLK		4
 
 #endif /* _DT_BINDINGS_CLK_MT7622_H */
 
-- 
2.56.0


