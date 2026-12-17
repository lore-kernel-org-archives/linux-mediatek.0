Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB350606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RaWtavpX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRvOtuWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gCE/ov9OBsO5Eg93o2sQ3Qpcn/fGO72rUzYTDbbLs60=; b=RaWtavpXccpSEz
	q7hAk0RscaoSoBuX4+iJstvDfjkWjoLIyGef+GLfbaHoXlUDR8nLkGS9/CGfaTcc4yKpQY10Kd8fQ
	oG+s3cib2FmCF8rlxqiTRpTBRWOMxKRyiMVrbvAB3IU1xCkdX9fxHK2kMUCW1TN0SJpyWFaPJAJEO
	o/8ErWO6jUDmfKgw5uCIeOJtqJ0FQaxUXCVFbvhYMJq/f3B81XD2Ob/19ByYKX2lXk2gVaMEeK2Ui
	28kD21u765/2Lx7DFw+aSs5cnl1YVv6uuezr9BMZGBETz9Yu+VMlqjwgb/6M649Xeljw2pONueJtn
	1YDwqY04xnGE/GI+DDIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9q-0000000GpOa-28FW;
	Thu, 17 Dec 2026 13:04:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9p-0000000GpNu-18n8;
	Thu, 17 Dec 2026 13:04:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9234436C4;
	Thu, 17 Dec 2026 13:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1875E1F0156A;
	Thu, 17 Dec 2026 13:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512668;
	bh=gCE/ov9OBsO5Eg93o2sQ3Qpcn/fGO72rUzYTDbbLs60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRvOtuWb0EiFbM4H4rT9VetmoxGJjz867j5S13QRWVL3l0q0OYN7REYE9uqiEwolr
	 SKnZ2FoKfbAtb8n4je5zHLXYE+E5oK+YrEpOqo1EnHOgYELNUUSChXTm+9cDJG4Bgz
	 m3p+5WfGddBqDEs5U4s2fe1J+ZdJCId5oVPhwZPVtIpJHZWqUhcC6IT6UNOexUGjWg
	 zdyU2Co/Aop5NOLkq7udrco88lIORnjrNINTIQq5BoUbld5nvsKLfUJoJ0wIX/H8BB
	 uel+NkQE433mvFDNC5YwMTmCaXhf89sYLYEP5UrdlDA693uPScykPI13JlJ8Jogke/
	 wfc95zX7a182g==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hang Nan <2122295973@qq.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 2/2] power: supply: mt6370-charger: read the online state without epc_sem
Date: Thu, 17 Dec 2026 08:04:25 -0500
Message-ID: <20261217130425.2741745-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130425.2741745-1-sashal@kernel.org>
References: <20261217130425.2741745-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading the status of the MT6370 charger while the charger driver is
being unbound or unloaded can hang both the reader and the task doing
the unbind or unload. The status attribute is world readable, and the
core also reads it for every uevent of the supply.

power_supply_get_property() holds the supply's epc_sem for read while
it calls mt6370_chg_get_property(). For POWER_SUPPLY_PROP_STATUS,
mt6370_chg_get_status() then reads the online state through
power_supply_get_property() on the same supply, which takes epc_sem for
read again. If power_supply_unregister() has queued for the write side
in between, the second down_read() waits behind the writer, and the
writer waits for the first reader: both tasks hang. With lockdep
enabled, the first such read prints "possible recursive locking
detected".

Get the online state from mt6370_chg_get_online(), as the ONLINE
property itself does.

Found while reading the code around a lockdep report from slockdep.

Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregister")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/mt6370-charger.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/mt6370-charger.c b/drivers/power/supply/mt6370-charger.c
index ceb246b8bf34e..569fbb3668751 100644
--- a/drivers/power/supply/mt6370-charger.c
+++ b/drivers/power/supply/mt6370-charger.c
@@ -439,8 +439,7 @@ static int mt6370_chg_get_status(struct mt6370_priv *priv,
 	unsigned int chg_stat;
 	union power_supply_propval online;
 
-	ret = power_supply_get_property(priv->psy, POWER_SUPPLY_PROP_ONLINE,
-					&online);
+	ret = mt6370_chg_get_online(priv, &online);
 	if (ret) {
 		dev_err(priv->dev, "Failed to get online status\n");
 		return ret;
-- 
2.53.0


