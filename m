Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AD7606A31C
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 19:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0zPelKq;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=EjAeTiQB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yc4aQU4Z2umIOixBjzcc/grxTT2lvTaAOsI8iPuYlZs=; b=G0zPelKqLVrK9n
	bSEKbKPEp9vf/pl4O/cqIkAmdhVpSkZimzfemquI46It3pAUmujxMlcDaLuNwMCbuGGAQ4X6reBo2
	cn25JwRfHw57oPUlKhRIUSKQqfGMOf46Ykmui9nUQM9F68bwyM5m1gh/Mu1xg+4xkEa/XnbqdpJHL
	v/BmEbCAJexQKNqP9kgDZu+u7UeprKgjcr0VW2rhcVcyyQRaNVv+ZpHcO5jZhypSmt/21AXkLDYkk
	FnqaCq28Vuen06jzo45zOKTIQYo+S48aww/FFLLFljgXHHwtCcMqVdOhPsRLWjib0+8R/1eOIxGr/
	UV5qforiF1Mn3ZV7OS4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJW-000000019J7-45uf;
	Sat, 28 Nov 2026 19:42:26 +0000
Received: from out-103.mta1.migadu.com ([2001:41d0:203:375::67] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJO-000000019GB-2xIf
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 19:42:20 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=wT6c+fm13r/1iGTmDcWgCwjizK8UPHsnrodf/FcuW78=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795894936; v=1; x=1796499736;
 b=EjAeTiQBwqfn7QxvPEVJlhKsfC++8wHIySNgVPo/j+9fF3xvilqVC6F67DHflOO/jAZcdG06
 04x+6Lx+QTR6QBYv58XGTHcaABo3PHDx7dc+jg6PIywFvxcwnLt4C9QoIotrNNDpT3G56OmeFJG
 Fg0QuZWtjHo6FnuREWdDWIddJzMBOyIx0aiExl3rf7+UGvy8tPrs+OmUp/CjvDgX8Z/79Ea0cfD
 ExynBjpITwW2wydwoJQY66Pey4uoXWAUBJ8YqzPs8rT03OWVz3HEUA76f5w+oM1An94ZA5wXMaF
 GIZQxotrRDrEoVnzLi8s+yHj8Ndpd7bA1HDEpREJyvI/Q==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5a819c9e664db38a;
	Sat, 28 Nov 2026 19:42:16 +0000
X-Mizu-Trace-ID: 5a819c9e664db38a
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
Subject: [PATCH mt76-next 2/4] wifi: mt76: connac: honour injected short GI, LDPC and STBC
Date: Sat, 28 Nov 2026 12:41:54 -0700
Message-ID: <20261128194156.112602-3-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_114218_996509_4641D271 
X-CRM114-Status: UNSURE (   8.51  )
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

The short guard interval, LDPC and STBC asked for in radiotap are
dropped on connac2, so an injected HT or VHT frame always goes out
without them, unlike on mt7615.

Honour them for an injected HT or VHT rate. STBC spreads one stream
over two chains, so it needs a second chain, and the rate then counts
two streams on air, which is how the tx status decode already reads it.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 .../wireless/mediatek/mt76/mt76_connac_mac.c  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
index 3d0596868f0d..0be7efef02e1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -657,6 +657,26 @@ void mt76_connac2_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 			}
 		}
 
+		/* short GI, LDPC and STBC requested through radiotap */
+		if ((info->flags & IEEE80211_TX_CTL_INJECTED) &&
+		    FIELD_GET(MT_TX_RATE_MODE, rate) >= MT_PHY_TYPE_HT) {
+			if (info->control.rates[0].flags &
+			    IEEE80211_TX_RC_SHORT_GI)
+				val |= FIELD_PREP(MT_TXD6_SGI, 1);
+
+			if (info->flags & IEEE80211_TX_CTL_LDPC)
+				val |= MT_TXD6_LDPC;
+
+			/* STBC spreads one stream over two chains, and the
+			 * rate counts the streams on air, as tx status does
+			 */
+			if ((info->flags & IEEE80211_TX_CTL_STBC) &&
+			    !FIELD_GET(MT_TX_RATE_NSS, rate) &&
+			    hweight8(mphy->antenna_mask) > 1)
+				rate |= MT_TX_RATE_STBC |
+					FIELD_PREP(MT_TX_RATE_NSS, 1);
+		}
+
 		/* hardware won't add HTC for mgmt/ctrl frame */
 		txwi[2] |= cpu_to_le32(MT_TXD2_HTC_VLD);
 
-- 
2.56.1


