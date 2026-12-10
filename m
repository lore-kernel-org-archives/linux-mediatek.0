Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56031606A33E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WR3rDo5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8E+1tarePwCL9UgRnYAH9yzOlcc9fiGoyt4LNdxpozc=; b=3WR3rDo5E0nwSb+NVCVodDm04/
	PYVuJaDm30JiUMnyYSCeSHEkD8wMz/XXa7DThy1DJrtVqlyhMFl3WIwwfAWLftaLttQMaNqP/SXH7
	fjPKApMBQoULVsme50RRWT3iKm0OjPkuSSj3jgJ+s6JE9SYKSkB87pmnLVX0YvV/OZNXbVWN9j72G
	E1EHQMYGk5H770KJW5MikQSfFvUOZVu7HShMbQ++q5CDnQ7tHbB7s8xGxg17sd9RYJkCtfBuG7OiE
	s/vVmFO30hB1GelF19I3VdRrfPkrQ8uFPtgTldlFt7U8zfS2Wh+RHO5q+5p4NWYubwje2d8YwE8EN
	1fxufNkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbawj-0000000ERlc-3s4B;
	Thu, 10 Dec 2026 10:00:17 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbawf-0000000ERl8-0KVL;
	Thu, 10 Dec 2026 10:00:17 +0000
Received: from Vostro-3710.lan (unknown [IPV6:240e:3bc:2e87:7d50:d6f3:9330:c5d5:9c1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707265bec;
	Thu, 10 Dec 2026 18:00:05 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: SkyLake Huang <SkyLake.Huang@mediatek.com>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Qingfang Deng <dqfext@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Date: Thu, 10 Dec 2026 18:00:00 +0800
Message-Id: <20261210100000.332060-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25f6552c603a2kunm8c84bf597ba09
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGENCVklJTxhOQ01JSU9MSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUgZGEFJHkNMQUwfTktBH00dSEFCSEhLQRhOH05BQh
	hKWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0NMVUpLS1VLWQY+
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020013_318767_1F7B3EBF 
X-CRM114-Status: UNSURE (   8.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some devices do not connect the LED to the PHY, therefore the
LED's pinctrl does not exist. Ignore error logs in such cases.

Fixes: 26948c243041 ("net: phy: mediatek: add driver for built-in 2.5G ethernet PHY on MT7988")
Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
 drivers/net/phy/mediatek/mtk-2p5ge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/mediatek/mtk-2p5ge.c b/drivers/net/phy/mediatek/mtk-2p5ge.c
index d1fb94406857..75f854a2ac81 100644
--- a/drivers/net/phy/mediatek/mtk-2p5ge.c
+++ b/drivers/net/phy/mediatek/mtk-2p5ge.c
@@ -362,7 +362,7 @@ static int mt798x_2p5ge_phy_probe(struct phy_device *phydev)
 
 	/* Switch pinctrl after setting polarity to avoid bogus blinking */
 	pinctrl = devm_pinctrl_get_select(&phydev->mdio.dev, "i2p5gbe-led");
-	if (IS_ERR(pinctrl))
+	if (IS_ERR(pinctrl) && PTR_ERR(pinctrl) != -ENODEV)
 		dev_err(&phydev->mdio.dev, "Fail to set LED pins!\n");
 
 	priv = devm_kzalloc_obj(&phydev->mdio.dev, struct mtk_socphy_priv);
-- 
2.34.1


