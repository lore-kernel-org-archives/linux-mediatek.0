Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B90260A2614
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 13:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aa8wSiiS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRQSdcgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=aa8wSiiSp4PLHU
	vISsRAetUYrOjD20OAmCryj7vWwP3pOK4ppvHrFPUGJRkT5HTNXu0pRfzXqNow+4BiHNQ0YAyQ/0o
	9aeQmIiGvi0hZtE81lDh2uENbq3ZP/H9ue3JkddS34g6Wf0/tHId689OXzPCVxSKphyxibShutSZQ
	x1gHG+OWcST3NeeqzWoSlpwASfnvPKg+ZgDjpU5D3vaeW4HUXUwlzamhI1OjeTNYXo+3u7GF6KI2P
	GoC12B+fR5+/ahUTv7ykX/z4hNCHxVr2Jygp/hycp57L5H55QeZQneO2QDJNjZWNoPPPQPAF5M1/t
	+AGbh9ZtHf3NqjOj4SsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOA5-00000008Ik2-33oC;
	Tue, 01 Dec 2026 13:44:49 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOA1-00000008Ibj-3YDD
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 13:44:47 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5249751f8f.2
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132684; x=1796737484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=DRQSdcgVa+RKyzDD0Hrchk+XFI7+pYRg2vFqP0+gnzw7VJF9JPX2JssLpKeObFkQU2
         SxpjgROSYAyXE+N0pIArUetGcLcQ7zWK04ygRqofSQQqMU/8KEaEF2pH/D/1QDjc0Ig3
         SwFyjc6qkqzvb9k4DBoasPOwheLULguQR6yeQW4jBCIOUh0yoKYjtvfjAsgoX3naCq61
         jgm4jIukuDW9b4BqW+kmBWXqTtsKwwaPjAH/cV/GiAwiT5yzvdmZ8zWZx42fmHzw696e
         Cbj2v1kcKqyAAOb+gx2OvLTdLqzJOhF1hVxuEN2BZro9ETMMHYDR62D1590zvp/BfDuS
         BI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132684; x=1796737484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=X38dz5FI4BHYahxRlmZoFeXEUB4SSlVF343DthLwVH3/xgWyeeGTn+GkmPkHB8FVoI
         /rTVHsB5AUNn2+qUXr5Kv46Jpq9gTJWQxRya/kf2x7LxhEsPMJkCbaPab76l1DI8U6PX
         SRCj6K+dgtk4NQMrklwHaLP6bDb3fZ1PilYC4MXf+Pf3rvQbQhUSfmsJFd0JSU5Ddc+J
         KpbTTG6U+l9th32bS4YFR+fbaIveoChi9weF9IxBTYwUmjPniD6YBRsmMaV8CgNOComk
         DR3huSdRgU6jJMB7qGeXTpMBgWVK//CMxC9ZZkz/mmvaoJRmbqmxK07d3THqZQcmMWzT
         +5Pg==
X-Forwarded-Encrypted: i=1; AL+hErER6KSD0fL8BfGe7X4GvsJoK0SFzM5uiy3tIrLMEcl6a1Hti7rFXqGtz7/RjGUPIKESIhkM1jLkU3st62vvSg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+YrsfcNi98vQL+4o5hcEx4cHKD69IgNeutGnhfhxe69CkHoAZI
	fE8R+LYuJVAoCZXI75lqQ0xWyuiP/XpLSB6QWRvun+2Z7lBkoS12903c
X-Gm-Gg: AZFdTZe05Mrj1KETK5eIdgBgWiZum7EnsotKeZPBRHzavz737m0AConoUTSjBHljKed
	ePU5r0jk5psEtSsAT2W7FmZ076A1f9r01oBr2EwJbF9BaeXCN3aSmKk8GW6Ck3TuhfbObI06YFv
	19/ha+7XdjJEFwY0S7iCqsNBDmdlRWEi1DIj8A4TjeO/Vsb+di69gilkDD4BZO0tpYDC+3wl1tI
	ULmOAmakHl+Z+et4IxPkHvuCN8gvqpGP28cm9J7Nm8WPTNkVloGbUByYdrhiOmgDYFO60aGLcu0
	ILTezxMUrv9GUAEv0ZTr1VFuj0v+AVFmvTTda9xJDo7jbG2FJmko0WqAHNFXmpbOeoP9cjBUKQI
	ONfZwUS64Y6azleZZHLNPBFm75XtKyfTGk6s/LEq8r8qBnNTh3YwcbvuorbESEhtsxL6bWu7uPg
	GdAdlNmUdJ/roG1NG+8wxBxk+ZSyE3jdoemtEA+KjbnMqEapYAR0z/bMhuy/bCXGBiLTfBHVwKY
	cOZenV3VE/rLsFoyk99usHBcRlKyaIpL35tONr870e+qx1ubnuawPDU0ATSBtmfxGuEefqC37xE
	lM2dyhEo8UcdaW2nram/4t+n1f0lGoDnQv+fkZ0yD8kkerbLclZTrK18bEcx39LUOQzz+ZHLbXI
	Ccdo0k50a3vA5LnrTkwQ=
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr53710871f8f.41.1796132683807;
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70195987f8f.4.2026.12.01.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v6 4/6] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Tue,  1 Dec 2026 14:42:05 +0100
Message-ID: <20261201134415.137116-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201134415.137116-1-ansuelsmth@gmail.com>
References: <20261201134415.137116-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_054445_932757_672B5F81 
X-CRM114-Status: GOOD (  10.76  )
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

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0


