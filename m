Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706C7606A324
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 19:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pc9ZX7ED;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=amxVgq9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cPRPZ0t1pSypTUsSdsCNumZannb4eqp56UqEute52nw=; b=pc9ZX7EDxwU3x3
	hkz8sEa3zt8ILzZ15tEtv7dY952foNz3afF+toA+bE7tk3yaQ9s6b9vhgm8XIixpwZ7e+jmqnSn27
	0cGAYvCrORdwsWUdXhLVMZRgvI+T45gWGfS44nNdkoqAxZNUccj93RnR3+UbTuuc9/64R8u+0nBpB
	PPq42unEoBB0mf43QxwUfyLE0S/4j2Ur2y7/z/RcUqGTnZqQbRd85llcdqI8QfO1ccWXLe0zD+fzU
	9XCSr/KAjpQp61fxfHFLc9X/tsi4GPS0G4D6jV3/lgyMKmI6bVRHeHstRlBVqnrOXxAU5MsIVQ2XR
	uzZN7tQs8/Z/77fePUkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJX-000000019JH-07dp;
	Sat, 28 Nov 2026 19:42:27 +0000
Received: from out-104.mta1.migadu.com ([2001:41d0:203:375::68] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJQ-000000019Gi-3Phf
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 19:42:22 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qfk4juzHEwE7YVbEhBKsJ+IV9Ovvv8CfuOORRV+XpGc=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795894938; v=1; x=1796499738;
 b=amxVgq9uat7pQ22rkgJLxXHIKvMBql//6ABW3XO2u3njLZVAXXzLZRSvpp23DgHUKuItgFRd
 4H6Fj1paepGbDNGsyd3TOqtuaFXvmI4foKz+t7vF+SeAyxBIQZ4f/LbtrcMxrtMoGnoNkIaUnQI
 NVz0LW+oP95atfKCkbhDhL1NpKR9rJQsae/Y0elcr1k06OCfGDiKNriLS+C+m0jFDDxJOeSK7XK
 uFKCGHxhjmRo8CxlQF+oYpF0UhwKZXIcSJuk7npZ62FNstHwjECIpA2NAvcDtzcexDmaxgNf09g
 vU8pIk0zGfgnrA4ysv7ixCOIO4dPI1yvLl9haUyMSAXuA==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id bdd9a5bd1e1e6bc3;
	Sat, 28 Nov 2026 19:42:18 +0000
X-Mizu-Trace-ID: bdd9a5bd1e1e6bc3
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Aaron Beckendorf <albecken@mtu.edu>,
	martin@rfdeck.de,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-next 3/4] wifi: mt76: connac: send an injected unicast frame at its injected rate
Date: Sat, 28 Nov 2026 12:41:55 -0700
Message-ID: <20261128194156.112602-4-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_114221_002677_E5C23DC3 
X-CRM114-Status: UNSURE (   7.50  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An injected unicast data frame never takes the fixed rate path, so the
rate it asks for is ignored: no receiver hears it on 5 GHz, and on
2.4 GHz it goes out at 1 Mbit/s. A management or multicast frame with
the same request is sent as asked.

Take the fixed rate path for an injected frame that carries a rate, as
mt7615 does.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
index 0be7efef02e1..0a272ee879e3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -456,7 +456,9 @@ mt76_connac2_mac_write_txwi_80211(struct mt76_dev *dev, __le32 *txwi,
 	}
 
 	if (!ieee80211_is_data(fc) || multicast ||
-	    info->flags & IEEE80211_TX_CTL_USE_MINRATE)
+	    info->flags & IEEE80211_TX_CTL_USE_MINRATE ||
+	    (info->flags & IEEE80211_TX_CTL_INJECTED &&
+	     info->control.rates[0].idx >= 0))
 		val |= MT_TXD2_FIX_RATE;
 
 	if (ieee80211_has_morefrags(fc) && ieee80211_is_first_frag(sc))
-- 
2.56.1


