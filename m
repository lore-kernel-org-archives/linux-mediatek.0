Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CF2606A331
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TzQ7/3nC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idOAJRv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wol7hVLGw4p7K63jnn9Sk2MLT+gF5fjbWS20nlHS3Tg=; b=TzQ7/3nCz5s70fdELwgyQKmMGy
	P4OsZvLGQ94vDsIw908I3cbJsLB/ons6W05MoWQ1btRKpncmzu0L0FAZCtHXHUkMBrr+kuqOPar0c
	8rQex6woqB3Ukr+PoqhIFvBqCoWLz1vMGZh5fxBZF66iprjFVrD1S0d65IzioXDl+ks1TcZaRUwLr
	pUjEQM9kHdiNWbAFpKxEHf1+oPgtYf4LbsRJjn56qbGO6hiKpzL+YH2xQNtWI60ZNfR80Lh73uG3q
	5wSvzGjUjZ0nHnGDy2zTwz1Je+JDOkiYMigpJMry0Ax8H5Ld3ikt4q+j7Va6qZyUfop0k6dtaAtkx
	KpDVqeEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9q-0000000GpOQ-1OSH;
	Thu, 17 Dec 2026 13:04:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9o-0000000GpNc-3fFp;
	Thu, 17 Dec 2026 13:04:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F11262562;
	Thu, 17 Dec 2026 13:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EC191F01568;
	Thu, 17 Dec 2026 13:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512667;
	bh=wol7hVLGw4p7K63jnn9Sk2MLT+gF5fjbWS20nlHS3Tg=;
	h=From:To:Cc:Subject:Date;
	b=idOAJRv7iskZIE4JCQVipGOBT0zLbM8gjwXactKgSBFUeAt5PeBfMCVYUv/HYegVU
	 5grGjcqA4oZnVgDQw7Z/HQKxR2nbzVHuAU3drazHCbMysZSmJnCWLS46ydgIv/d41v
	 9loz/ZBoKTWbGtgt+4BT3r6YBgW7ZmKr7Df5qG9tw3/jjFbbPeEwsc9MKHYBwXlhtg
	 xIbnVOKEVeF4vwJOX4PlbZORncysdkuU+CnlsQKtAHl+9gVAR5ZUja1nAXvKiXEm3w
	 B9cgMvKGbRdI4yJGhY+cJuoHHxFYvUgR0AxJ3jNSTwvJqYg4arH6DN6eioukEqgeNa
	 8zodB09UGfqgw==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hang Nan <2122295973@qq.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] power: supply: cpcap-battery: read the battery status without epc_sem
Date: Thu, 17 Dec 2026 08:04:24 -0500
Message-ID: <20261217130425.2741745-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

On Droid 4 and other Mapphone devices, a charger event that races with
an unbind or module unload of cpcap-battery hangs both the charger work
and the task doing the unbind or unload.

cpcap-charger lists the battery as its supplicant, so each
power_supply_changed() on the charger runs
cpcap_battery_external_power_changed() with the battery's epc_sem held
for read. The callback then reads the battery status through
power_supply_get_property(), which takes the same epc_sem for read
again. If power_supply_unregister() has queued for the write side in
between, the second down_read() waits behind the writer, and the
writer waits for the first reader: both tasks hang. With lockdep
enabled, the first charger event prints "possible recursive locking
detected".

Read the status with power_supply_get_property_direct(), which is meant
for a supply reading its own properties from a callback.

Found with slockdep.

Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregister")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/cpcap-battery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/cpcap-battery.c
index da214b37aa543..2d9b30cf5285a 100644
--- a/drivers/power/supply/cpcap-battery.c
+++ b/drivers/power/supply/cpcap-battery.c
@@ -637,7 +637,7 @@ static void cpcap_battery_external_power_changed(struct power_supply *psy)
 {
 	union power_supply_propval prop;
 
-	power_supply_get_property(psy, POWER_SUPPLY_PROP_STATUS, &prop);
+	power_supply_get_property_direct(psy, POWER_SUPPLY_PROP_STATUS, &prop);
 }
 
 static enum power_supply_property cpcap_battery_props[] = {
-- 
2.53.0


