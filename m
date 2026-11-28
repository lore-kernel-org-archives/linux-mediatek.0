Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C68606A323
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 19:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vu4Sf7hM;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=LXfmFo5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bV4jycjfC0LF0lAfr6wM+Ip828npTrvPKNEwF/bPf9A=; b=vu4Sf7hMRpeel3
	8ehqpJg2Edn52ZWMP9IlIrm/2I5BKUdTHB3TsFMJwEOq3CbfBIRbdSP/6BR2XuIFDtTLrStsrDXYt
	Q8Rw4nWHuAzV/HbxkDg1KHud3L3WJOx73Wf7UYpfLkonkDlLs77IBZCGQE77/CFLsvDAZ9kZDiUK7
	CEl7DbLhA4rhcXGseXLv8QSgIyINEM5hwNzeZsaeVdbk/L/2UALHwhJyIPY/a2ncUNRpUeCjhWAOn
	+ea7UNsePKC3NiTYU3/KhxU9JWNFtBVPEfJ3x8NyHrNlD9zWa743WDFXdaOhQeNjD2ZfXtt1bgxbb
	9CINevTyVssTZPjd8GAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJX-000000019JT-0RCp;
	Sat, 28 Nov 2026 19:42:27 +0000
Received: from out-218.mta0.migadu.com ([2001:41d0:1004:224b::da] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJT-000000019Hc-0HKY
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 19:42:24 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=4aUho+mbUahBAkAfjPMuEq2B7kraoAvR4J+yDxhxnZU=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795894941; v=1; x=1796499741;
 b=LXfmFo5ajJIgrv/FDIRJgqPy1fvjHyw6loxNbHGXD4Z3tfeahDPIxMqrRpoGZsWXrRtRVAlt
 H7VXKqh/oVmiyT4zSjKtgeRSvlL+68OG9eS6fc/TIr/VW8gCXsY58IxcBTVsqwiVkzhqM/pDwWQ
 YnTbswpf0DkQ86yuAe/JQ+cQ0FnfRxat/NbpKY3ybEabOtr4d1l0Jr5pzthAQ2CTzvdj7Rp9gF0
 HZMBP+V7oVocIQjaoIqU76ELTDf0wtOvK5K7GwpfeZrUBEdBXMMaJ86mMpKU0FZYc/JhhaGdqJt
 1rKUqesfR+HbmEa9+AseXoVzC4evkUXNFYYDSeFKrMsQQ==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 0a5f6d226ac8b44c;
	Sat, 28 Nov 2026 19:42:20 +0000
X-Mizu-Trace-ID: 0a5f6d226ac8b44c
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
Subject: [PATCH mt76-next 4/4] wifi: mt76: connac: send an injected no-ack frame unprotected
Date: Sat, 28 Nov 2026 12:41:56 -0700
Message-ID: <20261128194156.112602-5-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_114223_264853_A62970D2 
X-CRM114-Status: UNSURE (   8.72  )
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

An injected unicast frame that asks for no ack can wait behind dozens
of RTS frames on MT7922, or be held for good on a data queue: when the
chip protects unicast frames, the RTS goes to the empty peer address of
the interface's station entry, and nobody answers it.

Send such a frame the way group addressed frames are sent, once and
without protection, which is what it asked for.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---

Notes:
    Changing the RTS threshold, raising the RTS packet threshold to 0xff, or
    turning protection off for the monitor's BSS all left the RTS in place.

 drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
index 0a272ee879e3..3cfffaa40584 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -461,6 +461,15 @@ mt76_connac2_mac_write_txwi_80211(struct mt76_dev *dev, __le32 *txwi,
 	     info->control.rates[0].idx >= 0))
 		val |= MT_TXD2_FIX_RATE;
 
+	/* An injected frame that asks for no ack is sent the way group
+	 * addressed frames are: once, without RTS protection. A unicast
+	 * one is otherwise protected with RTS to the empty peer address of
+	 * the interface's station entry, which nobody answers.
+	 */
+	if ((info->flags & IEEE80211_TX_CTL_INJECTED) &&
+	    (info->flags & IEEE80211_TX_CTL_NO_ACK))
+		val |= MT_TXD2_MULTICAST;
+
 	if (ieee80211_has_morefrags(fc) && ieee80211_is_first_frag(sc))
 		val |= FIELD_PREP(MT_TXD2_FRAG, MT_TX_FRAG_FIRST);
 	else if (ieee80211_has_morefrags(fc) && !ieee80211_is_first_frag(sc))
-- 
2.56.1


