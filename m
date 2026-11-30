Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94904606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 13:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XP0EqI2g;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FvMyezb+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M5otlbrEGD1UwPXdHe4rYoxVko/U6k007h600jT+LM0=; b=XP0EqI2gqJyKbIzD2MyFCDNF6h
	F1UVgSEP1XLmJwt2VTKs8GyBK/mOwA6VeOQ7MPQkq+YP9kTI1BaZGuPSksK0cu2alCyCg5y2Oqo79
	eWzrhdxNBIFeykT3IQryIL86YC5CuFN/K2E5f71YRr7zU45ZtQymqzmayK3usHVxWDt5wrXiAgSfJ
	ukN9yf/+deRVaICMpGcraYcXxAFC5BweyZKCUmoMl1p/BNXSX6rkKv8wQI4Qd/hPThlECTVQSR/Zb
	EegSVRW/GOzRwWrSnH8oMD+AZKTVUmZsOEKfZdEghtujXEi+WhyHbvxsCZ4kxZ8z7ShR9kszYm4Sv
	EcfAGGhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Xr-00000004jSr-1NY1;
	Mon, 30 Nov 2026 13:35:51 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Xn-00000004jRd-3YmS;
	Mon, 30 Nov 2026 13:35:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M5
	otlbrEGD1UwPXdHe4rYoxVko/U6k007h600jT+LM0=; b=FvMyezb+gSUUpozNkK
	GA37h/pis5MbK8bCJKHaDUQ8zynWik9Wh8b1sXHaLIwpThXvdifRJvCDqIrbXrZd
	XOXYkScfqbWLPSedajFkszH0hL46LupOzg3InP6DYmyvE6RV1LZZU0ROtaPrl9tR
	6PNjU1YJTndAB26b9AfxuDQyw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3HzCFew1rAINuMA--.55562S2;
	Mon, 30 Nov 2026 21:35:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: chunfeng.yun@mediatek.com
Cc: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	chunkuang.hu@kernel.org,
	p.zabel@pengutronix.de,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-phy@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:34:59 +0800
Message-ID: <20261130133459.85739-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3HzCFew1rAINuMA--.55562S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7JF1rJF13AFyDXryfZr4ktFb_yoW8Jr4DpF
	Z3Ka48AryIqrWUJr4UAa4UCFy5Cwn3XrW3tF12gws09a45A34S9ay0yay2yayjyrs5C3ya
	qasYga97JF4DAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gYe5msNe4Z1+gAA3E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_053548_311410_02A2139A 
X-CRM114-Status: UNSURE (   6.41  )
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

The device-tree probe path creates its own register map with
devm_regmap_init_mmio(), but PHY_MTK_DP does not select REGMAP_MMIO.
The legacy platform-data path receives a regmap from its parent, but
that runtime alternative does not remove the MMIO initialization
reference from the driver object.

Select REGMAP_MMIO so the PHY driver has the backend required by its
device-tree probe path without relying on another driver to enable
it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 5cba2e8177fa ("phy: phy-mtk-dp: Allow probing with devicetree match")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/mediatek/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/mediatek/Kconfig b/drivers/phy/mediatek/Kconfig
index 9beffd1..7cfc732 100644
--- a/drivers/phy/mediatek/Kconfig
+++ b/drivers/phy/mediatek/Kconfig
@@ -108,5 +108,6 @@ config PHY_MTK_DP
 	depends on ARCH_MEDIATEK || COMPILE_TEST
 	depends on OF
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Support DisplayPort PHY for MediaTek SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


