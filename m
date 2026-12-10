Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5970260A261C
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I1lxsBpv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SORwtB3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=; b=I1lxsBpvpg5iTJ
	wu3I2aWpcZ72YdDPjW6OK0W5F92QAGmohw4UjU4eWhrm3VXDIifju1qKuUx4OhLJ9c9VBEi9EVF4F
	xI++4S0Kvcm870ghUB0XTjWSlm4hd8nNxIrmTi1qKuzVLNy7IZ7qrDsRicBuIzFkuJoXJanhDEw/w
	kQMImTKGOOXuVzXbC+qeCoBn1qDDhpECsF7HgKvQJOpuhWHGkqCWPQZCPtyksX8clkYAWU7X/WwjO
	HUMcpfApuy+lzmMlW68NbarHySQcSSdJ5T2yYgoGirP0dC/MzpAdH3we3kXPz3dgSgwQtkXUQLigU
	qh41oKK8gxINp8BFP0XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq9-0000000DUq2-47oK;
	Thu, 10 Dec 2026 00:16:53 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq3-0000000DUgT-1FP4
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:49 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-3869f03af6aso480772eec.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861807; x=1797466607; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=SORwtB3rq0TNmThanuTaxgNcIU4xPbeoCqw5njjzo6oOSg68EGBDFkeH5ek0IVF7Lg
         a9jnzqVIqQBGRCDPYrH7KI2G3HATMFLB/kqtWwEj+h/a0x7GJZsYuEALhGMzFU13WcTt
         gXxgf7j87JHR8Q4RESrdhSMLtqvkgfpEwoMdLr/xFVB2dKJ/9Zcrx6KNQHNNAXzBH5Fh
         mQuncD+dLUhDBs6y2qma8E+NPaEscA2tvElADjlda1OYPiRsbibu9/IURLTW8UqlivRR
         6CWHjmcKLxHh/0eN/B0lrddSdl8yTVIgZmeFKW1v58yVJ+gAtVhVGw2Hu1Rb99OzximC
         Hh/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861807; x=1797466607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=N8SbEeyX/WQOhlu2VEvP+pN9inJ5grNfpOrNN1HnpIU8FJ+YsmisjqMiM09j8jAOMc
         Eyfy2p2A5SDA+BgZJrZgLclh5N6REvQM9rVSmL2Oonp58ObXbfGJBy1x/0OFdlGcSlHO
         W6TF9/UVjjcSGOFMIHT6uTC4vkQK7taoH3Ja/OuFGQpBHwUjaaavBPbQ5jX9Vnsk+odq
         xAAaER+OWt5X4/ZRDC8foc9nUgdzVcf9uoova3GFhNfDqWZI7eK46vZmxOjmNdXS9Q9H
         3BOWQXPm2PeRic0wJJurnaVxwpneJAa4q/EBfgHuOnW/9p5iTkZ+zBiuRm/lsmY69eMC
         UB9Q==
X-Forwarded-Encrypted: i=1; AL+hErHSwqHdmchZh7Vr3ed1vzHVQdA7QyVnZOtzp5XR1wvkwnoN0s0job3vvOMcBtjE0DKclolnTzAlKV0GPzyrcg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFHxTvmwxvgkoQ1D1kuAgl/BG2cS00efB4k9/oB+HfmvkgB2gkB
	22+yXRcunA/NCOjClVZ+aWt7iuwZG72RjUTSjLN+VaJk39b8YfzuM80X
X-Gm-Gg: AZFdTZdv8Iw7OfQxun6KHcU7cg8ju0p8gPCh5kk8NxJAmbythCcEEYCBCyXT+2crL5R
	+J9AOsOpF5wWpaeWKfjNuNe/tLeSR5X/+hA9Z6gXQp1r7T8sZChYxtiQYol+3iQd5HIfveVNzHL
	Gwx/Ysqs1vqZ3bkSlNpwSNVp6xzZVnJoZ+2XdztM4xmlseVoIBrXWuNCKDk3/QwullkUY0xYd+W
	abq/lxD20i+fDlFIoNm/9E1OH/I8RhwTITxRstzn6uQo3OrT/oMy6RaCIY1OoKmj4cDiz75p2I5
	CaveunSoBRh1q3rMZDSPaZrWay0xQcQHK2fGX+hNnQ0V6VWeeQiZ4PSiHTbAhIpuLDqABZiuicz
	/sn6ZP6ecqz56ZJA/WNgJzep+DNIu0VMghgttMVNm3pMXC65JhUJE+B96/Uxds5aJJ8CZwiu+fK
	ajkXVSKdZq2xgbmfYsSS/TrWs0o1xBzxOi3+w8xU+EIYTlSCZwRTXmS1hfq8EXi8sRXo9ZZeyKz
	ZNZ3FmBTPCbMP/hgj2IsBjiIgMhUa9q8DEX0e4YbHCWBT+TOzJgxNnmdQmHJ5ZTWosmgqDN08T7
	3Cvz8we8VMiqBr0T/BfmBOe7a0kBMQkeub2Jg79zEouWjVA7pjhCXnVd270JA7Pb8Z+TeNqyXcx
	kGL4GTu8LfZD12Oxm3Q6C0Y86ae4DG6+u6v04BJMHBttJwArAYWwyyJFtswtw5vUQGw0J3XTxE0
	OO2sF+VCh/7I2zTyf+SNVp3H4=
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr1499722eec.7.1796861806509;
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 5/9] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Wed,  9 Dec 2026 16:16:15 -0800
Message-ID: <20261210001619.110708-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161647_826714_84E0450A 
X-CRM114-Status: GOOD (  13.48  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the txq when skipping it. ieee80211_next_txq() doesn't hand out
the same txq twice in one scheduling round, so this can't loop, and the
tx worker that __mt76_set_channel() schedules after the channel switch
finds it again.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to 0.88 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..306b00d596b9 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -592,8 +592,15 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule:
+			 * put it back, or the frames it holds wait for the
+			 * next frame queued to it once the phy is back on its
+			 * channel.
+			 */
+			ieee80211_return_txq(phy->hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
-- 
2.56.1


