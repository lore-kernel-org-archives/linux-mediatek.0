Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E7C606A330
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 13:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UO8c9ic;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BvukanQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NLAUSBn7u3ll/ZXknMk683esG2rIeeTEBdnVOi+Tmxk=; b=3UO8c9iclgoIK/0UTkpUZqsyEv
	1GMu5VCHLyAKoi7/Vbl8+lt4YJUXTtobBVCKkiCweSQYPbEGldmjcqlRu8y1674ON5yinPhsiIdlc
	50e3j+hbKOMmxEtYNBqiOK8VZ8bRAR3aBb8e0dUOCqWM7/yo7PPRS8ALdF0Y7yvfAphsxnWcYsyLs
	Bos/SCcCc13wlPWXPJmm4Oqn2vnV3XY39cD9uKQujtKlDprbRnAV6l2mwXD9vcXdi+cHM8jP9ejfw
	TCF4aptDNSRf5+Til0/D+2cf46TN5QovvR223eosHa57i2fjNPCXnuyYk6Txwp3PS7ZUeSm98fHkn
	ckHaCXjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY14v-00000004cgm-2hu2;
	Mon, 30 Nov 2026 13:05:57 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY14p-00000004ccQ-3tkJ;
	Mon, 30 Nov 2026 13:05:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NL
	AUSBn7u3ll/ZXknMk683esG2rIeeTEBdnVOi+Tmxk=; b=BvukanQXeoSrPEbNoq
	nk6zZxMVtkTW1HDNz0wf/vutvuP4jngbphfFK4aXf3Ld2YNPgC5oBthLjiWKtT/Y
	/ngSfdDU5yQrWKXbSDds/cYEGijwbPN4417XDI/VsZMZWoGPAx52tunIPuEtPdti
	bpV8nxLVFmEAkQyOAayz7xUNY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3HyB9dA1roMAkIg--.35938S2;
	Mon, 30 Nov 2026 21:05:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	hppiscas@163.com
Subject: [PATCH] drm/mediatek: dp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:04:59 +0800
Message-ID: <20261130130459.78998-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgD3HyB9dA1roMAkIg--.35938S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DJr13uF4xGF4kXrW5Jrb_yoW8Jr13pr
	Z7K34UAFWxJ3yYqF4UAFy8uFWrC3Z2gFW7Gr12qwsxWa45CFyakasYvay7KryUArs7Cry7
	t34kK347tFWUZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h5aI2sNdH46mwAA3E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050553_241008_E721DF2A 
X-CRM114-Status: UNSURE (   7.82  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_dp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but DRM_MEDIATEK_DP does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/mediatek/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/Kconfig b/drivers/gpu/drm/mediatek/Kconfig
index ad8c8b8..31f2aad 100644
--- a/drivers/gpu/drm/mediatek/Kconfig
+++ b/drivers/gpu/drm/mediatek/Kconfig
@@ -27,6 +27,7 @@ config DRM_MEDIATEK_DP
 	select DRM_DISPLAY_HELPER
 	select DRM_DISPLAY_DP_HELPER
 	select DRM_DISPLAY_DP_AUX_BUS
+	select REGMAP_MMIO
 	help
 	  DRM/KMS Display Port driver for MediaTek SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


